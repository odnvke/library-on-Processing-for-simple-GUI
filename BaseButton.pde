class BaseButton extends BaseRect{
  String name;
  
  Color colorClass = new Color();
  
  int n = 8;
  int n2 = 4;

  boolean lock = false;
  
  boolean[] state = new boolean[n]; 
  
  boolean[] pstate = new boolean[n];
  
  boolean mouseStartPressedThis = false;
  
  boolean control_col = false;
  
  int col_now;
  int error_col = color(254, 0, 220);
  int cntrl_col = error_col;
  
  int stroke_col = color(0);
  int stroke_weight = 1;
  
  int antiCol = error_col;
  int antiChB = error_col;

  int antiCol() {return antiCol;}
  int antiChB() {return antiChB;}
  
  void setColorClass(Color a) {
    colorClass = a;
  }
  
  void setButtonName(String a) {name = a;}
  String getButtonName() {return name;}
  
  void setErrorColor(int a) {error_col = a;}
  int getErrorColor() {return error_col;}
  
  void setColorNow(int a) {cntrl_col = a;}
  int getColorNow() {return col_now;}
  void setModeColNow(boolean a) {control_col = a;}
  
  
  
  void setState(boolean[] a) {state = a;}
  void setState(int i, boolean a) {state[i] = a;}
  void setState(String i, boolean a) {state[stateName(i)] = a;}
  
  boolean[] getState()  {return state;}
  boolean getState(int i)  {return state[i];}
  boolean getState(String i)  {return state[stateName(i)];}

  boolean[] getPstate() {return pstate;}
  boolean getPState(int i) {return pstate[i];}
  boolean getPState(String i) {return pstate[stateName(i)];}
  
   
  
  String getValue() {         
    if (state[5]) return stateName(5);
    if (state[2]) return stateName(2);
    if (state[1]) return stateName(1);
    if (state[0]) return stateName(0);
    print("error BaseButton -> getValue");
    return "";
  }
  
  void setValue(int a) {
    for (int i = 0; i < n; i++) {state[i] = false;}
    if (a == 0) state[0] = true;
    else if (a == 1) state[1] = true;
    else if (a == 2) {state[2] = true; state[1] = true;}
    else if (a == 5) {state[5] = true; state[1] = true;}
    else print("error BaseButton -> setValue");
  }
  
  void setValue(String aS) {
    int a = stateName(aS);
    setValue(a);
  }
  
  void unlock() {lock = false;}
  void lock() {lock = true;}
  void setLock(boolean a) {lock = a;}
  boolean getLock() {return lock;}
  
  void setStrokeCol(int a) {stroke_col = a;}
  void setStrokeWeight(int a) {stroke_weight = a;}
  
  
  
  void p_stateUpdate() {
    for(int i = 0; i < n; i++) {pstate[i] = state[i];}   
  }
  
  void input_tick() {
    if (this.collidePoint(mouseX, mouseY) & GC.is_mouseAccess()) {
      GC.mouseBloked();
      state[0] = false;
      state[1] = true;
      
      if (GC.is_mouseStartPressed()) mouseStartPressedThis = true;
      
      if (mousePressed & mouseStartPressedThis) state[2] = true;
      else {state[2] = false; state[3] = false; state[4] = false;}
      
      state[3] = ((mouseButton == LEFT) & state[2]) ? true : false;
      state[4] = ((mouseButton == RIGHT) & state[2]) ? true : false;
         
      if (GC.is_mouseReleased() & pstate[2]) state[5] = true;
      else state[5] = false;
      
      state[6] = (pstate[3] & state[5]) ? true : false;
      state[7] = (pstate[4] & state[5]) ? true : false;
    }
    else {for(int i = 1; i < n; i++) {state[i] = false;}; state[0] = true; mouseStartPressedThis = false;}
  }
  
  void inputTick() {
    p_stateUpdate();
    input_tick();
  }
  
  void tick() {
    if (!lock) {
      inputTick();
    }
    colorNowUpdate();
  }
  
  
  
  void colorNowUpdate() {
    if (!control_col) {
      if (state[5])      col_now = colorClass.getColor(3);
      else if (state[2]) col_now = colorClass.getColor(2);
      else if (state[1]) col_now = colorClass.getColor(1);
      else if (state[0]) col_now = colorClass.getColor(0);
      else col_now = error_col;
    }
    else col_now = cntrl_col;
    
    antiColorsUpdate();
  }


  void antiColorsUpdate() {
    antiCol = color(a_col(red(col_now)), a_col(green(col_now)), a_col(blue(col_now)));
    if (((red(col_now) + green(col_now) + blue(col_now))/3 > 180) & min(red(col_now), green(col_now), blue(col_now)) > 150) antiChB = 0;
    else antiChB = 255;
  }
  
  float a_col(float a) {return 255 - a;} 
  
  
  void display() {
    colorNowUpdate();
    fill(col_now);
    
    strokeWeight(stroke_weight);
    stroke(stroke_col);
    rectDisplay();
  }
}
