<?php
abstract class User{
    private $id;
    private $name;
    private $prenom;
    private $email;
    private $password;
    private $role;
     private $data=[];
 public function ___construct($id,$name,$prenom,$email,$password,$role){
    $this->id=$id;
    $this->name=$name;
    $this->prenom=$prenom;
    $this->email=$email;
    $this->password=$password;
    $this->role=$role;

 }

 public function __get($key){
    return $this->data[$key];


 }
 public function __set($key,$val){
    $this->data[$key]=$val;
 }
}












?>