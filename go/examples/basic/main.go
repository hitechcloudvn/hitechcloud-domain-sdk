// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	domain "github.com/hitechcloudvn/hitechcloud-domain-sdk/go"
)

func main() {
	client, err := domain.NewClient(domain.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Domains.Domain2(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
