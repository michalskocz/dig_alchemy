package com.github.michalskocz.alchemy;

import com.github.michalskocz.alchemy.db.Recepe;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;


@Path("/api/recepe")
public class RecepeResource {

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public Response getAll() {
        return Response.ok(Recepe.listAll()).build();
    }

    @GET
    @Path("{id}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response getById(@PathParam("id") Long id) {
        return Recepe.findByIdOptional(id)
                .map(recepy -> Response.ok(recepy).build())
                .orElse(Response.status(Response.Status.NOT_FOUND).build());
    }


}
