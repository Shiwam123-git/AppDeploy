const express = require("express");
const redis = require("./redis");
const db = require("./db");

const app = express();

app.get("/api", async (req, res) => {
  await redis.set("msg", "Hello from Redis");
  const value = await redis.get("msg");

  res.json({ message: value });
});

app.listen(3000, () => console.log("Backend running"));