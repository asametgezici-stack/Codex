const {onRequest} = require("firebase-functions/v2/https");
const path = require("path");
const fs = require("fs");

let cachedNextHandler = null;
let cachedNextInitPromise = null;

function getNextRequestHandler() {
  if (cachedNextHandler) {
    return Promise.resolve(cachedNextHandler);
  }
  if (!cachedNextInitPromise) {
    cachedNextInitPromise = (async () => {
      const nextDir = path.join(__dirname, "next-bundle");
      const confPath = path.join(nextDir, "next-config.json");
      let conf = {};
      if (fs.existsSync(confPath)) {
        conf = JSON.parse(fs.readFileSync(confPath, "utf8"));
      }
      process.env.NODE_ENV = "production";
      process.env.__NEXT_PRIVATE_STANDALONE_CONFIG = JSON.stringify(conf);
      try {
        process.chdir(nextDir);
      } catch {
        // Fallback path resolution in server.ts handles chdir restrictions
      }
      const next = require("next");
      const app = next({
        dev: false,
        dir: nextDir,
        conf,
        minimalMode: true,
      });
      await app.prepare();
      cachedNextHandler = app.getRequestHandler();
      return cachedNextHandler;
    })().catch((err) => {
      cachedNextInitPromise = null;
      throw err;
    });
  }
  return cachedNextInitPromise;
}

exports.nextApp = onRequest(
  {
    region: "us-central1",
    memory: "1GiB",
    cpu: 1,
    timeoutSeconds: 60,
    concurrency: 80,
  },
  async (req, res) => {
    try {
      const handler = await getNextRequestHandler();
      await handler(req, res);
    } catch (err) {
      console.error("nextApp SSR error:", err);
      if (!res.headersSent) {
        res.status(500).send("Internal Server Error");
      }
    }
  }
);
