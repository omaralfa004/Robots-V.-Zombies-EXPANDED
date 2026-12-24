const { app, BrowserWindow, ipcMain, protocol, screen } = require("electron");
const fs = require("fs");
const path = require("path");

const IS_SMOKE = process.argv.includes("--smoke-test");
const SMOKE_OUT_ARG = process.argv.find((a) => a.startsWith("--smoke-out="));
const SMOKE_OUT = SMOKE_OUT_ARG ? SMOKE_OUT_ARG.slice("--smoke-out=".length) : null;

// Ubuntu 24.04+ restricts unprivileged user namespaces inside AppImage sandboxes.
if (process.platform === "linux" && (process.env.APPIMAGE || IS_SMOKE)) {
  app.commandLine.appendSwitch("no-sandbox");
}

const PLAY_DIR = app.isPackaged
  ? path.join(process.resourcesPath, "play")
  : path.resolve(__dirname, "..", "play");

const MIME_TYPES = {
  ".html": "text/html; charset=utf-8",
  ".js": "application/javascript; charset=utf-8",
  ".wasm": "application/wasm",
  ".swf": "application/x-shockwave-flash",
  ".png": "image/png",
  ".jpg": "image/jpeg",
  ".jpeg": "image/jpeg",
  ".css": "text/css; charset=utf-8",
  ".json": "application/json; charset=utf-8",
  ".svg": "image/svg+xml",
};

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

const smoke = {
  reqs: 0,
  wasmOk: false,
  swfOk: false,
  httpErrors: [],
  consoleErrors: [],
};

function registerAppProtocol() {
  const baseDir = path.resolve(PLAY_DIR);
  const root = baseDir + path.sep;

  protocol.handle("app", async (request) => {
    const url = new URL(request.url);
    const rel = decodeURIComponent(url.pathname).replace(/^\/+/, "") || "index.html";
    const resolved = path.resolve(baseDir, rel);
    if (resolved !== baseDir && !resolved.startsWith(root)) {
      return new Response("Forbidden", { status: 403 });
    }
    try {
      const data = await fs.promises.readFile(resolved);
      const ext = path.extname(resolved).toLowerCase();
      const mime = MIME_TYPES[ext] || "application/octet-stream";
      if (IS_SMOKE) {
        smoke.reqs++;
        if (ext === ".wasm" && mime === "application/wasm") smoke.wasmOk = true;
        if (ext === ".swf") smoke.swfOk = true;
      }
      return new Response(data, {
        status: 200,
        headers: {
          "Content-Type": mime,
          "Cache-Control": ext === ".html" ? "no-cache" : "public, max-age=31536000, immutable",
        },
      });
    } catch {
      if (IS_SMOKE) smoke.httpErrors.push(rel);
      return new Response("Not Found", { status: 404 });
    }
  });
}

function createWindow() {
  const win = new BrowserWindow({
    width: 820,
    height: 660,
    minWidth: 640,
    minHeight: 520,
    show: !IS_SMOKE,
    backgroundColor: "#14171c",
    title: "Robots vs Zombies: Expanded",
    autoHideMenuBar: true,
    webPreferences: {
      preload: path.join(__dirname, "preload.js"),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
      backgroundThrottling: false,
    },
  });

  win.webContents.setWindowOpenHandler(() => ({ action: "deny" }));

  if (IS_SMOKE) {
    win.webContents.on("console-message", (ev) => {
      if (ev.level === "error") smoke.consoleErrors.push(ev.message);
    });
    win.webContents.on("did-fail-load", (_ev, code, desc, url) => {
      smoke.consoleErrors.push(`did-fail-load ${code} ${desc} ${url}`);
    });
    win.webContents.once("did-finish-load", () => {
      const startedAt = Date.now();
      const check = async () => {
        let playerReady = false;
        try {
          playerReady = await win.webContents.executeJavaScript(
            `(() => {
              const el = document.querySelector("#game ruffle-player");
              const btns = document.querySelectorAll(".controls button[data-scale]");
              if (!el || btns.length < 5 || typeof window.rvzDesktop?.setScale !== "function") return false;
              const r = el.getBoundingClientRect();
              return r.width > 100 && r.height > 100;
            })()`
          );
        } catch (err) {
          smoke.consoleErrors.push(String(err));
        }
        const ok =
          smoke.wasmOk &&
          smoke.swfOk &&
          playerReady &&
          smoke.reqs >= 115 &&
          smoke.httpErrors.length === 0 &&
          smoke.consoleErrors.length === 0;
        const timedOut = Date.now() - startedAt >= 20000;
        if (!ok && !timedOut && smoke.httpErrors.length === 0 && smoke.consoleErrors.length === 0) {
          setTimeout(check, 1000);
          return;
        }
        const summary = {
          packaged: app.isPackaged,
          platform: process.platform,
          arch: process.arch,
          elapsedMs: Date.now() - startedAt,
          playerReady,
          ...smoke,
        };
        const line = (ok ? "SMOKE_TEST_PASS " : "SMOKE_TEST_FAIL ") + JSON.stringify(summary);
        console.log(line);
        if (SMOKE_OUT) {
          fs.writeFileSync(SMOKE_OUT, line + "\n", "utf8");
        }
        app.exit(ok ? 0 : 1);
      };
      setTimeout(check, 2000);
    });
  }

  win.loadURL("app://rvz/index.html");
}

ipcMain.on("rvz:set-scale", (event, rawScale) => {
  const scale = Number(rawScale);
  if (!Number.isFinite(scale) || scale < 0.75 || scale > 2.5) return;
  const win = BrowserWindow.fromWebContents(event.sender);
  if (!win || win.isFullScreen()) return;
  const { width: maxW, height: maxH } = screen.getDisplayMatching(win.getBounds()).workAreaSize;
  const targetW = Math.min(maxW, Math.round(760 * scale) + 36);
  const targetH = Math.min(maxH, Math.round(570 * scale) + 74);
  if (win.isMaximized()) win.unmaximize();
  win.setContentSize(targetW, targetH);
  win.center();
});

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
