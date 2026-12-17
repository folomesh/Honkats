class Mood {
  
  PVector[] mood_positions;
  boolean[] mood_progress;
  
  float mood_timer_length = 300;
  
  Mood() {
    mood_positions = new PVector[3];
    mood_progress = new boolean[3];

    for (int i = 0; i < mood_positions.length; i++) {
      mood_positions[i] = new PVector(0,0);
    }
    mood_positions[0].set(165,325);
    mood_positions[1].set(645,150);
    mood_positions[2].set(845,322);
  }
  
  //displays an image of the specific mood (m variable) at the specified positions
  void display(int m, int i) {
    
    if (m < 3) {
    image(moodI[m], mood_positions[i].x, mood_positions[i].y);
    moodI[m].resize(50,0);
    }
  }
  
  //Times 5 seconds to use for mood progression
  void timer(int i) {
    
    //Goes up every frame
    mood_timer[i] += 1; 
    
    //Resets the Timer
    if (mood_timer[i] > mood_timer_length) {
      mood_timer[i] = 0;
      //forces the mood to progress when the timer runs out
      mood_progress[i] = true;
    }
  }
  
  //Progresses mood of the cat to the next stage
  void phases(int i) {
    if (mood_progress[i] == true) {
      cat_mood[i] +=1;
    }
    mood_progress[i] = false;
  }
}
