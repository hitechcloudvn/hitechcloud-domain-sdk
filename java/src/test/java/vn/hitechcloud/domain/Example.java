// Example (not a test): credentials come from HITECHCLOUD_TOKEN.
package vn.hitechcloud.domain;

final class Example {
    private Example() {}

    public static void main(String[] args) {
        DomainClient client = DomainClient.fromEnvironment();
        try {
            System.out.println(client.domains().domain2());
        } catch (ApiException e) {
            System.err.println("HTTP " + e.getStatus() + " " + e.getCode() + ": " + e.getMessage());
        }
    }
}
