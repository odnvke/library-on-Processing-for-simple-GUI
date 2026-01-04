BaseRect r1 = new BaseRect();

void mousePressed() {GC.mouseStartPressed();}
void mouseReleased() {GC.mouseReleased();}
void mouseWheel(MouseEvent event) {GC.mouseWheel(event.getCount());}


void setup() {
  smooth(0);
  
  frameRate(4);
  
  background(40);

  size(300, 300);
  
  r1.setRect(100,100,100,100);
}

void draw() {
  cursor(ARROW);
  background(20);
  
  float sx = random(170), sy = random(170);  
  float px = random(300-sx), py = random(300-sy);
  
  //if(r1.collideRect(px, py, sx, sy)) stroke(0,255,0);
  if(r1.containsRect(px, py, sx, sy)) stroke(0,255,0);
  else stroke(255,0,0);
  
  rect(px,py,sx,sy);
  
  stroke(220);
  noFill();
  r1.rectDisplay();
  
  GC.drawClose();
}
