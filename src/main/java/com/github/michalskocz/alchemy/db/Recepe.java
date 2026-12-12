package com.github.michalskocz.alchemy.db;


import io.quarkus.hibernate.orm.panache.PanacheEntity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;



@Entity
public class Recepe extends PanacheEntity {
    @Column(length = 40, nullable = false)
    public String title;

    @Column(nullable = false)
    public String description;
}
