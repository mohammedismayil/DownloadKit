import Testing
import Foundation
@testable import DownloadKit

struct DownloadQueueTests {

    @Test
    func downloadsFile() async throws {
        let queue = DownloadQueue(maximumLimit: 1)
        let url = URL(string: "https://www.apple.com")!

        let downloadedURL = try await queue.download(url)
     
        #expect(FileManager.default.fileExists(atPath: downloadedURL.path))
    }
    
    @Test func downloadMultipleFiles() async throws {
        let urls = [URL(string: "https://www.apple.com")!,URL(string: "https://www.apple.com")!,URL(string: "https://www.apple.com")!,URL(string: "https://www.google.com")!]
        let downloader = DownloadQueue(maximumLimit: 3)
        let paths = try await downloader.downloadAll(urls)
        #expect(paths.count == urls.count)

            for path in paths {
                #expect(FileManager.default.fileExists(atPath: path.path))
            }
    }
}
