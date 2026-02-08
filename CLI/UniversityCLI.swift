//
//  UniversityCLI.swift
//  UniversityAdminCLI
//
//  Created by Shubham Lakhotia on 2/7/26.
//
import Foundation

final class UniversityCLI {
    private let admin: Admin
    private let store: UniversityStore
        
    init(admin: Admin, store: UniversityStore) {
        self.admin = admin
        self.store = store
    }
    
    func run() {
        Console.printHeader("Welcome to the University Admin CLI!")
        loginMenu()
        collegesMenu()
        Console.printHeader("Logged out. Goodbye!")
    }
    
    private func loginMenu(){
        while true{
            Console.printHeader("Admin Login")
            let email = Console.prompt("Email:")
            let password = Console.prompt("Password:")
            
            if admin.authenticate(email: email, password: password){
                print("Login successful!")
                Console.pause()
                return
            } else{
                print("Invalid credentials. Try again.")
                Console.pause()
            }
        }
    }
    
    private func collegesMenu(){
        while true{
            Console.printHeader("Colleges Menu")
            print("1. Display All Colleges")
            print("2. Add College")
            print("3. Update College")
            print("4. Delete College")
            print("5. Select College")
            print("0. Logout")
            
            let choice = Console.promptInt("Choose option:", validRange: 0...5)
            
            switch choice{
            case 1:
                displayColleges()
            case 2:
                addCollege()
            case 3:
                updateCollege()
            case 4:
                deleteCollege()
            case 5:
                selectCollege()
            case 0:
                return
            default:
                break
            }
        }
    }
    
    private func displayColleges(){
        Console.printHeader("All Colleges")
        if store.colleges.isEmpty{
            print("No colleges available.")
        }else{
            for college in store.colleges{
                print("ID: \(college.id) | Name: \(college.name)")
            }
        }
        Console.pause()
    }
    
    private func addCollege() {
        Console.printHeader("Add College")
        let name = Console.prompt("Enter college name:")
        store.addCollege(name: name)
        print("College added successfully.")
        Console.pause()
    }
    
    private func updateCollege() {
        Console.printHeader("Update College")
        let id = Console.promptInt("Enter college ID:")
        let newName = Console.prompt("Enter new college name:")
        
        if store.updateCollege(collegeId: id, newName: newName){
            print("College updated successfully")
        } else{
            print("No college found with that ID.")
        }
        Console.pause()
    }
    
    private func deleteCollege(){
        Console.printHeader("Delete College")
        
        let id = Console.promptInt("Enter College ID:")
        if store.deleteCollege(collegeId: id){
            print("College deleted successfully")
        }else{
            print("Cannot delete college.It might have programs")
        }
        Console.pause()
        }
    
    private func selectCollege() {
        Console.printHeader("Select College")

        let id = Console.promptInt("Enter college ID:")
        guard let college = store.findCollege(collegeId: id) else {
            print("College not found.")
            Console.pause()
            return
        }

        programsMenu(college: college)
    }
    
    
    private func programsMenu(college: College) {
        while true {
            Console.printHeader("Programs Menu (College: \(college.name))")

            print("1. Display All Programs")
            print("2. Add Program")
            print("3. Update Program")
            print("4. Delete Program")
            print("5. Select Program")
            print("0. Back to Colleges")

            let choice = Console.promptInt("Choose option:", validRange: 0...5)

            switch choice {
            case 1:
                displayPrograms(college: college)
            case 2:
                addProgram(college: college)
            case 3:
                updateProgram(college: college)
            case 4:
                deleteProgram(college: college)
            case 5:
                selectProgram(college: college)
            case 0:
                return
            default:
                break
            }
        }
    }

    private func displayPrograms(college: College) {
        Console.printHeader("All Programs (College: \(college.name))")

        if college.programs.isEmpty {
            print("No programs available in this college.")
        } else {
            for program in college.programs {
                print("ID: \(program.id) | Name: \(program.name) | Courses: \(program.courses.count)")
            }
        }

        Console.pause()
    }

    private func addProgram(college: College) {
        Console.printHeader("Add Program")

        let name = Console.prompt("Enter program name (e.g., IS):")
        let newProgram = ProgramModel(id: store.makeProgramId(), name: name)
        college.addProgram(newProgram)

        print("Program added successfully.")
        Console.pause()
    }

    private func updateProgram(college: College) {
        Console.printHeader("Update Program")

        let id = Console.promptInt("Enter program ID:")
        let newName = Console.prompt("Enter new program name:")

        if college.updateProgram(programId: id, newName: newName) {
            print("Program updated successfully.")
        } else {
            print("Program not found.")
        }

        Console.pause()
    }

    private func deleteProgram(college: College) {
        Console.printHeader("Delete Program")

        let id = Console.promptInt("Enter program ID:")

        if college.deleteProgram(programId: id) {
            print("Program deleted successfully.")
        } else {
            print("Cannot delete program (either not found or it has courses).")
        }

        Console.pause()
    }

    private func selectProgram(college: College) {
        Console.printHeader("Select Program")

        let id = Console.promptInt("Enter program ID:")
        guard let program = college.programs.first(where: { $0.id == id }) else {
            print("Program not found.")
            Console.pause()
            return
        }

        coursesMenu(program: program)
    }
    
    private func coursesMenu(program: ProgramModel) {
        while true {
            Console.printHeader("Courses Menu (Program: \(program.name))")

            print("1. Display All Courses")
            print("2. Add Course")
            print("3. Update Course")
            print("4. Delete Course")
            print("0. Back to Programs")

            let choice = Console.promptInt("Choose option:", validRange: 0...4)

            switch choice {
            case 1:
                displayCourses(program: program)
            case 2:
                addCourse(program: program)
            case 3:
                updateCourse(program: program)
            case 4:
                deleteCourse(program: program)
            case 0:
                return
            default:
                break
            }
        }
    }

    private func displayCourses(program: ProgramModel) {
        Console.printHeader("All Courses (Program: \(program.name))")

        if program.courses.isEmpty {
            print("No courses available in this program.")
        } else {
            for course in program.courses {
                print("ID: \(course.id) | Name: \(course.name)")
            }
        }

        Console.pause()
    }

    private func addCourse(program: ProgramModel) {
        Console.printHeader("Add Course")

        let name = Console.prompt("Enter course name:")
        let newCourse = Course(id: store.makeCourseId(), name: name)
        program.addCourse(newCourse)

        print("Course added successfully.")
        Console.pause()
    }

    private func updateCourse(program: ProgramModel) {
        Console.printHeader("Update Course")

        let id = Console.promptInt("Enter course ID:")
        let newName = Console.prompt("Enter new course name:")

        if program.updateCourse(courseId: id, newName: newName) {
            print("Course updated successfully.")
        } else {
            print("Course not found.")
        }

        Console.pause()
    }

    private func deleteCourse(program: ProgramModel) {
        Console.printHeader("Delete Course")

        let id = Console.promptInt("Enter course ID:")

        if program.deleteCourse(courseId: id) {
            print("Course deleted successfully.")
        } else {
            print("Course not found.")
        }

        Console.pause()
    }
}


