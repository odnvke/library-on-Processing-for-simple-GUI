class ButtonT extends BaseButton implements AllButton { 
  ButtonT(String namee, float xp, float yp, float xs, float ys) {
    this.xPos = xp; this.yPos = yp; this.xSize = xs; this.ySize = ys;
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize;  
    n2=8;
    
    name = namee;
  }
  
  String getType() {return "ButtonT";}
  
  String toggleOn;
  String toggleOff;
   
  boolean toggle = false;
  boolean ptoggle = false;
  boolean chToggle = false;
   
  boolean disp_mode = false;
  
  void setNameToggle(boolean i, String a) {
    if(i) toggleOn = a;
    else toggleOff = a;
  }
  
  void setNameToggle(String a, String b) {toggleOn = a; toggleOff = b;}
  
  void setNameToggleOn(String a) {toggleOn = a;}
  void setNameToggleOff(String a) {toggleOff = a;}
  
  String getNameToggle(boolean i) {
    if(i) return toggleOn;
    return toggleOff;
  }
  
  String getNameToggleOn() {return toggleOn;}
  String getNameToggleOff() {return toggleOff;}
  
  void setDisplayMode(boolean a) {disp_mode = a;}
    
  boolean getToggle() {return toggle;}
  boolean getChToggle() {return chToggle;}
  
  void setFullValue(int a, boolean t) {
    setValue(a);
    toggle = t;
  }
  
  void setToggle(boolean t) {toggle = t;}
  void set_chToggle(boolean t) {chToggle = t;}
  
  void toggle_tick() {
    if(state[5]) toggle = !toggle;
    
    if(toggle != ptoggle) chToggle = true;
    
    ptoggle = toggle;
  }
  
  void inputTick() {
    input_tick();
    
    toggle_tick();
    
    p_stateUpdate();
  }
      
  void colorNowUpdate() {
    int st8 = 0;
    int st4 = 0;

    if (!control_col) {      
      if (toggle & disp_mode) col_now = colorClass.getColor(4);
      else {
        if (toggle) st8 = 4;
        if (state[5] & toggle) st4 = -1;
        else if (state[2]) st4 = 2;
        else if (state[1]) st4 = 1;
        else if (state[0]) st4 = 0;
        else col_now = error_col;
        col_now = colorClass.getColor(st4+st8);
      }
    }
    else col_now = cntrl_col;
    antiColorsUpdate();
  }
}
