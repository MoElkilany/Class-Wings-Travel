// Mirrors packages/core PhoneNumbers.normalize (keep the two in sync).
const EGYPT = /^\+201[0125]\d{8}$/;
const SAUDI = /^\+9665\d{8}$/;

/** E.164 form of an Egyptian/Saudi mobile number, or null when invalid. */
export function normalizePhone(input: string, country: "egypt" | "saudi" = "egypt"): string | null {
  let s = input.replace(/[\s\-()]/g, "");
  s = s.replace(/[٠-٩]/g, (d) => String(d.charCodeAt(0) - 0x0660))
    .replace(/[۰-۹]/g, (d) => String(d.charCodeAt(0) - 0x06F0));
  if (s.startsWith("00")) s = `+${s.slice(2)}`;
  if (!s.startsWith("+")) {
    if (s.startsWith("0")) s = s.slice(1);
    s = (country === "egypt" ? "+20" : "+966") + s;
  }
  return EGYPT.test(s) || SAUDI.test(s) ? s : null;
}
