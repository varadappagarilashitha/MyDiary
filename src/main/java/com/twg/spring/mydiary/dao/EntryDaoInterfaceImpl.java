package com.twg.spring.mydiary.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.hibernate5.HibernateTemplate;
import org.springframework.stereotype.Component;

import com.twg.spring.mydiary.entities.Entry;

@Component
public class EntryDaoInterfaceImpl implements EntryInterface {

    @Autowired
    private HibernateTemplate hibernateTemplate;

    public HibernateTemplate getHibernateTemplate() {
        return hibernateTemplate;
    }

    public void setHibernateTemplate(HibernateTemplate hibernateTemplate) {
        this.hibernateTemplate = hibernateTemplate;
    }

    public void save(Entry entry) {
        hibernateTemplate.save(entry);
    }

    public void update(Entry entry) {
        hibernateTemplate.update(entry);
    }

    public void delete(Entry entry) {
        hibernateTemplate.delete(entry);
    }

    public Entry findById(int id) {
        return hibernateTemplate.get(Entry.class, id);
    }

    public List<Entry> findAll() {
        return hibernateTemplate.loadAll(Entry.class);
    }

    @SuppressWarnings("unchecked")
    public List<Entry> findByUserId(int userid) {

        return (List<Entry>) (List<?>) hibernateTemplate.findByNamedParam(
                "from Entry where userid = :userid",
                "userid",
                userid
        );
    }
}