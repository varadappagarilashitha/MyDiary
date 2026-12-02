package com.twg.spring.mydiary.dao;

import java.util.List;

import com.twg.spring.mydiary.entities.User;

public interface UserInterface {

    public void save(User user);

    public void update(User user);

    public void delete(User user);

    public User findById(int id);

    public List<User> findAll();
}
