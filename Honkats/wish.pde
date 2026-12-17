class Wish {
  
  //variable for the transformation of a float variable into an integer
  int r;
  PVector position;
  
  Wish() {
    
    position = new PVector(0,0);
    
  }
  
  //Displays an image of the wish cloud at specified x and y values 
  void display_wish_cloud(int i, float x, float y) {
    
    position.set(x,y);
    
    if (i == 0) {
      image(wishCloud_left, position.x, position.y);
      wishCloud_left.resize(187,0);
    }
    else {
      image(wishCloud_right, position.x, position.y);
      wishCloud_right.resize(187,0);
    }
  }
  //Displays an image of a specific wish based on the i variable and at specified
  //x and y values
  void display_wish(int i, float x,float y) {

    position.set(x,y);
    
    image(wishesI[i], position.x, position.y);
    wishesI[i].resize(110,0);
    
  }
  
  //Randomises a number between 0 and 3 and translates it to an integer to return and
  //use it for the wish_items array
  int new_wish(int w) {
    float f = random(0,3);
    //re-randomises the item if it's the same as before
    if (int(f) == w) {
      new_wish(w);
    }
    else {
      r = int(f);
    }
    return r;
  }

}
