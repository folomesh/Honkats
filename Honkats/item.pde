class Item {
  
  PVector position;

  PVector[] item_positions;
  
  float x;
  float y;
  
  Item() {
    //sets the position to the specified x and y variables
    position = new PVector(x, y);
      
    item_positions = new PVector[3];
    for (int i = 0; i < item_positions.length; i++) {
      item_positions[i] = new PVector(0,0);
    }
    item_positions[0].set(225,850);
    item_positions[1].set(501,850);
    item_positions[2].set(777,850);
  }
  
  //displays a specific item at the positions for that item using the i variable
  void display(int i) {
    
    image(itemsI[i], position.x+item_positions[i].x, position.y+item_positions[i].y);
    itemsI[i].resize(150,0);
  }
  
    //initiates movement with the mouse for the currently held item
  void movement(int i) {
    
    if (is_held[i] == true) {
      position.set(mouse_position.sub(item_positions[i]));
      mouse_position.set(mouseX,mouseY);
    }
  }
}
