class dot_population{
  ArrayList<dot> dots;
  goal g;
  int dotRad = 4;
  int goalRad = 8;
  int dotStX = width/2;
  int dotStY = height-height/10;
  int dotNum = 25;
  int dotMaxStep = 350;
  float mutateRate = .1;
  float wallPenalty = .25;
  dot_population(){
    dots = new ArrayList<dot>();
    g = new goal(width/2, height/7, goalRad);
    for(int i=0;i<dotNum;i++){
     dots.add(new dot(dotStX,dotStY,width/2,height/10, dotRad, mutateRate, dotMaxStep, wallPenalty)); 
    }
  }
  void update(){
   for(dot d:dots){
    d.update();
    checkCollision(d);
    }
    g.update();
  }
  float checkCollision(dot d){
    if(dist(d.pos.x,d.pos.y,g.pos.x,g.pos.y)<=dotRad+goalRad){
      d.brain.goal = true;
    }
    return(dist(d.pos.x,d.pos.y,g.pos.x,g.pos.y));
  }
  boolean endCondition(){
    for(dot d:dots){
     if(d.brain.alive){
      return(false);
     }
    }
   return(true);
  }
  ArrayList<dot> naturalSelection(){
    float fitSum=0;
    ArrayList<dot> newDots = new ArrayList<dot>();
    for(int i=0;i<dots.size();i++){
      dots.get(i).calcFit();
      fitSum+=dots.get(i).fit;
    }
    for(int i=0;i<dots.size()-1;i++){
      newDots.add(getParent(fitSum).mutate());
    }
    newDots.add(getBestDot());
   printSuccesRate();
   return(newDots);
  }
  dot getBestDot(){
    dot temp = new dot();
    PVector arr[];
    float Temp=0;
    for(dot d:dots){
      if (d.fit>Temp){
        temp = d;
        Temp = d.fit;
      }
    }
    arr = temp.brain.directions;
    temp = new dot(dotStX,dotStY,width/2,height/10, dotRad, mutateRate, dotMaxStep, wallPenalty);
    temp.brain.directions = arr;
    temp.green = true;
    return(temp);
  }
  void printSuccesRate(){
    int temp=0;
    for(dot d:dots){
      if(d.brain.goal){
        temp+=1;
      }
    }
    println("Succes Rate: "+(float)temp/dots.size());
  }
  dot getParent(float f){
    float rand = random(f);
    float runningSum = 0;
    for(dot d:dots){
      runningSum+=d.fit;
      if(runningSum>=rand){
        return(d);
      }
    }
    return(null);
  }
}




/* Selection funct og idea

    for(dot d:dots){
      int dotNum = 0;
      dotNum = (int)((d.fit/fitSum)*(dots.size()-1));
      println(dotNum);
      for(int i=0;i<dotNum;i++){
        newDots.add(d.mutate());
      }
    }
    
    */
