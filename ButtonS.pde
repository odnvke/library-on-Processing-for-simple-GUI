class ButtonS extends BaseButton implements AllButton {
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
