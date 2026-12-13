package com.github.michalskocz.alchemy;

import com.github.michalskocz.alchemy.db.Ingridience;
import io.quarkus.panache.common.Sort;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import java.awt.*;

@Path("/api/ingr")
public class IngridienceResources {
    private record IngridienceSummary(Long id, String name, String description) { }


    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public Response getAll() {
        var query = Ingridience.findAll(Sort.by("name"))
                .project(IngridienceSummary.class);


        return Response.ok(query.list()).build();
    }
}
