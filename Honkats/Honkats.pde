//Variable declaration - leave commented
Cat[] cats;
Wish[] wishes;
boolean wish_completed;

//Declaring images - leave commented
//PImage[] catsI
//PImage[] wishesI;
//PImage bed;


void setup() {
  size(1000,1000);
  background(255);
  //Loading images - leave commented
  //catsI = new PImage[3];
  //wishesI = new PImage[3];
  //for (int i = 0; i < catsI.length; i++) {
    //catsI[i] = loadimage("cat " + (i) + ".png");
  //}
  //bed = loadImage("cat_bed.png");
  //for (int i = 0; i < wishes.length; i++) {
    //wishesI[i] = loadimage("wish " + (i) + ".png");
  //}
  cats = new Cat[2];
  wishes = new Wish[2];
  
  for (int i = 0; i < wishes.length; i++) {
    wishes[i].new_wish();
  }
}

void draw() {
  //Calls a function from the Cat class to display cats, handing over a value for a
  //specific cat and x&y positions - leave commented
  //cats[0].display(0, 200,600);
  //cats[1].display(1, 400,400);
  //cats[2].display(2, 600,600);
  
  //Calls a function from the Wish class to display wishes, handing over a value for a
  //specific wish and x&y positions - leave commented
  //wishes[0].display(0, 200,600+100);
  //wishes[1].display(1, 400,400+100);
  //wishes[2].display(2, 600,600+100);
  
  //if (wish_completed == true) {
    
    //wish_completed = false;
  }
}
