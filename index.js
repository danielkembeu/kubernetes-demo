import express from "express";

const PORT = process.env.PORT || 3000;
const app = express();

app.get("/", function (req, res) {
  res.json({
    message: "Hello from a container",
    service: "hello-node",
    pod: process.env.POD_NAME || "unknown",
    time: new Date().toISOString(),
  });
});

app.get("/ready", function (req, res) {
  res.status(200).send("Ready");
});

app.get("/health", function (req, res) {
  res.status(200).send("Everything's Okay");
});

app.listen(PORT, function () {
  console.log(`Listening on port ${PORT}`);
});
