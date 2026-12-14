class Wish {
  
  PVector position;
  
  //void display(int i, float x,float y) {
    //PVector position = new PVector(x,y);
    
    //Displays an image of a specific wish based on the i variable and at specified
    //x and y values - leave commented
    //image(wishesI[i], position.x, position.y)
  //}
  
  int new_wish() {
    float f = random(0,2);
    int i = int(f);
    return i;
  }
  
}
