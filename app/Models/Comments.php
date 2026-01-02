 <?php
 
 class Comments{
    private $id;
    private $nomreader;
    private $id_article;
    private  $contenue;
    private $date;
    public function __construct($id,$nomreader,$id_article,$contenue,$date){
        $this->id=$id;
        $this->nomreader=$nomreader;
        $this->id_article=$id_article;
        $this->contenue=$contenue;
    }
 }
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 ?>