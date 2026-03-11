package com.jsp.ibms1.controller;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.jsp.ibms1.entity.BankTransaction;
import com.jsp.ibms1.entity.Users;
import com.jsp.ibms1.repository.BankTransactionRepo;
import com.jsp.ibms1.repository.UserBankRepo;

@Controller
public class UserBankController {
	
	@Autowired
	private UserBankRepo userrepo;
	@Autowired
	private BankTransactionRepo bankrepo;
	
	@GetMapping("/")
	public String reg() {
		return "register";
	}
	
	@PostMapping("/register")
	public String register(@ModelAttribute Users user) {
		Users u = new Users();
		u.setBalance(1000);
		u.setEmail(user.getEmail());
		u.setName(user.getName());
		u.setPassword(user.getPassword());
		userrepo.save(u);
		return "login";
	}
	
	@GetMapping("/register")
	public String register() {
		return "login";
	}
	
	@GetMapping("/login")
	public ModelAndView login(@RequestParam String email,@RequestParam String password) {
		ModelAndView view = new ModelAndView();
		Users u= userrepo.findByEmail(email);
		 
		if(u!=null && u.getEmail().equals(email) && u.getPassword().equals(password)) {
			view.addObject("user",u);
			view.setViewName("dashboard");
			return view;
		}
		view.addObject("message","Invalid credentials");
		view.setViewName("login");
		
		return view;
	}
	

	 
	@GetMapping("/logout")
	 public String logout() {
		 return "login";
	 }
	
	@PostMapping("/reset")
	public String forgot(@RequestParam String email,@RequestParam String newPassword ) {
		if(userrepo.findByEmail(email)!=null) {
			Users u = userrepo.findByEmail(email);
			u.setPassword(newPassword);
			userrepo.save(u);
			return "login";
		}
		return "forgot";
	}
	
	@GetMapping("/forgot")
	public String forgot1() {
		return "forgot";
	}
	

	
	@GetMapping("/dash")
	public String dashboard(@RequestParam String email, Model model) {

	    Users user = userrepo.findByEmail(email);

	    if (user == null) {
	        return "redirect:/login";
	    }

	    model.addAttribute("user", user);

	    return "dashboard";   
	}
	
	   @GetMapping("/transfer")
	    public String showTransferPage(@RequestParam String email, Model model) {

	        Users user = userrepo.findByEmail(email);

	        if (user == null) {
	            return "redirect:/login";
	        }

	        model.addAttribute("user", user);
	        return "transferMoney";  
	    }


	 
	    @PostMapping("/transfer")
	    public String transferMoney(@RequestParam String email,
	                                @RequestParam String toAccount,
	                                @RequestParam double amount,
	                                Model model) {

	        Users sender = userrepo.findByEmail(email);
	        Users receiver = userrepo.findByEmail(toAccount);

	        if (sender == null || receiver == null) {
	            model.addAttribute("error", "Invalid user");
	            model.addAttribute("user", sender);
	            return "transferMoney";
	        }
	        
	        
	        
	        if(sender.getId() == receiver.getId()){

	            BankTransaction t = new BankTransaction();
	            t.setAmount(amount);
	            t.setSenderId(sender.getId());
	            t.setReceiverId(receiver.getId());
	            t.setTransactionTime(LocalDate.now());
	            bankrepo.save(t);

	            model.addAttribute("message", "Self Transaction Recorded");
	            model.addAttribute("user", sender);

	            return "transferMoney";
	        }

	        if (amount > 0 && sender.getBalance() - amount >= 0) {

	            // Save Transaction
	            BankTransaction t = new BankTransaction();
	            t.setAmount(amount);
	            t.setSenderId(sender.getId());
	            t.setReceiverId(receiver.getId());
	            t.setTransactionTime(LocalDate.now());
	            bankrepo.save(t);

	            // Update Sender Balance
	            sender.setBalance(sender.getBalance() - amount);
	            userrepo.save(sender);

	            // Update Receiver Balance
	            receiver.setBalance(receiver.getBalance() + amount);
	            userrepo.save(receiver);

	            model.addAttribute("message", "Transaction Successful");
	            model.addAttribute("user", sender);

	            return "transferMoney";
	        }

	        model.addAttribute("error", "Insufficient balance or invalid amount");
	        model.addAttribute("user", sender);

	        return "transferMoney";
	    }
	    
	   

 
	    @GetMapping("/transaction")
	    public String transactionHistory(@RequestParam String email, Model model) {

	         Users u = userrepo.findByEmail(email);

	        if (u == null) {
	            return "redirect:/login";
	        }

	          List<BankTransaction> list1 = bankrepo.findBySenderId(u.getId());
	          List<BankTransaction> list = bankrepo.findByReceiverId(u.getId());
	          list.addAll(list1);

	        model.addAttribute("transactions", list);
	        model.addAttribute("user", u);

	        return "transaction";   
	    }
}
