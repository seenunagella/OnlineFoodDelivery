package com.tap.Dao;

import java.util.*;

import com.tap.Model.User;

public interface UserDAO {
	
	User getUser(int id);
	List<User> getAllUser();
	int insertUser(User u);
    void updateUser(User u);
    void deleteUser(int id);
    User getUserByEmail(String email);

}
