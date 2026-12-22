export default function generatePassword(passwordLength) {
  const alphabet =
    "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
  const bytes = crypto.getRandomValues(new Uint8Array(passwordLength))
  let output = ""
  for (const byte of bytes) {
    // Uint8 has 256 possible values, it divides cleanly with 64 chars in alphabet
    output += alphabet[byte & 63]
  }
  return output
}
