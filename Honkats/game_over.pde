class Game_over {
  
  float game_timer = 3600;
  float game_timer_end = 0;
  int time_counter;
  String w;
  char ww = 330;
  char www = 225;
  String r = "Try Again";
  char rr = 370;
  char rrr = 680;
  
  PVector cat_pos = new PVector(500,500);
  
  void win() {
    w = "Your score: " + (wishes_completed); 
    game_is_over = true;
    //Displays a happy cat in the middle
    cats[0].display(0, cat_pos.x,cat_pos.y);
    wish_clouds.display_wish_cloud(1, cat_pos.x+150,cat_pos.y-180);
    image(moodI[0], cat_pos.x+157, cat_pos.y-190);
    //Display score on top of cat
    textSize(64);
    fill(0);
    game_over_text(w,ww,www);
    //Display try again button under cat
    reset();
    //Add win particles
  }
  
  void loss() {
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
  void reset() {
    noFill();
    rect(cat_pos.x-200,cat_pos.y+120,cat_pos.x-100,cat_pos.y-420);
    game_over_text(r,rr,rrr);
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
    game_is_over = false;
    game_timer = 3600;
    reset_pressed = false;
    }
  }
}
