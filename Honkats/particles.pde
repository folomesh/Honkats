class Particles {
  
  PVector position1;
  PVector position2;
  PVector position3;
  PVector velocity1;
  PVector velocity2;
  PVector velocity3;
  
  float gravity = 0.15;
  PVector acceleration;
  
  color c;
  
  Particles(float x, float y) {
    
     //makes the particles random fancy color
     c = color(random(0,255),random(0,255),random(0,255));
     //makes different particles move in random slightly different directions
     velocity1 = new PVector(random(1,2.5),random(-2,0));
     velocity2 = new PVector(random(-2.5,-1),random(-2,0));
     velocity3 = new PVector(random(0.5,2),random(-2,0));
     position1 = new PVector(x,y);
     position2 = new PVector(x,y);
     position3 = new PVector(x,y);
     acceleration = new PVector(0,gravity);
  }
  
  void display() {
    
    noStroke();
    fill(c);
    quad(position1.x-16,position1.y, position1.x,position1.y-30, position1.x+6,
    position1.y-30,position1.x-10,position1.y);
    quad(position2.x+16,position2.y+7, position2.x,position2.y-22, position2.x-6,
    position2.y-22,position2.x+10,position2.y+7);
    quad(position3.x-21,position3.y+15, position3.x-5,position3.y+45, position3.x+1,
    position3.y+45,position3.x-15,position3.y+15);
  }
  void movement() {
    
  velocity1.add(acceleration);
  velocity2.add(acceleration);
  velocity3.add(acceleration);
  position1.add(velocity1);
  position2.add(velocity2);
  position3.add(velocity3);
    
  }
}
