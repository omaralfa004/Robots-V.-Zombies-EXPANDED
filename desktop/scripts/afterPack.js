const { execFileSync } = require("child_process");
const fs = require("fs");
const os = require("os");
const path = require("path");

/**
 * Ad-hoc deep-signs the macOS .app bundle so Apple Silicon & Gatekeeper
 * never reject it with "is damaged and can't be opened" due to Electron's
 * stale linker-only signature.
 */
exports.default = async function afterPack(context) {
  if (context.electronPlatformName !== "darwin") return;

  const appName = `${context.packager.appInfo.productFilename}.app`;
  const appPath = path.join(context.appOutDir, appName);

  // Strip extended attributes (FinderInfo/resource forks) before signing.
  try {
    execFileSync("xattr", ["-cr", appPath], { stdio: "inherit" });
  } catch {
    // Ignore on read-only xattrs; fallback below handles iCloud Desktop paths.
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
    // Fallback for local builds on iCloud-synced Desktop directories where
    // macOS re-attaches com.apple.FinderInfo: sign cleanly in /tmp and swap back.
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
