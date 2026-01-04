AllButton[] buttons = {
  new Button("",100,100,100,20), 
  new ButtonS("",100,150,100,20),
  new ButtonT("",100,200,100,20)
};


Listener l1 = new Listener();

Listener[] listeners = {new Listener(), new Listener(), new Listener()};

int n = buttons.length;

void mousePressed() {GC.mouseStartPressed();}
void mouseReleased() {GC.mouseReleased();}

void setup() {
  smooth(0);
  
  for(int i = 0; i < n; i++) {
    listeners[i].rect(0, buttons[i].getLeft(), buttons[i].getTop(),buttons[i].getSizeX(), buttons[i].getSizeY()-15);
  }
  
  frameRate(60);
  
  background(40);

  size(300, 300);
  
}

void draw() {
  cursor(ARROW);
  background(20);
   
  for(int i = 0; i < n; i++) {
    listeners[i].tick();
    if (listeners[i].getState2()) {buttons[i].setLeftTop(listeners[i].getX(), listeners[i].getY()); buttons[i].setValue(0); buttons[i].lock();}
  
    if (listeners[i].getState3()) {
      listeners[i].rect(0, buttons[i].getLeft(), buttons[i].getTop(),buttons[i].getSizeX(), buttons[i].getSizeY()-15);
      buttons[i].unlock();
    }
  }
  
  for(int i = n-1; i >= 0; i--) {
    buttons[i].tick();  
  }
  
  for(int i = 0; i < n; i++) {
    buttons[i].display();
  }
  
  //l1.display();
  
  GC.drawClose();
}
