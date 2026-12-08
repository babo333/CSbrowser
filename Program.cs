using System;
using System.IO;
using System.Threading;
using Qml.Net;
using Qml.Net.Runtimes;

namespace CSBrowser
{
    public class BrowserBackend
    {
        public string GetHomeUrl()
        {
            string baseDir = AppContext.BaseDirectory;
            string homeInBin = Path.Combine(baseDir, "home.html");
            string homeInProj = Path.Combine(Directory.GetCurrentDirectory(), "home.html");

            if (File.Exists(homeInBin)) return new Uri(homeInBin).AbsoluteUri;
            if (File.Exists(homeInProj)) return new Uri(homeInProj).AbsoluteUri;
            return "https://google.com";
        }
    }

    class Program
    {
        [STAThread]
        static int Main(string[] args)
        {
            // mod STA on Windows to elimina error COM
            if (OperatingSystem.IsWindows())
            {
                Thread.CurrentThread.TrySetApartmentState(ApartmentState.STA);
            }

            string cooksDir = Path.Combine(AppContext.BaseDirectory, "cooks");
            Directory.CreateDirectory(cooksDir);

            Environment.SetEnvironmentVariable("QTWEBENGINE_DISABLE_SANDBOX", "1");
            Environment.SetEnvironmentVariable("QTWEBENGINE_USER_DATA_DIR", cooksDir);

            // for Qt 5, WebEngine before QGuiApplication!
            QtWebEngine.Initialize();

            using (var app = new QGuiApplication(args))
            using (var engine = new QQmlApplicationEngine())
            {
                Qml.Net.Qml.RegisterType<BrowserBackend>("CSBrowserModule", 1, 0);

                engine.Load("main.qml");
                return app.Exec();
            }
        }
    }
}

