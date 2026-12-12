package com.github.michalskocz.alchemy.db;

import io.quarkus.hibernate.orm.panache.PanacheEntity;
import jakarta.persistence.*;

@Entity
public class Ingridience extends PanacheEntity {
    @Column(nullable = false)
    public String name;

    @Column(nullable = false)
    public String description;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "recepe_id", nullable = false)
    public Recepe recepe;
}
