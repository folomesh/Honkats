//Variable declaration
boolean is_held;
Cat[] cats;
Wish[] wishes;
Item items;
boolean catWish_completed;
int item_held;
Wish wish_clouds;
int[] wish_items;
float wishes_completed;

//Declaring images
PImage[] catsI;
PImage[] wishesI;
PImage[] itemsI;
PImage bed;
PImage wishCloud_right;
PImage wishCloud_left;

PVector cat0_pos = new PVector(300,600);
PVector cat1_pos = new PVector(500,430);
PVector cat2_pos = new PVector(700,600);

void setup() {
  size(1000, 1000);
  imageMode(CENTER);

  //Allocates image arrays with the size 3
  catsI = new PImage[3];
  wishesI = new PImage[3];
  itemsI = new PImage[3];
  
  //Loads images
  for (int i = 0; i < catsI.length; i++) {
    catsI[i] = loadImage("cat" + (i) + ".png");
  }
  bed = loadImage("cat_bed.png");
  wishCloud_left = loadImage("wish_cloud_l.png");
  wishCloud_right = loadImage("wish_cloud_r.png");
  for (int i = 0; i < wishesI.length; i++) {
    wishesI[i] = loadImage("wish" + (i) + ".png");
  }
  for (int i = 0; i < itemsI.length; i++) {
    itemsI[i] = loadImage("item" + (i) + ".png");
  }
  
  //Allocates arrays with the size 3
  cats = new Cat[3];
  wishes = new Wish[3];
  wish_clouds = new Wish();
  wish_items = new int[3];
  
  items = new Item();
  
  //Runs at the start to generate intiial wishes
    for (int i = 0; i < wishes.length; i++) {
      wishes[i] = new Wish();
      wish_items[i] = wishes[i].new_wish();
    }

}

void draw() {
  
  background(255);
   //creates new cat objects in the array until the array is filled
   for (int i = 0; i < cats.length; i++) {
     cats[i] = new Cat();
   }
  //Calls a function from the Cat class to display cats, handing over a value for a
  //specific cat and x&y positions
   cats[0].display(0, cat0_pos.x, cat0_pos.y);
   cats[1].display(1, cat1_pos.x, cat1_pos.y);
   cats[2].display(2, cat2_pos.x, cat2_pos.y); //<>//
   
  items.display();

  //Calls a function from the Wish class to display wish cloud, handing over a value
  //for a specific wish cloud and x&y positions
  wish_clouds.display_wish_cloud(0, cat0_pos.x-130, cat0_pos.y-175);
  wish_clouds.display_wish_cloud(1, cat1_pos.x+140, cat1_pos.y-180);
  wish_clouds.display_wish_cloud(1, cat2_pos.x+140, cat2_pos.y-180);
  //Calls a function from the Wish class to display wishes, handing over a value for a
  //specific wish and x&y positions
  wishes[0].display_wish(wish_items[0], cat0_pos.x-140, cat0_pos.y-185);
  wishes[1].display_wish(wish_items[1], cat1_pos.x+150, cat1_pos.y-190);
  wishes[2].display_wish(wish_items[2], cat2_pos.x+150, cat2_pos.y-190);
  

}

void mousePressed() {
  
  println(item_held);
  if (((mouseX >= ((items.x+225)-70)) && (mouseX <= items.x+225+70) && 
  (mouseY >= ((items.y+850-30))) && (mouseY <= items.y+850+30))) {
    is_held = true;
    item_held = 0;
  }
  else if (((mouseX >= ((items.x+501)-70)) && (mouseX <= items.x+501+70) && 
  (mouseY >= ((items.y+850-30))) && (mouseY <= items.y+850+30))) {
    is_held = true;
    item_held = 1;
  }
  else if (((mouseX >= ((items.x+777)-70)) && (mouseX <= items.x+777+70) && 
  (mouseY >= ((items.y+850-30))) && (mouseY <= items.y+850+30))) {
    is_held = true;
    item_held = 2;
  }
}

void mouseReleased() {
  
  if (((mouseX >= cat0_pos.x-80) && (mouseX <= cat0_pos.x+90) && 
  (mouseY >= cat0_pos.y-100) && (mouseY <= cat0_pos.y+40)) && 
  (item_held == wish_items[0])) {
    catWish_completed = true;
    //!!! make the item disappear and come back to its place
    //Runs the new_wish() function and gets an integer to randomise a wish upon its 
    //completion
    wish_items[0] = wishes[0].new_wish();
  }
  else if (((mouseX >= cat1_pos.x-80) && (mouseX <= cat1_pos.x+90) && 
  (mouseY >= cat1_pos.y-100) && (mouseY <= cat1_pos.y+40)) && 
  (item_held == wish_items[1])) {
    is_held = false;
    catWish_completed = true;
    //!!! make the item disappear and come back to its place
    //Runs the new_wish() function and gets an integer to randomise a wish upon its 
    //completion
    wish_items[1] = wishes[1].new_wish();
  }
  else if (((mouseX >= cat2_pos.x-80) && (mouseX <= cat2_pos.x+90) && 
  (mouseY >= cat2_pos.y-100) && (mouseY <= cat2_pos.y+40)) && 
  (item_held == wish_items[2])) {
    is_held = false;
    catWish_completed = true;
    //!!! make the item disappear and come back to its place
    //Runs the new_wish() function and gets an integer to randomise a wish upon its 
    //completion
    wish_items[2] = wishes[2].new_wish();
  }
  is_held = false;
}
