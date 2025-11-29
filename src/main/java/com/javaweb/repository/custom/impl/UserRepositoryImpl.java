package com.javaweb.repository.custom.impl;

import com.javaweb.entity.UserEntity;
import com.javaweb.repository.custom.UserRepositoryCustom;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import java.util.List;

@Repository
public class UserRepositoryImpl implements UserRepositoryCustom {

	@PersistenceContext
	private EntityManager entityManager;

	@Override
	public List<UserEntity> findByRole(String roleCode) {
		// SỬA: Dùng JPQL và JOIN FETCH để lấy luôn roles, tránh lỗi Lazy
		StringBuilder sql = new StringBuilder("SELECT u FROM UserEntity u JOIN FETCH u.roles r WHERE r.code = :roleCode AND u.status = 1");
		Query query = entityManager.createQuery(sql.toString(), UserEntity.class);
		query.setParameter("roleCode", roleCode);
		return query.getResultList();
	}

	@Override
	public List<UserEntity> getAllUsers(Pageable pageable) {
		// SỬA: Dùng JPQL thay vì Native Query để Hibernate quản lý Entity tốt hơn
		StringBuilder sql = new StringBuilder("SELECT u FROM UserEntity u WHERE u.status = 1");

		Query query = entityManager.createQuery(sql.toString(), UserEntity.class);

		// Phân trang trong JPQL
		query.setFirstResult((int) pageable.getOffset());
		query.setMaxResults(pageable.getPageSize());

		return query.getResultList();
	}

	@Override
	public int countTotalItem() {
		// SỬA: Dùng COUNT(*) để đếm, KHÔNG được load hết list ra rồi .size() (rất nặng)
		String sql = "SELECT COUNT(u) FROM UserEntity u WHERE u.status = 1";
		Query query = entityManager.createQuery(sql);
		return ((Long) query.getSingleResult()).intValue();
	}
}