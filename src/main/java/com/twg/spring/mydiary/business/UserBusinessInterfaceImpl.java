package com.twg.spring.mydiary.business;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.twg.spring.mydiary.dao.UserInterface;
import com.twg.spring.mydiary.entities.User;

@Transactional
@Component
public class UserBusinessInterfaceImpl implements UserBusinessInterface {

    @Autowired
    private UserInterface userInterface;

    public UserInterface getUserInterface() {
        return userInterface;
    }

    public void setUserInterface(UserInterface userInterface) {
        this.userInterface = userInterface;
    }

    @Transactional(readOnly = false)
    public void save(User user) {
        userInterface.save(user);
    }

    public void update(User user) {
        userInterface.update(user);
    }

    public void delete(User user) {
        userInterface.delete(user);
    }

    public User findById(int id) {
        return userInterface.findById(id);
    }

    public List<User> findAll() {
        return userInterface.findAll();
    }
}