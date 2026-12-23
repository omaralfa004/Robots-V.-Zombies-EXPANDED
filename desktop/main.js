const { app, BrowserWindow, net, protocol } = require("electron");
const path = require("path");
const { pathToFileURL } = require("url");

const PLAY_DIR = app.isPackaged
  ? path.join(process.resourcesPath, "play")
  : path.resolve(__dirname, "..", "play");

protocol.registerSchemesAsPrivileged([
  {
    scheme: "app",
    privileges: {
      standard: true,
      secure: true,
      supportFetchAPI: true,
      corsEnabled: true,
      stream: true,
    },
  },
]);

function registerAppProtocol() {
  const root = path.resolve(PLAY_DIR) + path.sep;
  protocol.handle("app", (request) => {
    const url = new URL(request.url);
    const rel = decodeURIComponent(url.pathname).replace(/^\/+/, "") || "index.html";
    const resolved = path.resolve(PLAY_DIR, rel);
    if (resolved !== path.resolve(PLAY_DIR) && !resolved.startsWith(root)) {
      return new Response("Forbidden", { status: 403 });
    }
    return net.fetch(pathToFileURL(resolved).href);
  });
}

function createWindow() {
  const win = new BrowserWindow({
    width: 800,
    height: 640,
    minWidth: 640,
    minHeight: 510,
    backgroundColor: "#14171c",
    title: "Robots vs Zombies: Expanded",
    autoHideMenuBar: true,
    webPreferences: {
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
    },
  });

  win.webContents.setWindowOpenHandler(() => ({ action: "deny" }));
  win.loadURL("app://rvz/index.html");
}

app.whenReady().then(() => {
  registerAppProtocol();
  createWindow();

  app.on("activate", () => {
    if (BrowserWindow.getAllWindows().length === 0) {
      createWindow();
    }
  });
});

app.on("window-all-closed", () => {
  if (process.platform !== "darwin") {
    app.quit();
  }
});
