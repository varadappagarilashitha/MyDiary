package com.twg.spring.mydiary.business;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.twg.spring.mydiary.dao.EntryInterface;
import com.twg.spring.mydiary.entities.Entry;

@Transactional
@Component
public class EntryBusinessInterfaceImpl implements EntryBusinessInterface {

    @Autowired
    private EntryInterface entryInterface;

    public EntryInterface getEntryInterface() {
        return entryInterface;
    }

    public void setEntryInterface(EntryInterface entryInterface) {
        this.entryInterface = entryInterface;
    }

    @Transactional(readOnly = false)
    public void save(Entry entry) {
        entryInterface.save(entry);
    }

    public void update(Entry entry) {
        entryInterface.update(entry);
    }

    public void delete(Entry entry) {
        entryInterface.delete(entry);
    }

    public Entry findById(int id) {
        return entryInterface.findById(id);
    }

    public List<Entry> findAll() {
        return entryInterface.findAll();
    }

    public List<Entry> findByUserId(int userid) {
        return entryInterface.findByUserId(userid);
    }
}