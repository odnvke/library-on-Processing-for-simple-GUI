





//Button b1;
//ArrayList<Button> bList;

//void mousePressed() {GC.mouseStartPressed();}
//void mouseReleased() {GC.mouseReleased();}
//void mouseWheel(MouseEvent event) {GC.mouseWheel(event.getCount());}

//void draw() {
//  setup_gui();
//  GC.drawClose();
//} 

//void setup_gui() {
//  b1 = new Button("", 100, 100, 100, 100);
  
//  bList.add(b1);
//}

//void tick_gui() {
//  for (Button part : bList) {
//    part.tick();
//  }
//}

//void display_gui() {
//  for (Button part : bList) {
//    part.display();
//  }
//}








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

class BaseRect {
  float xPos = 0, yPos = 0;
  float xSize = 0, ySize = 0;
  
  float xpos, ypos, xsize, ysize;  
  
  int modeXp = 00, modeYp = 00;
  int modeXs = 00, modeYs = 00;
  
  float diagonal;
  
  float[] pXYsXY = new float[5];
  
  //void BaseRect(){}
  
  void setRect(float xp, float yp, float xs, float ys) {
    xPos = xp; yPos = yp; xSize = xs; ySize = ys;
    pXYsXY_update();
  }
  
  void setRect(float[] pXYsXY) {
    xPos = pXYsXY[0]; yPos = pXYsXY[1]; xSize = pXYsXY[2]; ySize = pXYsXY[3];
    pXYsXY_update();
  }
  
  void setLeftTop(float x, float y) {modeXp = 10; modeYp = 10; xpos = x; ypos = y; buff();}
  void setRightTop(float x, float y) {modeXp = 12; modeYp = 10; xpos = x; ypos = y; buff();}
  void setLeftBottom(float x, float y) {modeXp = 10; modeYp = 12; xpos = x; ypos = y; buff();}
  void setRightBottom(float x, float y) {modeXp = 12; modeYp = 12; xpos = x; ypos = y; buff();}
  
  void setLeft(float x) {modeXp = 10; xpos = x; buff();}
  void setRight(float x) {modeXp = 12; xpos = x; buff();}
  void setTop(float y) {modeYp = 10; ypos = y; buff();}
  void setBottom(float y) {modeYp = 12; ypos = y; buff();}
  
  void setCenterXY(float x, float y) {modeXp = 11; modeYp = 11; xpos = x; ypos = y; buff();}
  void setCenterX(float x) {modeXp = 11; xpos = x; buff();}
  void setCenterY(float y) {modeYp = 11; xpos = y; buff();}
  
  void setSizeXY(float x, float y) {modeXs = 10; modeYs = 10; xsize = x; ysize = y; buff();}  
  void setSizeX(float x) {modeXs = 10; xsize = x; buff();}  
  void setSizeY(float y) {modeYs = 10; ysize = y; buff();}  
  void setSizeDiagonal(float d) {modeXs = 11; modeYs = 11; diagonal = d; buff();}
  void setSizeDiagonalX(float d, float x) {modeXs = 11; xsize = x; diagonal = d; buff();}
  void setSizeDiagonalY(float d, float y) {modeYs = 11; ysize = y; diagonal = d; buff();}
  
  float getLeft() {return xPos;}
  float getRight() {return xPos+xSize;}
  float getTop() {return yPos;}
  float getBottom() {return yPos+ySize;}
  float getCenterX() {return xPos+xSize/2;}
  float getCenterY() {return yPos+ySize/2;}
  float getSizeX() {return xSize;}
  float getSizeY() {return ySize;}
  
  float getDiagonal() {return diagonal;}
  
  float[] get_pXYsXY() {return pXYsXY;}
  
  private void pXYsXY_update() {
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize;
  }
  
  void buff() {
    if (modeXp == 10) xPos = xpos;
    else if (modeXp == 11) xPos = xpos - xSize/2;
    else if (modeXp == 12) xPos = xpos - xSize;

    if (modeYp == 10) yPos = ypos;
    else if (modeYp == 11) yPos = ypos - ySize/2;
    else if (modeYp == 12) yPos = ypos - ySize;

    if (modeXs == 11 & modeYs == 11) {xSize = diagonal * sin(45); ySize = diagonal * sin(45);}
    else if (modeXs == 11) {xSize = xsize; ySize = sqrt(diagonal*diagonal - xsize*xsize);} 
    else if (modeYs == 11) {ySize = ysize; xSize = sqrt(diagonal*diagonal - ysize*ysize);} 
    else if (modeXs == 10) xSize = xsize;
    if (modeYs == 10) ySize = ysize;
    
    pXYsXY_update();
    
    diagonal = sqrt(xSize*xSize + ySize*ySize);
  }
   
  void rectDisplay() {rect(xPos, yPos, xSize, ySize);}
  
  
  boolean collidePoint(float x, float y) {
    if ((x >= xPos & x <= xPos+xSize) & (y >= yPos & y <= yPos+ySize)) return true;
    return false;
  }
  
  private boolean collideVHLine(float x, float y, float x2, float y2) {
    if (collidePoint(x, y) | collidePoint(x2, y2)) return true;
    
    if (x == x2) {
      if (((x >= this.getLeft()) & (x <= this.getRight())) & ((min(y, y2) <= this.getTop()) & (max(y, y2) >= this.getBottom()))) return true; 
    }
    
    if (y == y2) {
      if (((y >= this.getTop()) & (y <= this.getBottom())) & ((min(x, x2) <= this.getLeft()) & (max(x, x2) >= this.getRight()))) return true; 
    }
    return false;
  }
  
  boolean collideRect(float x, float y, float xs, float ys) {
    return collide_Rect(x, y, xs, ys);
  } 
  boolean collideRect(float[] ar) {
    return collide_Rect(ar[0], ar[1], ar[2], ar[3]);
  } 
  
  boolean containsRect(float x, float y, float xs, float ys) {
    return contains_Rect(x, y, xs, ys);
  } 
  boolean containsRect(float[] ar) {
    return contains_Rect(ar[0], ar[1], ar[2], ar[3]);
  } 
  
  boolean collide_Rect(float x, float y, float xs, float ys) {  
    if (collideVHLine(x   , y   , x+xs, y   )) return true;
    if (collideVHLine(x+xs, y   , x+xs, y+ys)) return true;
    if (collideVHLine(x+xs, y+ys, x   , y+ys)) return true;
    if (collideVHLine(x   , y+ys, x   , y   )) return true;
    
    return false;
  }
  
  boolean contains_Rect(float x, float y, float xs, float ys) {  
    if (collidePoint(      x,    y   )) {
      if (collidePoint(    x,    y+ys))   {
        if (collidePoint(  x+xs, y   ))     {
          if (collidePoint(x+xs, y+ys))       {
            return true;
          }
        }
      }
    }    
    return false;
  } 
}

class Button extends BaseButton{
  Button(String namee,float xp, float yp, float xs, float ys) {
    this.xPos = xp; this.yPos = yp; this.xSize = xs; this.ySize = ys;
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize; 
    name = namee;
  }
  
  Button(String namee,float[] ar) {
    this.xPos = ar[0]; this.yPos = ar[1]; this.xSize = ar[2]; this.ySize = ar[3];
    pXYsXY = ar;
    name = namee;
  }
  
  String getType() {return "Button";}
}



class ButtonS extends BaseButton{
  ButtonS(String namee, float xp, float yp, float xs, float ys) {
    this.xPos = xp; this.yPos = yp; this.xSize = xs; this.ySize = ys;
    pXYsXY[0] = xPos; pXYsXY[1] = yPos; pXYsXY[2] = xSize; pXYsXY[3] = ySize;  
    name = namee;
  }
  
  String getType() {return "ButtonS";}
  
  String[] names;
  
  int pswitch_i = 0;
  int switch_i = 0;
  int switch_min = 0;
  int switch_max = 5;
  int switch_plusL = 1;
  int switch_plusR = -1;
  
  void setSwitchNames(String[] a) {names = a;}
  void setSwitchNames(int i, String a) {names[i] = a;}
  
  String[] getSwitchNames() {return names;}
  String getSwitchNames(int i) {return names[i];}
  
  void setMinSwitch(int a) {switch_min = a;}
  void setMaxSwitch(int a) {switch_max = a;}
  void setPlusL(int a) {switch_plusL = a;}
  void setPlusR(int a) {switch_plusR = a;}
  void setSwitchI(int a) {switch_i = a;}
  
  int getSwitchI() {return switch_i;}
  int getPswitchI() {return switch_i;}
  
  void set_pswitchI(int a) {pswitch_i = a;}
  
  void inputTick() {
    input_tick();
    p_stateUpdate();
    
    if (state[6]) switch_i += switch_plusL;
    if (state[7]) switch_i += switch_plusR;
      
    if (switch_i > switch_max) switch_i -= switch_max+1;
    if (switch_i < switch_min) switch_i += switch_max+1;
    
    pswitch_i = switch_i;
  }
}

class ButtonT extends BaseButton{ 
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



static class GC {
  static boolean mouseAccess = true;
  static boolean mouseReleased = false;
  static boolean mouseStartPressed = false;
  static int mouseWheel = 0;
  
  static void mouseBloked() {mouseAccess = false;}
  static void mouseStartPressed() {mouseStartPressed = true;}
  static void mouseReleased() {mouseReleased = true;}
  static void mouseWheel(int a) {mouseWheel += a;}
 
  static boolean is_mouseWheel() {return mouseWheel != 0;}
  static int get_mouseWheel() {return mouseWheel;}
  static boolean is_mouseAccess() {return mouseAccess;}
  static boolean is_mouseReleased() {return  mouseReleased;}
  static boolean is_mouseStartPressed() {return  mouseStartPressed;}
  
  static void drawClose() {
    mouseReleased = false;
    mouseStartPressed = false;
    mouseAccess = true;
    mouseWheel = 0;
  }
}




int stateName(String a) {
  String[] nSt0 = { "0", "none"};
  String[] nSt1 = {"1"};
  String[] nSt2 = {"2", "pressed"};
  String[] nSt2L = {"2l", "pressedleft"};
  String[] nSt2R = {"2r", "pressedright"};
  String[] nSt3 = {"3", "clicked"};
  String[] nSt3L = {"3l", "clickedleft"};
  String[] nSt3R = {"3r", "clickedright"};
  
  a = a.toLowerCase(); 
  
  if(test_contane(nSt0, a)) return 0;
  if(test_contane(nSt1, a)) return 1;
  if(test_contane(nSt2, a)) return 2;
  if(test_contane(nSt2L, a)) return 3;
  if(test_contane(nSt2R, a)) return 4;
  if(test_contane(nSt3, a)) return 5;
  if(test_contane(nSt3L, a)) return 6;
  if(test_contane(nSt3R, a)) return 7;
  
  return -1;
  
}

String stateName(int a) { 
  if(a == 0) return "0";
  if(a == 1) return "1";
  if(a == 2) return "2";
  if(a == 3) return "2L";
  if(a == 4) return "2R";
  if(a == 5) return "3";
  if(a == 6) return "3L";
  if(a == 7) return "3R";
  return "error";
  
}

boolean test_contane(String[] str, String a_con) {
  for (int i = 0; i < str.length; i++) {if (a_con.equals(str[i])) return true;}
  return false;
}

float GCnorm(float n, float a, float b) {
  if (n >= b) return b;
  if (n <= a) return a;
  return n;
} 



class Color {
  Color(int a, int b) {
    standartColorase(a, b);
  }
  
  Color() {
    standartColorase(0, 0);
  }
  
  int n = 8;
  
  int[] matrix = new int[n];
  
  int colorPalette(int a) {
  float[] rgb2 = new float[4];
    
  float[] rgb = new float[4];  
  
  if (a==0) {rgb[0]=1; rgb[1]=1; rgb[2]=1;}
    else {
      a -= 1;

      if (a%8==0) {rgb2[0]=1; rgb2[1]=0; rgb2[2]=0;}
      if (a%8==1) {rgb2[0]=1; rgb2[1]=0.5; rgb2[2]=0;}
      if (a%8==2) {rgb2[0]=1; rgb2[1]=0; rgb2[2]=0.5;}
      if (a%8==3) {rgb2[0]=1; rgb2[1]=0.5; rgb2[2]=0.5;}
      if (a%8==4) {rgb2[0]=1; rgb2[1]=1; rgb2[2]=0;}
      if (a%8==5) {rgb2[0]=1; rgb2[1]=1; rgb2[2]=0.5;}
      if (a%8==6) {rgb2[0]=1; rgb2[1]=0; rgb2[2]=1;}
      if (a%8==7) {rgb2[0]=1; rgb2[1]=0.5; rgb2[2]=1;}
      
      int i = a/8;

      rgb[0] = rgb2[i%3];
      rgb[1] = rgb2[(1+i)%3];
      rgb[2] = rgb2[(2+i)%3];
    }
  return color(rgb[0],rgb[1],rgb[2]);
  }
  
  void standartColorase(int a, int e) {
    int[] c = new int[n];
    
    if (e == 0) {c[0]=30; c[1]=50; c[2]=100; c[3]=200; c[4]=190; c[5]=200; c[6]=190; c[7]=230;}
    if (e == 1) {c[0]=100; c[1]=120; c[2]=150; c[3]=220; c[4]=200; c[5]=210; c[6]=180; c[7]=150;} 
    
    standartColorase(a, c);
  }
  
  void standartColorase(int a, int[] e) {   

    for(int i = 0; i < n; i++) {
      matrix[i] = color(e[i]*red(a), e[i]*green(a), e[i]*blue(a));
    }
  }
  
  void randomColorase() {
    for(int i = 0; i < n; i++) {
      matrix[i] = color(random(255),random(255),random(255));
    }
  }
    
  
  int[] getList() {return matrix;}
  int getColor(int a) {return matrix[a];}
  
  void setList(int[] a) {matrix = a;}
  void setColor(int col, int i) {matrix[i] = col;}
}




class Text {
  
  float size = 16; 
  float new_size;
  float new_sizeX;
  float new_sizeY;
  
  int alX = CENTER;
  int alY = CENTER;
  
  int col = 255;
  
  boolean autoReSizeLessX = true;
  boolean autoReSizeMoreX = true;
  boolean autoReSizeLessY = true;
  boolean autoReSizeMoreY = true;
    
  void autoReSizeMode(boolean a, boolean b, boolean c, boolean d) {
  autoReSizeLessX = a;
  autoReSizeMoreX = b;
  autoReSizeLessY = c;
  autoReSizeMoreY = d;  
  }
  
  void setSize(float i) {size = i;}
  void setAlign(int a, int b) {alX = a; alY = b;}
  void setAlignX(int a) {alX = a;}
  void setAlignY(int a) {alY = a;}
  void setColor(int a) {col = a;}
 
  float getNew_size() {return new_size;}
  float getSize() {return size;}
  int getAlignX() {return alX;}
  int getAlignY() {return alY;}
  int getCol() {return col;}
  
 
  void display(String str, float x, float y) {
    textSize(size);
    textAlign(alX, alY);
    fill(col);

    text(str, x, y);
  }
  
  void display(String str, float x, float y, float sizeX, float sizeY) {
    textSize(size);
    textAlign(alX, alY);
    fill(col);
    if(autoReSizeLessX | autoReSizeMoreX | autoReSizeLessY | autoReSizeMoreY) {
      if (autoReSizeLessX & textWidth(str) < sizeX) {new_sizeX = sizeX / (str.length()*0.55);}
      if (autoReSizeMoreX & textWidth(str) > sizeX) {new_sizeX = sizeX / (str.length()*0.55);}
      
      if(!autoReSizeMoreX & !autoReSizeLessX) new_sizeX = pow(10, 10);
      
      if (autoReSizeLessY & size < sizeY) {new_sizeY = sizeY;}
      if (autoReSizeMoreY & size > sizeY) {new_sizeY = sizeY;}
      
      if(!autoReSizeMoreY & !autoReSizeLessY) new_sizeY = pow(10, 10);
      
      new_size = min(new_sizeX, new_sizeY);
      if(new_size != pow(10, 10)) textSize(new_size);
      
    text(str, x, y);
    }
  }
}
