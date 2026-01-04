Color theme1 = new Color(); 
Text text1 = new Text();

boolean mouseReleased = false;

ButtonT b1 = new ButtonT("text",100,10,100,20);
Button b2 = new Button("random color",100,70,100,20);
ButtonS b3 = new ButtonS("",100,130,100,20);
Button b4 = new Button("random pos",100,200,100,20);

int n = 4;


float m[][] = new float[n][4];

void mouseReleased() {mouseReleased = true;}

void setTheme() {
  b1.setColorList(theme1.getList());
  b2.setColorList(theme1.getList());
  b3.setColorList(theme1.getList());
  b4.setColorList(theme1.getList());
}

boolean collidePoint(float[] m, float x, float y) {
  if ((x >= m[0] & x <= m[0]+m[2]) & (y >= m[1] & y <= m[1]+m[3])) return true;
  return false;
}

void setup() {
  frameRate(60);
  
  background(40);
  
  String[] mode_name = {"all", "onlyX", "onlyY", "Less", "More"}; 
  b3.setNames(mode_name);
  b3.setMaxSwitch(4);
  
  theme1.standartColorase(0,0);
  setTheme();

  
  size(300, 300);
}

void autoSizeChanger(int i) {
  if (i == 0) text1.autoReSizeMode(true, true, true, true);
  if (i == 1) text1.autoReSizeMode(true, true, false, false);
  if (i == 2) text1.autoReSizeMode(false, false, true, true);
  if (i == 3) text1.autoReSizeMode(true, false, true, false);
  if (i == 4) text1.autoReSizeMode(false, true, false, true);
}

void draw() {
  background(20);
  
  b1.tick();
  b2.tick();
  b3.tick();
  b4.tick();
  
  b1.display();
  b2.display();
  b3.display();
  b4.display();
  
  if(b2.getState("Clicked")) {
    theme1.randomColorase();
    setTheme();
  }
  
  autoSizeChanger(b3.getSwitchI());
  
  if (b4.getState("Clicked")) b1.setSizeX(b1.getSizeX()+2);
  
  
  if (!b1.getState("Clicked")) text1.setColor(b1.antiChB());
  text1.display(b1.getButtonName(), b1.getCenterX(), b1.getCenterY(), b1.getSizeX(), b1.getSizeY());
  
  if (!b3.getState("Clicked")) text1.setColor(b3.antiChB());
  text1.display(b3.getNames(b3.getSwitchI()), b3.getCenterX(), b3.getCenterY(), b3.getSizeX(), b3.getSizeY());
  
  if (!b2.getState("Clicked")) text1.setColor(b2.antiCol());
  text1.display(b2.getButtonName(), b2.getCenterX(), b2.getCenterY(), b2.getSizeX(), b2.getSizeY());
  
  if (!b4.getState("Clicked")) text1.setColor(b4.antiCol());
  text1.display(b4.getButtonName(), b4.getCenterX(), b4.getCenterY(), b4.getSizeX(), b4.getSizeY());
  
  mouseReleased = false;
}
