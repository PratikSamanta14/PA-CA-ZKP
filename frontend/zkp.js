import { groth16 } from "snarkjs";

export async function prove(inputs) {
  return await groth16.fullProve(
    inputs,
    "policy_adaptive.wasm",
    "policy.zkey"
  );
}
