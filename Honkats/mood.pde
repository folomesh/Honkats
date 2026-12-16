class Mood {
  
  PVector[] mood_positions;
  
  float mood_timer_length = 300;
  float mood_timer = 0;
  boolean mood_progress;
  
  Mood() {
    mood_positions = new PVector[3];
    for (int i = 0; i < mood_positions.length; i++) {
      mood_positions[i] = new PVector(0,0);
    }
    mood_positions[0].set(165,325);
    mood_positions[1].set(645,150);
    mood_positions[2].set(845,322);
  }
  void display(int i) {
    
    image(moodI[i], mood_positions[i].x, mood_positions[i].y);
    moodI[i].resize(50,0);
  }
  
  //Times 5 seconds to use for mood progression.
  void timer() {
    
    //Goes up every frame
    mood_timer +=1; 
    
    //Resets the Timer
    if (mood_timer > mood_timer_length) {
      mood_timer = 0;
      mood_progress = true;
    }
  }
  void mood_phases() {
    if (mood_progress == true) {
      for (int i = 0; i < mood.length; i++) {
        cat_mood[i] +=1;
      }
      mood_progress = false;
    }
  }
}
