package com.jsp.ibms1.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jsp.ibms1.entity.Users;

public interface UserBankRepo extends JpaRepository<Users, Integer>{

	Users findByEmail(String Email);
}
