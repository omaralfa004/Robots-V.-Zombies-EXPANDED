const { contextBridge, ipcRenderer } = require("electron");

contextBridge.exposeInMainWorld("rvzDesktop", {
  setScale: (scale) => ipcRenderer.send("rvz:set-scale", scale),
});
