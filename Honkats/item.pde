class Item {
  
  PVector position;
  PVector velocity;

   float gravity = 0.5;
  PVector acceleration;
  
  PVector mouse_position;
  PVector item0_position;
  PVector item1_position;
  PVector item2_position;
  
  PVector[] item_positions;
  
  float x;
  float y;
  
  Item() {
    //base velocity is equal to 0, stores accumulated acceleration
    velocity = new PVector(10,0);
    //sets the position to the specified x and y variables
    position = new PVector(x, y);
    //constant acceleration on the y axis
    acceleration = new PVector(0, gravity);
    
    mouse_position = new PVector(mouseX, mouseY);
      
    item_positions = new PVector[3];
    for (int i = 0; i < item_positions.length; i++) {
      item_positions[i] = new PVector(0,0);
    }
    item_positions[0].set(225,850);
    item_positions[1].set(501,850);
    item_positions[2].set(777,850);
  }
  
  void display(int i) {
    
    image(itemsI[i], position.x+item_positions[i].x, position.y+item_positions[i].y);
    itemsI[i].resize(150,0);
  }
  
  void movement(int i) {
    
    if (is_held[i] == true) {
      position.set(mouse_position.sub(item_positions[i]));
    }
  }
}
