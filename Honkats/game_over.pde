class Game_over {
  
  float game_timer = 3600;
  float game_timer_end = 0;
  //variable used for storing the time in seconds to show the player time left
  int time_counter;
  //variables for the text function
  String w;
  char ww = 330;
  char www = 225;
  String r = "Try Again";
  char rr = 370;
  char rrr = 680;
  
  PVector cat_pos = new PVector(500,500);
  
  void win() {
    //assigns the variable w with the text to use in the text function
    w = "Your score: " + (wishes_completed);
    //switches the game state to end of the game preventing gameplay
    game_is_over = true;
    //Displays a happy cat in the middle
    cats[0].display(0, cat_pos.x,cat_pos.y);
    wish_clouds.display_wish_cloud(1, cat_pos.x+150,cat_pos.y-180);
    image(moodI[0], cat_pos.x+157, cat_pos.y-190);
    //Display score on top of cat
    textSize(64);
    fill(0);
    //relays the variables to the text function to display the game score
    game_over_text(w,ww,www);
    //Displays the try again button
    reset();
    //Displays and moves the particles that appear when the mouse is pressed
    for (int i = 0; i < particles.size(); i++) {
      Particles particle = particles.get(i);
      particle.display();
      particle.movement();
    }
  }
  
  void loss() {
    //switches the game state to end of the game preventing gameplay
    game_is_over = true;
    //Displays a sad cat in the middle
    cats[0].display(0, cat_pos.x,cat_pos.y);
    wish_clouds.display_wish_cloud(1, cat_pos.x+150,cat_pos.y-180);
    image(moodI[2], cat_pos.x+157, cat_pos.y-190);
    moodI[2].resize(50,0);
    //Display try again button under cat
    reset();
  }
  
  //Counts how many times cats' wishes were completed
  void score_count() {
    if (catWish_completed == true) {
      wishes_completed += 1;
      catWish_completed = false;
    }
  }
  
  void timer() {
    
    //Counts the time left until the timer hits 0
    if (game_is_over == false) {
      int i = int(game_timer/60);
      time_counter = i;
      line(800, 0, 800, 100);
      line(800, 100, 1000, 100);
      //Displays time left on the screen
      textSize(64);
      fill(0);
      text((time_counter), 870, 70);
      //Goes down every frame
      game_timer -= 1; 
    }
    //Ends the game when the timer runs out
    if (game_timer <= game_timer_end) {
      win();
    }
  }
  //Places the needed text (i variable) in the needed place with the use of ii and iii
  //variables
  void game_over_text(String i, char ii, char iii) {
    text(i,ii,iii);
  }
  
  //displays the try again button and resets the game state
  void reset() {
    //displays the button
    noFill();
    rect(cat_pos.x-200,cat_pos.y+120,cat_pos.x-100,cat_pos.y-420);
    game_over_text(r,rr,rrr);
    
    //resets upon try again button being pressed
    if (reset_pressed == true) {
      //Generates intiial wishes
      for (int i = 0; i < wishes.length; i++) {
        wishes[i] = new Wish();
        wish_items[i] = wishes[i].new_wish(-1);
      }
    
      //Resets cat moods to happy
      for (int i = 0; i < mood.length; i++) {
        cat_mood[i] = 0;
      }
    //resets game end state
    game_is_over = false;
    //resets the game timer
    game_timer = 3600;
    //resets the cats' mood timers
    for (int i = 0; i < mood_timer.length; i++) {
      mood_timer[i] = 0;
    }
    //sets the variable to false to prevent the bloock of code running again until
    //being pressed again
    reset_pressed = false;
    }
  }
}
