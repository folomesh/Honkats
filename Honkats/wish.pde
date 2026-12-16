class Wish {
  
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
  
  //Randomises a number between 0 and 3 and translates it to an integer to use
  //for the wish_items array
  int new_wish() {
    float f = random(0,3);
    int i = int(f);
    return i;
  }
  
  //Runs the new_wish() function and gets an integer to randomise a wish upon its 
  //completion
  void wish_completed(int i) {
    
     if (catWish_completed[i] == true) {
       wish_items[i] = wishes[i].new_wish();
      catWish_completed[i] = false;
      
    }
  }
}
