package dev.ilionx.workshop.api.pet.controller;

import dev.ilionx.workshop.api.pet.model.response.CartResponse;
import io.swagger.v3.oas.annotations.Operation;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import static dev.ilionx.workshop.api.Paths.ITEMS;
import static org.springframework.http.HttpStatus.OK;
import static org.springframework.http.MediaType.APPLICATION_JSON_VALUE;

@RestController
public class ShoppingCartController {

    @ResponseStatus(OK)
    @Operation(
        summary = "Get all items from shoppingCart",
        description = "Returns a list of all items"
    )
    @GetMapping(
        path = ITEMS,
        produces = APPLICATION_JSON_VALUE
    )
    public ResponseEntity<List<CartResponse>> getAllItems() {

        List<CartResponse> items = List.of(
            new CartResponse("banana", 3, 6.89),
            new CartResponse("apple", 3, 5.35),
            new CartResponse("kiwi", 3, 0.78)
        );

        return ResponseEntity.status(OK).body(items);
    }
}
