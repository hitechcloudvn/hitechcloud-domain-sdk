// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
using System;
using System.Threading.Tasks;
using HiTechCloud.Domain;

namespace HiTechCloud.Domain.Tests
{
    internal static class Example
    {
        public static async Task RunAsync()
        {
            var client = new DomainClient();
            try
            {
                Console.WriteLine(await client.Domains.Domain2Async());
            }
            catch (ApiException e)
            {
                Console.Error.WriteLine($"HTTP {e.Status} {e.Code}: {e.Message}");
            }
        }
    }
}
