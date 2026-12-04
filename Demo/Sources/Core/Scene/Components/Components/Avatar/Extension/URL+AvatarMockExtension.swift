//
//  URL+AvatarMockExtension.swift
//  SparkDemo
//
//  Created by Robin Lemaire on 24/11/2026.
//  Copyright © 2026 Leboncoin. All rights reserved.
//

import Foundation

extension URL {

    // MARK: - Properties

    static func avatarUserURL(urlContainsImage: Bool) -> URL {
        return urlContainsImage ? .userURL : .noImageURL
    }

    static func avatarCompanyURL(urlContainsImage: Bool) -> URL {
        return urlContainsImage ? .companyURL : .noImageURL
    }

    // MARK: - Private Properties

    private static var userURL: URL {
        guard let url = URL(string: "https://www.rainforest-alliance.org/wp-content/uploads/2021/06/blue-morpho-butterfly-1-400x400.jpg.optimal.jpg") else {
            fatalError()
        }

        return url
    }

    private static var companyURL: URL {
        guard let url = URL(string: "https://img3.wallspic.com/previews/2/0/1/3/6/163102/163102-apple-logo_apple_face_a_steve_jobs-logo-clip_art-graphique-x750.jpg") else {
            fatalError()
        }

        return url
    }

    private static var noImageURL: URL {
        guard let url = URL(string: "https://www.apple.com/") else {
            fatalError()
        }

        return url
    }
}
