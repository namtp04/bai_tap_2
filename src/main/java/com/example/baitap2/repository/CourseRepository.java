package com.example.baitap2.repository;

import com.example.baitap2.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface CourseRepository extends JpaRepository<Course,Integer> {
    Course findByMaKhoaHoc(String maKhoaHoc);
}
