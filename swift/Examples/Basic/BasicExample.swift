// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: swift run HiTechCloudDomainExample
import Foundation
import HiTechCloudDomain

@main
struct BasicExample {
    static func main() async {
        do {
            let client = try Domain()
            let result = try await client.domains.domain2()
            print(result)
        } catch let error as APIError {
            print("HTTP \(error.status) \(error.code ?? ""): \(error.message)")
        } catch {
            print(error)
        }
    }
}
