//Variable declaration
//array for storing whether a specific item is held to initialise movement
boolean[] is_held;
Cat[] cats;
Wish[] wishes;
Item[] items;
Mood[] mood;
//variable for tenmporary tracking of whether the cat wish was just completed and
//needs to be added to the score
boolean catWish_completed;
//variable for conditional statements to prevent certain blocks of code running
//if the game has ended
boolean game_is_over;
//variable to temporatily store information about the press of try again button
//to use for a conditional statement in the reset function
boolean reset_pressed;
//variable used to store which item is held for comparison with the items cats wish
int item_held;
//an array to store which item which cat wishes for
int[] wish_items;
//an array to store each cat's mood
int[] cat_mood;
//an array to store indivifual timers for the cats' mood phases
float[] mood_timer;
//variable used for keeping track of the amound of completed wishes as the score
int wishes_completed;
Wish wish_clouds;
Game_over game_over;

//Declaring images
PImage[] catsI;
PImage[] wishesI;
PImage[] itemsI;
PImage bed;
PImage wishCloud_right;
PImage wishCloud_left;
PImage[] moodI;

//Declaring PVectors
PVector[] cat_pos;
PVector mouse_position;

//Declaring an ArrayList
ArrayList<Particles> particles;

void setup() {
  size(1000, 1000);
  imageMode(CENTER);
  
  mouse_position = new PVector(mouseX, mouseY);
  
  cat_pos = new PVector[3];
  for (int i = 0; i < cat_pos.length; i++) {
    cat_pos[i] = new PVector(0,0);
  }
  cat_pos[0].set(300,600);
  cat_pos[1].set(500,430);
  cat_pos[2].set(700,600);
  
  //Allocates image arrays with the size 3
  catsI = new PImage[3];
  wishesI = new PImage[3];
  itemsI = new PImage[3];
  moodI = new PImage[3];
  
  particles = new ArrayList<Particles>();
  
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
  for (int i = 0; i < moodI.length; i++) {
    moodI[i] = loadImage("mood" + (i) + ".png");
  }
  
  //Allocates arrays with the size
  cats = new Cat[3];
  wishes = new Wish[3];
  items = new Item[3];
  mood = new Mood[3];
  wish_items = new int[3];
  cat_mood = new int[3];
  is_held = new boolean[3];
  mood_timer = new float[3];
  
  //creates objects
  wish_clouds = new Wish();
  game_over = new Game_over();
   //<>//
  //Runs at the start to generate intiial wishes
    for (int i = 0; i < wishes.length; i++) {
      wishes[i] = new Wish();
      wish_items[i] = wishes[i].new_wish(-1);
    }
    
    //Sets cat moods to happy at the start
    for (int i = 0; i < mood.length; i++) {
      cat_mood[i] = 0;
    }
}

void draw() {
  
  mouse_position.set(mouseX, mouseY);
  
  background(255);
  //Prevents the main block of code from running if the game has ended 
  if (game_is_over == false) { //<>//
  
  //Creates new cat objects in the array until the array is filled
  for (int i = 0; i < cats.length; i++) { //<>//
    cats[i] = new Cat();
  //Calls a function from the Cat class to display cats, handing over a value for a
  //specific cat and x&y positions
    cats[i].display(i, cat_pos[i].x, cat_pos[i].y);
  }
   

  for (int i = 0; i < mood.length; i++) {
    //creates mood objects in the array
    mood[i] = new Mood();
    //runs the function to display a mood for a specific cat with cat_mood[i] storing
    //a mood of a specific cat and i being the cat number for the x&y positions
    mood[i].display(cat_mood[i], i);
    //runs a timer function so that every cat has individual timers responsible for
    //their moods
    mood[i].timer(i);
    //runs a phases function so that every cat has individual mood phases
    mood[i].phases(i);
  }
  
    //Calls a function from the Wish class to display wish cloud, handing over a value
    //for a specific wish cloud and x&y positions
    wish_clouds.display_wish_cloud(0, cat_pos[0].x-130, cat_pos[0].y-175);
    wish_clouds.display_wish_cloud(1, cat_pos[1].x+140, cat_pos[1].y-180);
    wish_clouds.display_wish_cloud(1, cat_pos[2].x+140, cat_pos[2].y-180);
    //Calls a function from the Wish class to display wishes, handing over a value for a
    //specific wish and x&y positions
    wishes[0].display_wish(wish_items[0], cat_pos[0].x-140, cat_pos[0].y-185);
    wishes[1].display_wish(wish_items[1], cat_pos[1].x+150, cat_pos[1].y-190);
    wishes[2].display_wish(wish_items[2], cat_pos[2].x+150, cat_pos[2].y-190); //<>//

    //Displays all of the items for the cats' wishes and runs the function to
    //initialise their movement
    for (int i = 0; i < items.length; i++) {
      items[i] = new Item();
      items[i].movement(i);
      items[i].display(i);
    }
    //runs the function to count completed wishes for the game score
    game_over.score_count();
  }
  //runs the function to track and display the main timer and end the game when it 
  //reaches 0
  game_over.timer();
  
  //Causes a game over in a loss if the mood progresses past sad
  for (int i = 0; i < cat_mood.length; i++) {
    if (cat_mood[i] == 3) {
      game_over.loss();
    }
  }
}

//Checks if the mouse was pressed over one of the items and stores in the variable the
//held state
void mousePressed() {
  
  if (((mouse_position.x >= ((items[0].x+225)-70)) && 
  (mouse_position.x <= items[0].x+225+70) && 
  (mouse_position.y >= ((items[0].y+850-30))) &&  //<>//
  (mouse_position.y <= items[0].y+850+30))) {
    is_held[0] = true;
    item_held = 0;
  }
  else if (((mouse_position.x >= ((items[1].x+501)-70)) && 
  (mouse_position.x <= items[1].x+501+70) && 
  (mouse_position.y >= ((items[1].y+850-30))) && 
  (mouse_position.y <= items[1].y+850+30))) {
    is_held[1] = true;
    item_held = 1;
  }
  else if (((mouse_position.x >= ((items[2].x+777)-70)) && 
  (mouse_position.x <= items[2].x+777+70) && 
  (mouse_position.y >= ((items[2].y+850-30))) && 
  (mouse_position.y <= items[2].y+850+30))) {
    is_held[2] = true;
    item_held = 2;
  }
  //functionality of the try again button allowing reset upon pressing it
  if ((game_is_over == true) && ((mouse_position.x >= 300) && (mouse_position.x <= 700)) && 
  ((mouse_position.y >= 620) && (mouse_position.y <= 700))) {
    reset_pressed = true;
  }
  //creates particles and adds them to an arraylist upon mouse press if the game has 
  //ended
  else if (game_is_over == true) {
    for (int i = 0; i <= 2; i++) {
      Particles particle = new Particles(mouse_position.x,mouse_position.y);
      particles.add(particle);
    }
  }
}

//Checks if the mouse was released over one of the cats with an appropriate item held
void mouseReleased() {
  
  if (((mouse_position.x >= cat_pos[0].x-70) && (mouse_position.x <= cat_pos[0].x+80)
  && (mouse_position.y >= cat_pos[0].y-100) && (mouse_position.y <= cat_pos[0].y+40))
  && (item_held == wish_items[0])) {
    //Temporatily stores the completed wish state for the score count
    catWish_completed = true;
    //Sets cat mood back to happy
    cat_mood[0] = 0;
    //Runs the new_wish() function and gets an integer to randomise a wish upon its 
    //completion
    wish_items[0] = wishes[0].new_wish(wish_items[0]);
    //Resets the mood timer
    mood_timer[0] = 0;
  }
  else if (((mouse_position.x >= cat_pos[1].x-70) && 
  (mouse_position.x <= cat_pos[1].x+80) && (mouse_position.y >= cat_pos[1].y-100)
  && (mouse_position.y <= cat_pos[1].y+40)) && (item_held == wish_items[1])) {
    //Temporatily stores the completed wish state for the score count
    catWish_completed = true;
    //Sets cat mood back to happy
    cat_mood[1] = 0;
    //Runs the new_wish() function and gets an integer to randomise a wish upon its 
    //completion
    wish_items[1] = wishes[1].new_wish(wish_items[1]);
    //Resets the mood timer
    mood_timer[1] = 0;
  }
  else if (((mouse_position.x >= cat_pos[2].x-70) && 
  (mouse_position.x <= cat_pos[2].x+80) && (mouse_position.y >= cat_pos[2].y-100) 
  && (mouse_position.y <= cat_pos[2].y+40)) && (item_held == wish_items[2])) {
    //Temporatily stores the completed wish state for the score count
    catWish_completed = true;
    //Sets cat mood back to happy
    cat_mood[2] = 0;
    //Runs the new_wish() function and gets an integer to randomise a wish upon its 
    //completion
    wish_items[2] = wishes[2].new_wish(wish_items[2]);
    //Resets the mood timer
    mood_timer[2] = 0;
  }
  //resets the held state for all the variables
  for (int i = 0; i < is_held.length; i++) {
    is_held[i] = false;
    item_held = -1;
  }
}
