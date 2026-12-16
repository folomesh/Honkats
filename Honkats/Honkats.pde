//Variable declaration - leave commented
Cat[] cats;
Wish[] wishes;
boolean[] catWish_completed;
Wish wish_clouds;
int[] wish_items;

//Declaring images - leave commented
PImage[] catsI;
PImage[] wishesI;
PImage bed;
PImage wishCloud_right;
PImage wishCloud_left;


void setup() {
  size(1000, 1000);
  imageMode(CENTER);

  //Allocates image arrays with the size 3
  catsI = new PImage[3];
  wishesI = new PImage[3];
  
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
  
  //Allocates arrays with the size 3
  cats = new Cat[3];
  wishes = new Wish[3];
  wish_clouds = new Wish();
  wish_items = new int[3];
  catWish_completed = new boolean[3];
  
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
   cats[0].display(0, 300, 600);
   cats[1].display(1, 500, 430);
   cats[2].display(2, 700, 600);

  //Calls a function from the Wish class to display wish cloud, handing over a value
  //for a specific wish cloud and x&y positions
  wish_clouds.display_wish_cloud(0, 300-130, 600-175);
  wish_clouds.display_wish_cloud(1, 500+140, 430-180);
  wish_clouds.display_wish_cloud(1, 700+140, 600-180);
  //Calls a function from the Wish class to display wishes, handing over a value for a
  //specific wish and x&y positions
  wishes[0].display_wish(wish_items[0], 300-140, 600-185);
  wishes[1].display_wish(wish_items[1], 500+150, 430-190);
  wishes[2].display_wish(wish_items[2], 700+150, 600-190);


}
