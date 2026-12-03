//
//  File.swift
//  DownloadKit
//
//  Created by Mohammed Ismayil on 02/12/26.
//
import Foundation

public actor DownloadQueue {
    
    public init() { }
    
    func download(_ url:URL) async throws -> URL {
        let (localURL,_) = try await URLSession.shared.download(from: url)
        return localURL
    }
}
