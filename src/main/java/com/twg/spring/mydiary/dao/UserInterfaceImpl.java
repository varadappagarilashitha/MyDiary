package com.twg.spring.mydiary.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.orm.hibernate5.HibernateTemplate;

import com.twg.spring.mydiary.entities.User;
@Component
public class UserInterfaceImpl implements UserInterface {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
        this.hibernateTemplate = hibernateTemplate;
    }

    public void save(User user) {
        hibernateTemplate.save(user);
    }

    public void update(User user) {
        hibernateTemplate.update(user);
    }

    public void delete(User user) {
        hibernateTemplate.delete(user);
    }

    public User findById(int id) {
        return hibernateTemplate.get(User.class, id);
    }

    public List<User> findAll() {
        return hibernateTemplate.loadAll(User.class);
    }
}