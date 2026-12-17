class Game_over {
  
  float game_timer = 360;
  float game_timer_end = 0;
  int time_counter;
  String w;
  char ww = 330;
  char www = 225;
  String r;
  char rr;
  char rrr;
  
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
    //text("Your score: " + (wishes_completed), 40, 120);
    //Display try again button under cat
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
  }
  
  //Counts how many times cats' wishes were completed
  void score_count() {
    if (catWish_completed == true) {
      wishes_completed += 1;
      catWish_completed = false;
    }
  }
  
  void timer() {
    
    if (game_is_over == false) {
      int i = int(game_timer/60);
      time_counter = i;
      line(800, 0, 800, 100);
      line(800, 100, 1000, 100);
      textSize(64);
      fill(0);
      text((time_counter), 870, 70);
      //Goes up every frame
      game_timer -= 1; 
    }
    //Ends the game when the timer runs out
    if (game_timer <= game_timer_end) {
      win();
    }
  }
  void game_over_text(String i, char ii, char iii) {
    text(i,ii,iii);
  }
}
