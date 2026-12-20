//
//  CoursesData.swift
//  FormacionApp
//
//  Created by Eduard Giménez on 20/12/2026.
//

import Foundation

struct Data {
    static func getCourses() -> [CourseModel] {
        return [
            CourseModel(name: "Curso 1", description: "Descripción 1", duration_days: 10),
            CourseModel(name: "Curso 2", description: "Descripción 2", duration_days: 10),
            CourseModel(name: "Curso 3", description: "Descripción 3", duration_days: 10)
        ]
    }

    static func getContact() -> ContactModel {
        return ContactModel(
            email: "info@escuela.es",
            phone: "+34 910 000 000",
            url: URL(string: "https://escuela.es")!
        )
    }
}
