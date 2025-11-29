package com.javaweb.repository;

import com.javaweb.entity.UserEntity;
import com.javaweb.repository.custom.UserRepositoryCustom;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserRepository extends JpaRepository<UserEntity, Long>, UserRepositoryCustom {

    // SỬA QUAN TRỌNG: Thêm @Query với JOIN FETCH để lấy Role ngay lập tức -> Sửa lỗi login
    @Query("SELECT u FROM UserEntity u JOIN FETCH u.roles WHERE u.userName = :name AND u.status = :status")
    UserEntity findOneByUserNameAndStatus(@Param("name") String name, @Param("status") int status);

    Page<UserEntity> findByUserNameContainingIgnoreCaseOrFullNameContainingIgnoreCaseAndStatusNot(String userName, String fullName, int status, Pageable pageable);

    List<UserEntity> findByStatusAndRoles_Code(Integer status, String roleCode);

    Page<UserEntity> findByStatusNot(int status, Pageable pageable);

    long countByUserNameContainingIgnoreCaseOrFullNameContainingIgnoreCaseAndStatusNot(String userName, String fullName, int status);

    long countByStatusNot(int status);

    // Thêm JOIN FETCH cho hàm này nữa nếu cần dùng ở chỗ khác
    @Query("SELECT u FROM UserEntity u JOIN FETCH u.roles WHERE u.userName = :userName")
    UserEntity findOneByUserName(@Param("userName") String userName);

    List<UserEntity> findByIdIn(List<Long> id);
}