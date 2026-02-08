//
//  College.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/6/26.
//

import Foundation

final class College {
    let id: Int
    var name: String
    private(set) var programs: [ProgramModel]

    init(id: Int, name: String, programs: [ProgramModel] = []) {
        self.id = id
        self.name = name
        self.programs = programs
    }

    func addProgram(_ program: ProgramModel) {
        programs.append(program)
    }

    func updateProgram(programId: Int, newName: String) -> Bool {
        guard let index = programs.firstIndex(where: { $0.id == programId }) else { return false }
        programs[index].name = newName
        return true
    }

    func deleteProgram(programId: Int) -> Bool {
        guard let index = programs.firstIndex(where: { $0.id == programId }) else { return false }
        if !programs[index].courses.isEmpty { return false }
        programs.remove(at: index)
        return true
    }
}
