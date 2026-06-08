package com.example.canime;
import org.springframework.stereotype.Service;

import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class CharacterService {
    List<CharacterEntity> characters = new ArrayList<>();
    File file = new File("main/java/com/example/canime/characters.csv");

    public List <CharacterEntity> getCharacters(){
      return  characters;
    }



}
