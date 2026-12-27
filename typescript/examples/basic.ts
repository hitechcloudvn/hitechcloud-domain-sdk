// Example: credentials come from HITECHCLOUD_TOKEN.
import { Domain, ApiError } from "../src";

export async function main(): Promise<void> {
  const client = new Domain();
  const result = await client.domains.domain2();
  console.log(JSON.stringify(result, null, 2));
}

if (require.main === module) {
  main().catch((error: unknown) => {
    if (error instanceof ApiError) console.error(`HTTP ${error.status} ${error.code ?? ""}: ${error.message}`);
    else console.error(error);
    process.exitCode = 1;
  });
}
