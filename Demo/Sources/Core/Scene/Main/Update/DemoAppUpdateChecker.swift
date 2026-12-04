//
//  DemoAppUpdateChecker.swift
//  SparkDemo
//
//  Created by robin.lemaire on 04/12/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

#if os(macOS)
import Foundation

/// Checks if the running macOS demo app is older than the latest Spark release
/// and returns the link to the app built by the latest *nightly-macos-demo-app.yml* workflow.
struct DemoAppUpdateChecker {

    // MARK: - Type

    struct Update: Identifiable, Equatable {
        let currentVersion: String
        let latestVersion: String
        let downloadURL: URL

        var id: String { self.latestVersion }
    }

    private struct Release: Decodable {
        let tag_name: String
    }

    private struct WorkflowRuns: Decodable {
        struct Run: Decodable {
            let id: Int
            let html_url: URL
        }
        let workflow_runs: [Run]
    }

    private struct Artifacts: Decodable {
        struct Artifact: Decodable {
            let id: Int
            let name: String
            let expired: Bool
        }
        let artifacts: [Artifact]
    }

    // MARK: - Constants

    private enum Constants {
        static let repository = "leboncoin/spark-ios"
        static let workflow = "nightly-macos-demo-app.yml"
        static let artifactName = "SparkMacOSDemoApp"
        static let apiURL = "https://api.github.com/repos/\(repository)"
        static let webURL = "https://github.com/\(repository)"
    }

    // MARK: - Properties

    private let session: URLSession
    private let currentVersion: String?

    // MARK: - Initialization

    init(
        session: URLSession = .shared,
        currentVersion: String? = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
    ) {
        self.session = session
        self.currentVersion = currentVersion
    }

    // MARK: - Methods

    /// Returns the update to propose, or nil if the app is up to date (or if the check failed).
    func check() async -> Update? {
        guard let currentVersion = self.currentVersion,
              let latestVersion = try? await self.latestVersion(),
              Self.isVersion(currentVersion, olderThan: latestVersion),
              let downloadURL = (try? await self.latestArtifactURL())
                ?? URL(string: "\(Constants.webURL)/actions/workflows/\(Constants.workflow)") else {
            return nil
        }

        return .init(
            currentVersion: currentVersion,
            latestVersion: latestVersion,
            downloadURL: downloadURL
        )
    }

    static func isVersion(_ version: String, olderThan otherVersion: String) -> Bool {
        version.compare(otherVersion, options: .numeric) == .orderedAscending
    }

    // MARK: - Private Methods

    private func latestVersion() async throws -> String {
        try await self.fetch(Release.self, path: "/releases/latest").tag_name
    }

    private func latestArtifactURL() async throws -> URL? {
        let runs = try await self.fetch(
            WorkflowRuns.self,
            path: "/actions/workflows/\(Constants.workflow)/runs?branch=main&status=success&per_page=1"
        )
        guard let run = runs.workflow_runs.first else {
            return nil
        }

        let artifacts = try? await self.fetch(Artifacts.self, path: "/actions/runs/\(run.id)/artifacts")
        guard let artifact = artifacts?.artifacts.first(where: { $0.name == Constants.artifactName && !$0.expired }) else {
            return run.html_url
        }

        return URL(string: "\(Constants.webURL)/actions/runs/\(run.id)/artifacts/\(artifact.id)")
    }

    private func fetch<T: Decodable>(_ type: T.Type, path: String) async throws -> T {
        guard let url = URL(string: Constants.apiURL + path) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")

        let (data, response) = try await self.session.data(for: request)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        return try JSONDecoder().decode(type, from: data)
    }
}
#endif
