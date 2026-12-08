import { randomBytes, randomInt, scryptSync, timingSafeEqual } from "node:crypto";

/** No 0/O, 1/I/L — easy to read aloud and type for elderly pilgrims. */
export const CODE_ALPHABET = "ABCDEFGHJKMNPQRSTUVWXYZ23456789";
export const CODE_LENGTH = 6;

export function generateCode(length = CODE_LENGTH): string {
  let code = "";
  for (let i = 0; i < length; i++) code += CODE_ALPHABET[randomInt(CODE_ALPHABET.length)];
  return code;
}

/** Codes are compared case-insensitively, ignoring spaces. */
export function canonicalCode(input: string): string {
  return input.replace(/\s/g, "").toUpperCase();
}

const KEY_LEN = 32;

export function hashCode(code: string): string {
  const salt = randomBytes(16);
  const hash = scryptSync(canonicalCode(code), salt, KEY_LEN);
  return `scrypt$${salt.toString("base64")}$${hash.toString("base64")}`;
}

/** Constant-time check of [code] against a stored [codeHash]. */
export function verifyCode(code: string, codeHash: string): boolean {
  const [scheme, saltB64, hashB64] = codeHash.split("$");
  if (scheme !== "scrypt" || !saltB64 || !hashB64) return false;
  const expected = Buffer.from(hashB64, "base64");
  const actual = scryptSync(canonicalCode(code), Buffer.from(saltB64, "base64"), expected.length);
  return timingSafeEqual(actual, expected);
}
