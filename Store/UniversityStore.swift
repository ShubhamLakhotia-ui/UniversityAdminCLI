//
//  UniversityStore.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/7/26.
//

import Foundation

final class UniversityStore {
    private(set) var colleges: [College] = []

    private var nextCollegeId = 1
    private var nextProgramId = 1
    private var nextCourseId = 1

    init() {
        seedInitialData()
    }

    private func seedInitialData() {
        let coe = College(id: makeCollegeId(), name: "COE")

        let isProgram = ProgramModel(id: makeProgramId(), name: "IS")
        isProgram.addCourse(Course(id: makeCourseId(), name: "Smart-Phone based Web Dev"))
        isProgram.addCourse(Course(id: makeCourseId(), name: "Cloud Computing"))

        coe.addProgram(isProgram)
        colleges.append(coe)

        colleges.append(College(id: makeCollegeId(), name: "CS"))
    }

    func makeCollegeId() -> Int { defer { nextCollegeId += 1 }; return nextCollegeId }
    func makeProgramId() -> Int { defer { nextProgramId += 1 }; return nextProgramId }
    func makeCourseId() -> Int { defer { nextCourseId += 1 }; return nextCourseId }

    func findCollege(collegeId: Int) -> College? {
        colleges.first(where: { $0.id == collegeId })
    }

    func addCollege(name: String) {
        colleges.append(College(id: makeCollegeId(), name: name))
    }

    func updateCollege(collegeId: Int, newName: String) -> Bool {
        guard let index = colleges.firstIndex(where: { $0.id == collegeId }) else { return false }
        colleges[index].name = newName
        return true
    }

    func deleteCollege(collegeId: Int) -> Bool {
        guard let index = colleges.firstIndex(where: { $0.id == collegeId }) else { return false }
        if !colleges[index].programs.isEmpty { return false }
        colleges.remove(at: index)
        return true
    }
}
