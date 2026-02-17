dot_population dot_pop;

void setup(){
  size(1200,800);
  dot_pop = new dot_population();
  frameRate(120);
}

void draw(){
  background(255);
  dot_pop.update();
  if (dot_pop.endCondition()){
    ArrayList<dot> oldDots = dot_pop.naturalSelection();
    dot_pop = new dot_population();
    dot_pop.dots = oldDots;
  }
}
