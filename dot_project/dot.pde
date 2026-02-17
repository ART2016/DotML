class dot{
  PVector pos,vel,acc;
  dBrain brain;
  int startX, startY, goalX, goalY, dotRad;
  float fit,mutateRate,wallPenalty;
  boolean green = false;
  dot(){
    startX = 0;
    startY = 0;
   pos = new PVector();
   vel = new PVector();
   acc = new PVector();
   brain = new dBrain(0);
   goalX = 0;
   goalY = 0;
   dotRad = 0;
   mutateRate = 0;
   wallPenalty = 0;
  }
  dot(int x, int y, int a, int b, int c, float f, int d, float e){
    startX = x;
    startY = y;
   pos = new PVector(x+random(4)-2, y+random(4)-2);
   vel = new PVector();
   acc = new PVector();
   brain = new dBrain(d);
   goalX = a;
   goalY = b;
   dotRad = c;
   mutateRate = f;
   wallPenalty = e;
  }
  void show(){
    if(green||brain.goal){
      fill(0,255,0);
    }
    else{
      fill(0);
    }
    ellipse(pos.x,pos.y,dotRad*2,dotRad*2);
  }
  void move(){
   vel.add(acc);
   vel.limit(5);
   pos.add(vel);
  }
  void update(){
   acc = brain.getMove();
   if(acc!=null){
     checkBounds();
     move();
   }
   show();
  }
  void checkBounds(){
   if (pos.x-dotRad<0||pos.x+dotRad>width||pos.y-dotRad<0||pos.y+dotRad>height){//check if out of bounds
    brain.alive = false;
    vel = new PVector();
   }
  }
  void calcFit(){
    float distFromGoal = dist(goalX,goalY,pos.x,pos.y);
    fit = 1.0/(distFromGoal*distFromGoal);
    if(brain.goal){
      fit = fit*((float)brain.directions.length/brain.step);
    }
    if (!brain.alive){
      fit = fit*(1-wallPenalty);
    }
  }
  dot mutate(){
    PVector[] temp = new PVector[brain.directions.length];
    for(int i=0;i<temp.length;i++){
      if(random(1)<mutateRate){
        temp[i] = PVector.fromAngle(random(2*PI));
      }
      else{
        temp[i] = brain.directions[i];
      }
    }
    dot x = new dot(startX,startY,goalX,goalY,dotRad,mutateRate,brain.directions.length,wallPenalty);
    x.brain.directions = temp;
    return(x);
  }
  dot mutate(float MR){
    PVector[] temp = new PVector[brain.directions.length];
    for(int i=0;i<temp.length;i++){
      if(random(1)<MR){
        temp[i] = PVector.fromAngle(random(2*PI));
      }
      else{
        temp[i] = brain.directions[i];
      }
    }
    dot x = new dot(startX,startY,goalX,goalY,dotRad,mutateRate,brain.directions.length,wallPenalty);
    x.brain.directions = temp;
    return(x);
  }
}
