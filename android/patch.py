#!/usr/bin/env python3
"""Rating a ciegas for the Letterboxd Android app.

Patches YOUR OWN copy of the Letterboxd app (pulled from your phone) so the
film page hides the average rating behind a box with a green button, like the
browser extension. No Letterboxd code is shipped in this repository: the script
adds the small classes in android/smali/ and one call into the app's ratings
fragment, then signs every piece with your own key.

Usage:
  python3 patch.py SPLITS_DIR [--out OUT_DIR] [--keystore my.jks] [--apktool apktool.jar]
                   [--build-tools DIR] [--no-sign]

SPLITS_DIR must hold base.apk and the split_config.*.apk files pulled with
  adb shell pm path com.letterboxd.letterboxd
  adb pull <each path> SPLITS_DIR/
"""
import argparse, glob, os, re, shutil, subprocess, sys, tempfile, zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
TARGET = "com/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment.smali"
METHOD = ".method public final updateFragment$app(Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V"
HOOK = ("    invoke-static {p0, %s}, Lcom/scarlata/blind/Blind;->apply("
        "Lcom/letterboxd/letterboxd/ui/fragments/shared/RatingsHistogramFragment;"
        "Lcom/letterboxd/letterboxd/databinding/FragmentFilmRatingsBinding;)V\n")


def run(cmd):
    print("+", " ".join(cmd))
    subprocess.run(cmd, check=True)


def find_tool(build_tools, name):
    exe = name + (".bat" if os.name == "nt" and name == "apksigner" else ".exe" if os.name == "nt" else "")
    if build_tools:
        return os.path.join(build_tools, exe)
    found = shutil.which(name)
    if found:
        return found
    sdk = os.environ.get("ANDROID_HOME") or os.environ.get("ANDROID_SDK_ROOT")
    if sdk:
        versions = sorted(glob.glob(os.path.join(sdk, "build-tools", "*")))
        if versions:
            return os.path.join(versions[-1], exe)
    sys.exit(f"Cannot find {name}: pass --build-tools <Android SDK>/build-tools/<version>")


def patch_smali(path):
    lines = open(path, encoding="utf-8").read().split("\n")
    if any("Lcom/scarlata/blind/Blind;->apply" in l for l in lines):
        sys.exit("This APK is already patched.")
    try:
        start = lines.index(METHOD)
    except ValueError:
        sys.exit("updateFragment$app not found: this app version is not supported yet.")
    m = re.match(r"\s*\.locals (\d+)$", lines[start + 1])
    if not m:
        sys.exit("Unexpected method layout: this app version is not supported yet.")
    n = int(m.group(1))
    params = 2  # this + binding
    if n + params > 16:
        sys.exit("Too many registers in target method: not supported yet.")
    lines[start + 1] = f"    .locals {n + 1}"
    lines.insert(start + 2, f"\n    move-object v{n}, p1")
    end = start
    while lines[end] != ".end method":
        end += 1
    returns = [i for i in range(start, end) if lines[i].strip() == "return-void"]
    if not returns:
        sys.exit("No return-void in target method: not supported yet.")
    for i in reversed(returns):
        lines.insert(i, HOOK % f"v{n}")
    open(path, "w", encoding="utf-8").write("\n".join(lines))


def rewrite_zip(src, dst, replace):
    """Copy src to dst without v1 signature files (other META-INF entries are app resources), replacing/adding entries from `replace`
    (name -> local file). Keeps each entry's compression (resources.arsc stays stored)."""
    with zipfile.ZipFile(src) as zin, zipfile.ZipFile(dst, "w") as zout:
        for info in zin.infolist():
            if re.fullmatch(r"META-INF/([^/]+\.(SF|RSA|DSA|EC|MF)|SIG-[^/]+)", info.filename) or info.filename in replace:
                continue
            zout.writestr(info, zin.read(info.filename), compress_type=info.compress_type)
        for name, path in replace.items():
            zout.write(path, name, compress_type=zipfile.ZIP_DEFLATED)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("splits")
    ap.add_argument("--out", default="patched")
    ap.add_argument("--keystore", default="rating-a-ciegas.jks")
    ap.add_argument("--alias", default="ratingciegas")
    ap.add_argument("--storepass", default=None, help="keystore password (asked by keytool/apksigner if omitted when creating)")
    ap.add_argument("--apktool", default=os.path.join(HERE, "apktool.jar"))
    ap.add_argument("--build-tools", default=None)
    ap.add_argument("--no-sign", action="store_true", help="stop after building unsigned APKs")
    a = ap.parse_args()

    base = os.path.join(a.splits, "base.apk")
    splits = sorted(glob.glob(os.path.join(a.splits, "split_*.apk")))
    if not os.path.exists(base):
        sys.exit(f"{base} not found")
    if not os.path.exists(a.apktool):
        sys.exit("apktool.jar not found: download it from https://apktool.org and pass --apktool")
    os.makedirs(a.out, exist_ok=True)
    work = tempfile.mkdtemp(prefix="lbxr-")
    dec = os.path.join(work, "dec")

    # 1. Decode code only: resources stay untouched (rebuilding them breaks the app).
    run(["java", "-jar", a.apktool, "d", "-r", "-f", "-o", dec, base])
    dirs = sorted(d for d in os.listdir(dec) if re.fullmatch(r"smali(_classes\d+)?", d))
    owner = next((d for d in dirs if os.path.exists(os.path.join(dec, d, TARGET))), None)
    if not owner:
        sys.exit("RatingsHistogramFragment not found: this app version is not supported yet.")
    patch_smali(os.path.join(dec, owner, TARGET))
    nums = [int(d[len("smali_classes"):]) if d != "smali" else 1 for d in dirs]
    new_n = max(nums) + 1
    shutil.copytree(os.path.join(HERE, "smali"), os.path.join(dec, f"smali_classes{new_n}"))

    # 2. Rebuild with a modern API level (dex 035 breaks Ktor's interface static methods).
    rebuilt = os.path.join(work, "rebuilt.apk")
    run(["java", "-jar", a.apktool, "b", dec, "--api-level", "34", "-o", rebuilt])
    owner_dex = "classes.dex" if owner == "smali" else f"classes{owner[len('smali_classes'):]}.dex"
    new_dex = f"classes{new_n}.dex"
    with zipfile.ZipFile(rebuilt) as z:
        for name in (owner_dex, new_dex):
            z.extract(name, work)

    # 3. Original base.apk with only those two dex files changed; splits unchanged.
    rewrite_zip(base, os.path.join(work, "base.unsigned.apk"),
                {owner_dex: os.path.join(work, owner_dex), new_dex: os.path.join(work, new_dex)})
    staged = [(os.path.join(work, "base.unsigned.apk"), os.path.join(a.out, "base.apk"))]
    for s in splits:
        tmp = os.path.join(work, os.path.basename(s) + ".unsigned")
        rewrite_zip(s, tmp, {})
        staged.append((tmp, os.path.join(a.out, os.path.basename(s))))

    if a.no_sign:
        for src, dst in staged:
            shutil.copy(src, dst)
        print(f"Unsigned APKs in {a.out}/")
        return

    # 4. Align and sign every piece with the same key.
    zipalign = find_tool(a.build_tools, "zipalign")
    apksigner = find_tool(a.build_tools, "apksigner")
    if not os.path.exists(a.keystore):
        cmd = ["keytool", "-genkeypair", "-keystore", a.keystore, "-alias", a.alias, "-keyalg", "RSA",
               "-keysize", "2048", "-validity", "10000", "-dname", "CN=Rating a ciegas"]
        if a.storepass:
            cmd += ["-storepass", a.storepass, "-keypass", a.storepass]
        run(cmd)
    for src, dst in staged:
        run([zipalign, "-f", "-p", "4", src, dst])
        cmd = [apksigner, "sign", "--ks", a.keystore, "--ks-key-alias", a.alias]
        if a.storepass:
            cmd += ["--ks-pass", "pass:" + a.storepass, "--key-pass", "pass:" + a.storepass]
        run(cmd + [dst])
    shutil.rmtree(work, ignore_errors=True)
    names = " ".join(os.path.basename(d) for _, d in staged)
    print(f"\nDone. Install (the official app must be uninstalled first, its signature differs):\n"
          f"  cd {a.out}\n  adb uninstall com.letterboxd.letterboxd\n  adb install-multiple {names}\n"
          f"Keep {a.keystore}: patching a future version with the same key lets you update without uninstalling.")


if __name__ == "__main__":
    main()
