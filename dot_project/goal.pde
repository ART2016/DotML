class goal{
  PVector pos;
  int rad;
  goal(int x, int y, int z){
   pos = new PVector(x,y); 
   rad = z;
  }
  void update(){
   show(); 
  }
  void show(){
    fill(0,0,255);
   ellipse(pos.x,pos.y,rad*2,rad*2); 
  }
}
