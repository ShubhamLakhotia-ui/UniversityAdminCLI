//
//  ProgramModel.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/6/26.
//

import Foundation

final class ProgramModel{
    let id: Int
    var name: String
    private(set) var courses:[Course]
    
    init(id: Int, name: String, courses: [Course]=[]) {
        self.id = id
        self.name = name
        self.courses = courses
    }
    
    func addCourse(_ course: Course){
        courses.append(course)
    }
    
    func updateCourse(courseId: Int,newName: String) -> Bool{
        guard let index = courses.firstIndex(where: {course in course.id == courseId}) else
            {return false}
        courses[index].name=newName
        return true
    }
    
    func deleteCourse(courseId: Int) -> Bool{
        guard let index = courses.firstIndex(where: {course in course.id==courseId}) else
        {return false}
        courses.remove(at: index)
        return true
    }
}
