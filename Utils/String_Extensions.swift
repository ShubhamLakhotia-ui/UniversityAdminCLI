//
//  String_Extensions.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/6/26.
//

import Foundation

extension String{
    var trimmed: String{
        return trimmingCharacters(in: .whitespacesAndNewlines)
    }
    var isBlank: Bool{
        trimmed.isEmpty
    }
}
