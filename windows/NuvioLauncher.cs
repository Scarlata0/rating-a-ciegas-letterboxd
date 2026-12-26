// Opens nuvio:// links with Nuvio. Nuvio starts a new copy for every link, so for a film the copy
// that was already open is closed first.
using System;
using System.Diagnostics;
using System.IO;
using System.Text.RegularExpressions;
using System.Threading;

static class NuvioLauncher
{
    [STAThread]
    static int Main(string[] args)
    {
        // Any web page can send a link here: nothing with quotes, spaces or backslashes gets through.
        if (args.Length != 1 || !Regex.IsMatch(args[0], @"\Anuvio://[^\s""\\]+\z", RegexOptions.IgnoreCase)) return 1;

        string exe = Find();
        if (exe == null) return 2;

        // Sign-in links (nuvio://auth/...) belong to the copy that is open, so only film links close it.
        if (Regex.IsMatch(args[0], @"\Anuvio://(meta|tmdb|imdb)[/?]", RegexOptions.IgnoreCase)) CloseOpenCopies(exe);

        Process.Start(new ProcessStartInfo(exe, "\"" + args[0] + "\"") { UseShellExecute = false });
        return 0;
    }

    static string Find()
    {
        foreach (var folder in new[] { Environment.SpecialFolder.ProgramFiles, Environment.SpecialFolder.LocalApplicationData })
        {
            string path = Path.Combine(Environment.GetFolderPath(folder), "Nuvio", "Nuvio.exe");
            if (File.Exists(path)) return path;
        }
        return null;
    }

    static void CloseOpenCopies(string exe)
    {
        int session = Process.GetCurrentProcess().SessionId;
        var open = Array.FindAll(Process.GetProcessesByName("Nuvio"), p => p.SessionId == session && IsNuvio(p, exe));
        foreach (var p in open) Quietly(() => p.CloseMainWindow());

        // Nuvio may hide in the tray instead of closing.
        var wait = Stopwatch.StartNew();
        while (wait.ElapsedMilliseconds < 2000 && Array.Exists(open, p => !Exited(p))) Thread.Sleep(50);
        foreach (var p in open) if (!Exited(p)) Quietly(() => { p.Kill(); p.WaitForExit(3000); });
    }

    static bool IsNuvio(Process p, string exe)
    {
        try { return string.Equals(p.MainModule.FileName, exe, StringComparison.OrdinalIgnoreCase); }
        catch { return false; }
    }

    static bool Exited(Process p)
    {
        try { return p.HasExited; }
        catch { return true; }
    }

    static void Quietly(Action action)
    {
        try { action(); }
        catch { }
    }
}
