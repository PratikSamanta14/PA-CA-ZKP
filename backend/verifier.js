import { groth16 } from "snarkjs";
import fs from "fs";

export async function verify(proof, signals) {
  const vKey = JSON.parse(fs.readFileSync("verification_key.json"));
  return await groth16.verify(vKey, signals, proof);
}
