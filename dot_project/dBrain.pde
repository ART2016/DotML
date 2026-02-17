class dBrain{
 PVector[] directions;
 int step = 0;
 boolean alive,goal;
 dBrain(int s){
  directions = new PVector[s];
  randomize();
  alive = true;
  goal = false;
 }
 void randomize(){
   for(int i=0;i<directions.length;i++){
     float randAng = random(2*PI);
     directions[i] = PVector.fromAngle(randAng);
   }
 }
 PVector getMove(){
  if(step<directions.length&&alive&&!goal){
   step++;
   return directions[step-1];
  }
  alive = false;
  return null;
 }
}
