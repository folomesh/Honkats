class Cat {
  
  PVector position;
  
  void display(int i, float x,float y) {
    
    PVector position = new PVector(x,y);
    
    //Displays imgaes of cat beds at specified x and y values
    image(bed, position.x, position.y);
    bed.resize(350,0);
    image(bed, position.x, position.y);
    bed.resize(350,0);
    image(bed, position.x, position.y);
    bed.resize(350,0);
    
    //Displays an image of a specific cat based on the i variable and at specified
    //x and y values modified to fit cats on the beds
    image(catsI[i], position.x-10, position.y-30);
    catsI[i].resize(190,0);
  }
  
}
