package com.example.canime;

public class CharacterEntity {
   private  int  id;
    private String name;
    private String anime ;
    private String photo ;

    public CharacterEntity(int  id, String name, String anime, String photo) {
        this.id = id;
        this.name = name;
        this.anime = anime;
        this.photo = photo;
    }

    public String getName() {

        return name;
    }

    public String toString(){

        return "personaje: " + name;
    }
}
