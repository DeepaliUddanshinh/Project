package com.jsp.ibms1.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.jsp.ibms1.entity.BankTransaction;

public interface BankTransactionRepo extends JpaRepository<BankTransaction, Integer>{

	List<BankTransaction> findBySenderId(int id);
	List<BankTransaction> findByReceiverId(int id);
}
