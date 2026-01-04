VisualRect r = new VisualRect();

static boolean mouseReleased = false;

void mouseReleased() {mouseReleased = true;}


void setup() {
  smooth(0);
  
  r.setRect(100, 100, 100, 40);
  r.setBorderRadius(5);
  r.setFullBorderRadius();
  r.setHalfBorderRadius();
  
  frameRate(60);
  
  background(40);

  size(300, 300);
}

void draw() {
  background(20);
  noFill();
  
  r.setRect(100, 100, (sin(millis()*0.00054)+1)*10+45, (sin(millis()*0.00023)+1)*10+45);
  r.setFullBorderRadius();
  //r.setBorderRadius((sin(millis()*0.0004)+1)*10);
  
  r.draw_rect();
  
  mouseReleased = false;
}
