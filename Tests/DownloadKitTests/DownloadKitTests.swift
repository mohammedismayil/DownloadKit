import Testing
import Foundation
@testable import DownloadKit

struct DownloadQueueTests {

    @Test
    func downloadsFile() async throws {
        let queue = DownloadQueue()
        let url = URL(string: "https://www.apple.com")!

        let downloadedURL = try await queue.download(url)
     
        #expect(FileManager.default.fileExists(atPath: downloadedURL.path))
    }
}
