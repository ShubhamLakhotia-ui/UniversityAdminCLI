//
//  Admin.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/7/26.
//
import Foundation

final class Admin{
    let email: String
    let password: String
    
    init(email:String,password:String){
        self.email=email
        self.password=password
    }
    
    func authenticate(email:String,password:String)->Bool{
        self.email==email && self.password==password
    }
}
