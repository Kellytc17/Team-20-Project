package com.example.MicroCourse.provider.repository;

import com.example.MicroCourse.provider.entity.Review;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ReviewRepository extends JpaRepository<Review, Long> {

    List<Review> findByInstructor_Id(Long instructorId);

    List<Review> findByCustomer_Id(Long customerId);

    Optional<Review> findByIdAndInstructor_id(
        Long reviewId, Long instuctorId
    );

    void deleteByInstructor_Id(Long instructorId);
}
