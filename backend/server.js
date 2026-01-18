import express from "express";
import { verify } from "./verifier.js";

const app = express();
app.use(express.json());

app.post("/login", async (req, res) => {
  const ok = await verify(req.body.proof, req.body.publicSignals);
  res.send(ok ? "ACCESS GRANTED" : "ACCESS DENIED");
});

app.listen(3000);
