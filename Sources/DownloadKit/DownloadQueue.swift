//
//  File.swift
//  DownloadKit
//
//  Created by Mohammed Ismayil on 02/12/26.
//
import Foundation

public actor DownloadQueue {
    
    public init(maximumLimit: Int) {
        self.maximumLimit = maximumLimit
    }
    
    let maximumLimit: Int
    
    func download(_ url:URL) async throws -> URL {
        let (localURL,_) = try await URLSession.shared.download(from: url)
        return localURL
    }
    
    func downloadAll(_ urls: [URL]) async throws -> [URL] {
        var paths: [URL] = []
        return try await withThrowingTaskGroup(of: URL.self) { group in
            
            var currentIndex = 0
            for _ in 0..<min(maximumLimit,urls.count)  {
                let url = urls[currentIndex]
                currentIndex += 1
                group.addTask {
                    try await self.download(url)
                }
            }
            
            while let result = try await group.next() {
                paths.append(result)
                let url = urls[min(maximumLimit,currentIndex)]
                currentIndex += 1
                group.addTask {
                    try await self.download(url)
                }
            }
            return paths
        }
    }
}
