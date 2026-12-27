# HiTechCloud Domains & DNS — .NET SDK

NuGet package: `HiTechCloud.Domain` (.NET 8).

```csharp
using HiTechCloud.Domain;

var client = new DomainClient(new ClientOptions { ApiKey = Environment.GetEnvironmentVariable("HITECHCLOUD_TOKEN") });
```

Build and test: `dotnet test tests/HiTechCloud.Domain.Tests`. See the repository [README](../README.md) for the full guide.
