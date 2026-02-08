//
//  main.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/6/26.
//

import Foundation

let admin = Admin(
    email: "admin@university.com",
    password: "Admin@123"
)

let store = UniversityStore()

let app = UniversityCLI(admin: admin, store: store)
app.run()
