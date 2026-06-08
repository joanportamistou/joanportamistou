package com.example.canime;

import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;

@RestController
public class CharacterController {

    public CharacterController(){

    }

    @CrossOrigin(origins = "*")
    @GetMapping("/")
    public String getIndex(){

        return "<h1>ok</h1>";
    }

    @CrossOrigin(origins = "*")
    @GetMapping("/characters")
    public List<CharacterEntity> getCharacters(){
        return new ArrayList<CharacterEntity>();
        
    }

    @CrossOrigin(origins = "*")
    @GetMapping("/characters/{index}")
    public CharacterEntity getCharacter(@PathVariable("index") String id){

        return new CharacterEntity();
    }



    @CrossOrigin(origins = "*")
    @PostMapping("/characters")
    public CharacterEntity createCharacter(@RequestBody CharacterEntity character){
        // crear el personaje
        CharacterEntity character1 = new CharacterEntity(1,"Joan","goku","src/img");


        System.out.println("se ha recibido: ");
        System.out.println(character1);

        return new CharacterEntity();
    }

    @CrossOrigin(origins = "*")
    @PutMapping("/characters/{index}")
    public CharacterEntity updateCharacter(@PathVariable("index") String id ,
                                           @RequestBody CharacterEntity character){
        // actualizar el personaje

        System.out.println("se ha recibido: ");
        System.out.println(id);
        System.out.println(character);

        return new CharacterEntity();
    }

    @CrossOrigin(origins = "*")
    @DeleteMapping("/characters/{index}")
    public CharacterEntity deleteCharacter(@PathVariable("index") String id){
        // borrar el personaje

        System.out.println("se ha recibido: ");
        System.out.println(id);

        return new CharacterEntity();
    }




}
