package com.scarlata.ratingciegas.core;

import org.jf.baksmali.Adaptors.ClassDefinition;
import org.jf.baksmali.BaksmaliOptions;
import org.jf.baksmali.formatter.BaksmaliWriter;
import org.jf.dexlib2.Opcodes;
import org.jf.dexlib2.dexbacked.DexBackedClassDef;
import org.jf.dexlib2.dexbacked.DexBackedDexFile;
import org.jf.dexlib2.writer.io.FileDataStore;
import org.jf.dexlib2.writer.pool.DexPool;
import org.jf.smali.Smali;
import org.jf.smali.SmaliOptions;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.*;

/**
 * Patches the Letterboxd base.apk so the film page hides the rating behind a box.
 * If it was already patched, only our own code is replaced with the current one.
 * Pure Java (no Android APIs) so it can run both on the phone and on a computer.
 * Output is an UNSIGNED, unaligned APK: sign it with apksig, which also aligns it.
 */
public final class Patcher {
    public interface Log { void log(String msg); }

    public static final String TARGET = "Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;";
    static final String METHOD =
            ".method public final updateFragment$app(Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V";
    static final String HOOK = "    invoke-static {p0, %s}, Lcom/scarlata/blind/Blind;->apply("
            + "Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;"
            + "Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V";
    static final String OURS = "Lcom/scarlata/blind/";
    static final int API = 34;

    public static class UnsupportedVersion extends Exception {
        public UnsupportedVersion(String m) { super(m); }
    }

    /**
     * @param base     original base.apk
     * @param ourSmali our own classes as smali text (file name -> content)
     * @param out      where to write the patched, unsigned base.apk
     * @param work     scratch directory (emptied by the caller)
     */
    public static void patchBase(File base, Map<String, String> ourSmali, File out, File work, Log log)
            throws IOException, UnsupportedVersion {
        work.mkdirs();
        String ownerDex = null, oursDex = null;
        int maxDex = 1;
        Pattern dexName = Pattern.compile("classes(\\d*)\\.dex");

        try (ZipFile zip = new ZipFile(base)) {
            // 1. Find the dex that holds the ratings fragment, and ours if it's already patched.
            for (Enumeration<? extends ZipEntry> e = zip.entries(); e.hasMoreElements(); ) {
                ZipEntry ze = e.nextElement();
                Matcher m = dexName.matcher(ze.getName());
                if (!m.matches()) continue;
                int n = m.group(1).isEmpty() ? 1 : Integer.parseInt(m.group(1));
                maxDex = Math.max(maxDex, n);
                DexBackedDexFile dex = readDex(zip, ze);
                for (DexBackedClassDef c : dex.getClasses()) {
                    if (c.getType().equals(TARGET)) ownerDex = ze.getName();
                    else if (c.getType().equals(OURS + "Blind;")) oursDex = ze.getName();
                }
            }
            if (ownerDex == null) throw new UnsupportedVersion("RatingsHistogramFragment not found");
            if (oursDex != null) {
                update(zip, oursDex, ownerDex, ourSmali, out, work);
                log.log("Already patched: replaced our code in " + oursDex);
                return;
            }
            if (zip.getEntry("classes" + (maxDex + 1) + ".dex") != null) throw new IOException("dex numbering gap");
            log.log("Found the ratings code in " + ownerDex);

            DexBackedDexFile dex = readDex(zip, zip.getEntry(ownerDex));
            Opcodes opcodes = Opcodes.forApi(API);

            // 2. Disassemble only the target class, patch it as text.
            DexBackedClassDef target = null;
            DexPool rest = new DexPool(opcodes);
            for (DexBackedClassDef c : dex.getClasses()) {
                if (c.getType().equals(TARGET)) target = c; else rest.internClass(c);
            }
            String patched = patchSmali(disassemble(target));
            log.log("Patched the ratings code");

            // 3. Rewrite the owner dex without that class; assemble a new dex with the patched class + ours.
            File ownerOut = new File(work, ownerDex);
            rest.writeTo(new FileDataStore(ownerOut));
            String newDex = "classes" + (maxDex + 1) + ".dex";
            File newOut = new File(work, newDex);
            assemble(ourSmali, Collections.singletonList(patched), newOut, work);
            log.log("Built the new code");

            // 4. Copy the original APK with those two dex files changed; drop old signatures.
            Map<String, File> replace = new LinkedHashMap<>();
            replace.put(ownerDex, ownerOut);
            replace.put(newDex, newOut);
            copyZip(zip, out, replace);
            log.log("Wrote the patched app");
        }
    }

    /** The app already calls our code: rebuilds the dex that holds it, keeping any class of the app that lives there. */
    static void update(ZipFile zip, String oursDex, String ownerDex, Map<String, String> ourSmali, File out, File work)
            throws IOException, UnsupportedVersion {
        List<String> kept = new ArrayList<>();
        boolean hooked = false;
        for (DexBackedClassDef c : readDex(zip, zip.getEntry(ownerDex)).getClasses()) {
            if (c.getType().equals(TARGET)) hooked = isPatched(disassemble(c));
        }
        if (!hooked) throw new UnsupportedVersion("our code is there but not in use");
        for (DexBackedClassDef c : readDex(zip, zip.getEntry(oursDex)).getClasses()) {
            if (!c.getType().startsWith(OURS)) kept.add(disassemble(c));
        }
        File dex = new File(work, oursDex);
        assemble(ourSmali, kept, dex, work);
        copyZip(zip, out, Collections.singletonMap(oursDex, dex));
    }

    static String disassemble(DexBackedClassDef c) throws IOException {
        BaksmaliOptions bo = new BaksmaliOptions();
        bo.apiLevel = API;
        bo.localsDirective = true;
        bo.parameterRegisters = true;
        bo.debugInfo = true;
        StringWriter sw = new StringWriter();
        BaksmaliWriter bw = new BaksmaliWriter(sw);
        new ClassDefinition(bo, c).writeTo(bw);
        bw.flush();
        return sw.toString();
    }

    /** Builds a dex with our classes and some of the app's, all as smali text. */
    static void assemble(Map<String, String> ourSmali, List<String> appClasses, File dex, File work) throws IOException {
        File srcDir = new File(work, "smali");
        srcDir.mkdirs();
        List<String> files = new ArrayList<>();
        for (int i = 0; i < appClasses.size(); i++) {
            File f = new File(srcDir, "App" + i + ".smali");
            write(f, appClasses.get(i));
            files.add(f.getPath());
        }
        for (Map.Entry<String, String> s : ourSmali.entrySet()) {
            File f = new File(srcDir, s.getKey());
            write(f, s.getValue());
            files.add(f.getPath());
        }
        SmaliOptions so = new SmaliOptions();
        so.apiLevel = API;
        so.jobs = 1;
        so.outputDexFile = dex.getPath();
        if (!Smali.assemble(so, files)) throw new IOException("smali failed");
    }

    static boolean isPatched(String smali) { return smali.contains(OURS + "Blind;->apply"); }

    /** Copies a zip without v1 signature files, replacing/adding entries. Keeps STORED entries stored. */
    public static void copyZip(ZipFile zip, File out, Map<String, File> replace) throws IOException {
        byte[] buf = new byte[1 << 16];
        try (ZipOutputStream zo = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(out)))) {
            for (Enumeration<? extends ZipEntry> e = zip.entries(); e.hasMoreElements(); ) {
                ZipEntry ze = e.nextElement();
                String name = ze.getName();
                if (isSignatureFile(name) || replace.containsKey(name)) continue;
                ZipEntry ne = new ZipEntry(name);
                if (ze.getMethod() == ZipEntry.STORED) {
                    ne.setMethod(ZipEntry.STORED);
                    ne.setSize(ze.getSize());
                    ne.setCompressedSize(ze.getSize());
                    ne.setCrc(ze.getCrc());
                }
                ne.setTime(ze.getTime());
                zo.putNextEntry(ne);
                try (InputStream in = zip.getInputStream(ze)) {
                    int r;
                    while ((r = in.read(buf)) > 0) zo.write(buf, 0, r);
                }
                zo.closeEntry();
            }
            for (Map.Entry<String, File> r : replace.entrySet()) {
                zo.putNextEntry(new ZipEntry(r.getKey()));
                try (InputStream in = new FileInputStream(r.getValue())) {
                    int n;
                    while ((n = in.read(buf)) > 0) zo.write(buf, 0, n);
                }
                zo.closeEntry();
            }
        }
    }

    /** v1 (JAR) signature files only; other META-INF entries (services, versions) are app resources. */
    static boolean isSignatureFile(String name) {
        return name.matches("META-INF/[^/]+\\.(SF|RSA|DSA|EC|MF)") || name.matches("META-INF/SIG-[^/]+");
    }

    static String patchSmali(String src) throws UnsupportedVersion {
        if (isPatched(src)) throw new UnsupportedVersion("already patched");
        List<String> lines = new ArrayList<>(Arrays.asList(src.split("\n", -1)));
        int start = -1;
        for (int i = 0; i < lines.size(); i++) if (lines.get(i).trim().equals(METHOD)) { start = i; break; }
        if (start < 0) throw new UnsupportedVersion("updateFragment$app not found");
        int localsLine = -1, n = -1;
        for (int i = start + 1; i < lines.size() && !lines.get(i).trim().equals(".end method"); i++) {
            Matcher m = Pattern.compile("\\s*\\.(locals|registers) (\\d+)\\s*").matcher(lines.get(i));
            if (m.matches()) {
                if (!m.group(1).equals("locals")) throw new UnsupportedVersion("unexpected register layout");
                localsLine = i; n = Integer.parseInt(m.group(2)); break;
            }
        }
        if (localsLine < 0 || n + 1 + 2 > 16) throw new UnsupportedVersion("unexpected method layout");
        lines.set(localsLine, "    .locals " + (n + 1));
        lines.add(localsLine + 1, "    move-object v" + n + ", p1");
        int end = localsLine + 1;
        while (!lines.get(end).trim().equals(".end method")) end++;
        int count = 0;
        for (int i = end - 1; i > localsLine; i--) {
            if (lines.get(i).trim().equals("return-void")) { lines.add(i, String.format(HOOK, "v" + n)); count++; }
        }
        if (count == 0) throw new UnsupportedVersion("no return in method");
        return String.join("\n", lines);
    }

    static DexBackedDexFile readDex(ZipFile zip, ZipEntry ze) throws IOException {
        try (InputStream in = new BufferedInputStream(zip.getInputStream(ze))) {
            return DexBackedDexFile.fromInputStream(null, in);
        }
    }

    static void write(File f, String s) throws IOException {
        try (Writer w = new OutputStreamWriter(new FileOutputStream(f), StandardCharsets.UTF_8)) { w.write(s); }
    }

    /** Command-line entry for testing: Patcher base.apk smaliDir out.apk workDir */
    public static void main(String[] a) throws Exception {
        Map<String, String> ours = new TreeMap<>();
        for (File f : Objects.requireNonNull(new File(a[1]).listFiles()))
            ours.put(f.getName(), new String(java.nio.file.Files.readAllBytes(f.toPath()), StandardCharsets.UTF_8));
        patchBase(new File(a[0]), ours, new File(a[2]), new File(a[3]), System.out::println);
    }
}
