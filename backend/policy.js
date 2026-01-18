export function choosePolicy(risk) {
  if (risk < 0.3) return 1;
  if (risk < 0.7) return 2;
  return 3;
}
