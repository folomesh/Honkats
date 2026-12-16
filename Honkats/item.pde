class Item {
  
  PVector position;
  PVector velocity;

   float gravity = 0.5;
  PVector acceleration;
  
  PVector mouse_position;
  PVector previous_mouse_position;
  
  float x;
  float y;
  
  Item() {
    //base velocity is equal to 0, stores accumulated acceleration
    velocity = new PVector(0,0);
    //sets the position to the specified x and y variables
    position = new PVector(x, y);
    //constant acceleration on the y axis
    acceleration = new PVector(0, gravity);
    
    mouse_position = new PVector(mouseX, mouseY);
    previous_mouse_position = new PVector(pmouseX, pmouseY);
  }
  
  void display() {

    image(itemsI[0], position.x+225, position.y+850);
    itemsI[0].resize(150,0);
    image(itemsI[1], position.x+501, position.y+850);
    itemsI[1].resize(150,0);
    image(itemsI[2], position.x+777, position.y+850);
    itemsI[2].resize(150,0);
    
  }
}
