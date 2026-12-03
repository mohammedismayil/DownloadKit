//
//  File.swift
//  DownloadKit
//
//  Created by Mohammed Ismayil on 02/12/26.
//
import Foundation

public actor DownloadQueue {
    
    public init(maximumLimit: Int) {
        precondition(maximumLimit > 0)
        self.maximumLimit = maximumLimit
    }
    
    let maximumLimit: Int
    
    func download(_ url:URL) async throws -> URL {
        let (localURL,_) = try await URLSession.shared.download(from: url)
        return localURL
    }
    
    func downloadAll(_ urls: [URL]) async throws -> [URL] {
        return try await withThrowingTaskGroup(of: (Int, URL).self) { group in
            var results = [URL?](repeating: nil, count: urls.count)
            var currentIndex = 0
            func addNext() {
                guard currentIndex < urls.count else { return }
                let index = currentIndex
                let url = urls[index]
                currentIndex += 1
                group.addTask {
                    (index, try await self.download(url))
                }
            }
            for _ in 0..<min(maximumLimit,urls.count)  {
                addNext()
            }
            
            while let (index, localURL) = try await group.next() {
                results[index] = localURL
                addNext()
            }
            return results.compactMap({$0})
        }
    }
}
