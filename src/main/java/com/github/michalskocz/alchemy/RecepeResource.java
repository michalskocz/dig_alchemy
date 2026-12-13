package com.github.michalskocz.alchemy;

import com.github.michalskocz.alchemy.db.Ingridience;
import com.github.michalskocz.alchemy.db.Recepe;
import io.quarkus.hibernate.orm.panache.common.ProjectedFieldName;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Path("/api/recepe")
public class RecepeResource {

    private record IngridienceRecepeProjection(
            Long id,
            @ProjectedFieldName("recepe.id") Long recepeId
    ) {}

    private record RecepeSummary(String title, String description) {}

    @GET
    @Path("{ids}")
    @Produces(MediaType.APPLICATION_JSON)
    public Response validate(@PathParam("ids") String ids) {
        if (ids == null || ids.isBlank()) {
            return Response.status(Response.Status.BAD_REQUEST).build();
        }

        List<Long> parsedIds = new ArrayList<>();
        for (String rawId : ids.split(";")) {
            if (rawId.isBlank()) {
                return Response.status(Response.Status.BAD_REQUEST).build();
            }
            try {
                parsedIds.add(Long.valueOf(rawId.trim()));
            } catch (NumberFormatException e) {
                return Response.status(Response.Status.BAD_REQUEST).build();
            }
        }

        List<Long> uniqueIds = parsedIds.stream().distinct().toList();

        List<IngridienceRecepeProjection> matched = Ingridience
                .<Ingridience>find("id in ?1", uniqueIds)
                .project(IngridienceRecepeProjection.class)
                .list();

        if (matched.size() != uniqueIds.size()) {
            return Response.status(Response.Status.NOT_FOUND).build();
        }


        Set<Long> distinctRecepeIds = matched.stream()
                .map(IngridienceRecepeProjection::recepeId)
                .collect(Collectors.toSet());

        if (distinctRecepeIds.size() != 1) {
            return Response.status(Response.Status.NOT_FOUND).build();
        }

        Long targetRecepeId = distinctRecepeIds.iterator().next();
        if (targetRecepeId == null) {
            return Response.status(Response.Status.NOT_FOUND).build();
        }

        long totalWithRecepe = Ingridience.count("recepe.id = ?1", targetRecepeId);

        if (totalWithRecepe == uniqueIds.size()) {
            List<RecepeSummary> recipes = Recepe
                    .<Recepe>find("id = ?1", targetRecepeId)
                    .project(RecepeSummary.class)
                    .list();
            return Response.ok(recipes).build();
        }

        return Response.status(Response.Status.NOT_FOUND).build();
    }
}