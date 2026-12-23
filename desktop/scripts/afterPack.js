const { execFileSync } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

/**
 * - macOS: Ad-hoc deep-signs the .app bundle so Apple Silicon & Gatekeeper
 *   never reject it with "is damaged and can't be opened" due to Electron's
 *   stale linker-only signature.
 * - Linux: Wraps the binary with --no-sandbox so Ubuntu 24.04+ AppImage & .deb
 *   launches never crash on restricted unprivileged user namespaces.
 */
exports.default = async function afterPack(context) {
  if (context.electronPlatformName === "linux") {
    const exeName = context.packager.executableName;
    const exePath = path.join(context.appOutDir, exeName);
    const binPath = `${exePath}.bin`;
    fs.renameSync(exePath, binPath);
    fs.writeFileSync(
      exePath,
      `#!/bin/sh\nexec "$(dirname "$0")/${exeName}.bin" --no-sandbox "$@"\n`,
      { mode: 0o755 }
    );
    return;
  }

  if (context.electronPlatformName !== "darwin") return;

  const appName = `${context.packager.appInfo.productFilename}.app`;
  const appPath = path.join(context.appOutDir, appName);

  try {
    execFileSync("xattr", ["-cr", appPath], { stdio: "inherit" });
  } catch {
    // Fallback below handles iCloud Desktop paths.
  }

  const signAndVerify = (target) => {
    execFileSync("codesign", ["--force", "--deep", "--sign", "-", target], {
      stdio: "inherit",
    });
    execFileSync("codesign", ["--verify", "--deep", "--strict", "--verbose=2", target], {
      stdio: "inherit",
    });
  };

  try {
    signAndVerify(appPath);
  } catch {
    const tmpDir = fs.mkdtempSync(path.join(os.tmpdir(), "rvz-sign-"));
    const tmpApp = path.join(tmpDir, appName);
    execFileSync("ditto", ["--norsrc", "--noextattr", appPath, tmpApp], { stdio: "inherit" });
    execFileSync("xattr", ["-cr", tmpApp], { stdio: "inherit" });
    signAndVerify(tmpApp);
    fs.rmSync(appPath, { recursive: true, force: true });
    execFileSync("ditto", ["--norsrc", "--noextattr", tmpApp, appPath], { stdio: "inherit" });
    fs.rmSync(tmpDir, { recursive: true, force: true });
  }
};
