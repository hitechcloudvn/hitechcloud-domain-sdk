// Example: credentials come from HITECHCLOUD_TOKEN.
// Run from your own project with the dependency vn.hitechcloud:hitechcloud-domain-kotlin:0.3.0.
package vn.hitechcloud.kotlin.domain.examples

import kotlinx.coroutines.runBlocking
import vn.hitechcloud.kotlin.domain.ApiException
import vn.hitechcloud.kotlin.domain.Domain

object BasicExample {
    @JvmStatic
    fun main(args: Array<String>): Unit = runBlocking {
        val client = Domain()
        try {
            val result = client.domains.domain2()
            println(result)
        } catch (e: ApiException) {
            System.err.println("HTTP ${e.status} ${e.code ?: ""}: ${e.message}")
        }
    }
}
