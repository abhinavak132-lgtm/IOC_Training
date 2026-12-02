package com.example.courses;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;

public record CourseRequest(
        @NotBlank @Size(max = 120) String title,
        @NotBlank @Size(max = 120) String instructor,
        @Size(max = 1000) String description
) {
    Course toCourse(long id) {
        String cleanDescription = description == null ? "" : description.strip();
        return new Course(id, title.strip(), instructor.strip(), cleanDescription);
    }
}
