import { spawnSync } from "node:child_process";
import { userInfo } from "node:os";
import { join } from "node:path";

export const DEEPGRAM_KEYCHAIN_SERVICE = "pi-deepgram-api-key";
const DEEPGRAM_AUTH_URL = "https://api.deepgram.com/v1/auth/token";

interface MacUserIdentity {
  username: string;
  homedir: string;
}

export interface DeepgramValidationResult {
  valid: boolean;
  status: number | null;
}

const normalized = (value: string | null | undefined): string | null => {
  const trimmed = value?.trim();
  return trimmed ? trimmed : null;
};

const shellQuote = (value: string): string => `'${value.replace(/'/g, `'\\''`)}'`;

/**
 * Prefer Keychain so a rotated credential takes effect without restarting Pi.
 * The process environment remains a fallback for non-macOS and headless use.
 */
export function resolveDeepgramApiKey(
  environmentKey: string | null | undefined,
  keychainKey: string | null | undefined,
): string | null {
  return normalized(keychainKey) ?? normalized(environmentKey);
}

export function deepgramKeychainLocation(identity: MacUserIdentity = userInfo()) {
  return {
    account: identity.username,
    keychain: join(identity.homedir, "Library", "Keychains", "login.keychain-db"),
  };
}

export function readDeepgramKeychainKey(): string | null {
  if (process.platform !== "darwin") return null;

  const { account, keychain } = deepgramKeychainLocation();
  const result = spawnSync(
    "/usr/bin/security",
    ["find-generic-password", "-a", account, "-s", DEEPGRAM_KEYCHAIN_SERVICE, "-w", keychain],
    { encoding: "utf8", stdio: ["ignore", "pipe", "ignore"] },
  );

  return result.status === 0 ? normalized(result.stdout) : null;
}

export function getDeepgramApiKey(): string | null {
  return resolveDeepgramApiKey(process.env.DEEPGRAM_API_KEY, readDeepgramKeychainKey());
}

export async function validateDeepgramApiKey(
  apiKey: string,
  request: typeof fetch = fetch,
): Promise<DeepgramValidationResult> {
  try {
    const response = await request(DEEPGRAM_AUTH_URL, {
      headers: { Authorization: `Token ${apiKey}` },
      signal: AbortSignal.timeout(10_000),
    });
    return { valid: response.status === 200, status: response.status };
  } catch {
    return { valid: false, status: null };
  }
}

export function storeDeepgramApiKey(apiKey: string): boolean {
  if (process.platform !== "darwin") return false;

  const candidate = normalized(apiKey);
  if (!candidate) return false;

  const { account, keychain } = deepgramKeychainLocation();
  // Pass the secret on stdin so it never appears in process arguments.
  const command = [
    "add-generic-password",
    "-U",
    "-a",
    shellQuote(account),
    "-s",
    shellQuote(DEEPGRAM_KEYCHAIN_SERVICE),
    "-w",
    shellQuote(candidate),
    shellQuote(keychain),
  ].join(" ");

  const written = spawnSync("/usr/bin/security", ["-i"], {
    encoding: "utf8",
    input: `${command}\n`,
    stdio: ["pipe", "ignore", "ignore"],
  });
  if (written.status !== 0) return false;

  return readDeepgramKeychainKey() === candidate;
}
