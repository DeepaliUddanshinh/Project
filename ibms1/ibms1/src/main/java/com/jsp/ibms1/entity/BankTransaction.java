package com.jsp.ibms1.entity;
 

import java.time.LocalDate;

 

import org.hibernate.annotations.CreationTimestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;

@Entity
public class BankTransaction {
	
	@Override
	public String toString() {
		return "BankTransaction [id=" + id + ", senderId=" + senderId + ", receiverId=" + receiverId + ", amount="
				+ amount + ", transactionTime=" + transactionTime + "]";
	}
	@GeneratedValue(strategy = GenerationType.AUTO)
	@Id
	private int id;
	private int senderId;
	private int receiverId;
	private double amount;
	@CreationTimestamp
	@Column(updatable = false)
	private LocalDate transactionTime;
	public BankTransaction() {
		super();
		// TODO Auto-generated constructor stub
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public int getSenderId() {
		return senderId;
	}
	public void setSenderId(int senderId) {
		this.senderId = senderId;
	}
	public int getReceiverId() {
		return receiverId;
	}
	public void setReceiverId(int receiverId) {
		this.receiverId = receiverId;
	}
	public double getAmount() {
		return amount;
	}
	public void setAmount(double amount) {
		this.amount = amount;
	}
	public LocalDate getTransactionTime() {
		return transactionTime;
	}
	public void setTransactionTime(LocalDate transactionTime) {
		this.transactionTime = transactionTime;
	}
	
	

}