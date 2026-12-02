package com.example.courses;

import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.atomic.AtomicLong;

import org.springframework.stereotype.Service;

@Service
public class CourseService {
    private final ConcurrentMap<Long, Course> courses = new ConcurrentHashMap<>();
    private final AtomicLong nextId = new AtomicLong(1);

    public List<Course> list() {
        return courses.values().stream()
                .sorted(Comparator.comparingLong(Course::id))
                .toList();
    }

    public Optional<Course> find(long id) {
        return Optional.ofNullable(courses.get(id));
    }

    public Course create(CourseRequest request) {
        Course course = request.toCourse(nextId.getAndIncrement());
        courses.put(course.id(), course);
        return course;
    }

    public Optional<Course> update(long id, CourseRequest request) {
        return Optional.ofNullable(courses.computeIfPresent(id, (key, course) -> request.toCourse(key)));
    }

    public boolean delete(long id) {
        return courses.remove(id) != null;
    }
}
