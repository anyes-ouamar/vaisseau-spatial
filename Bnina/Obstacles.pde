class Obstacles {

  float obsX, obsSpace, obsL, obsY1, obsY2, obsH, obsV; 
  final int tailleDeTableau = 3;
  float[] rgb = new float[tailleDeTableau];
  int score;


  Obstacles(float obsV) {
    for (int n = 0; n < rgb.length; n++) {
      rgb[n] = random(0, 255);
    }
    obsX = width;
    obsH = random(0, 7*height/8);
    obsL = 100;
    obsSpace = 85;
    obsY1 = 0;
    obsY2 = obsH + obsSpace ;
    score = 0;
    this.obsV = obsV;
  }

  void dessiner() {
    fill(rgb[0], rgb[1], rgb[2], 150);
    rect(obsX, obsY1, obsL, obsH);
    rect(obsX, obsY2, obsL, height);
  }

  void bouger() {
    obsX -= obsV;
  }

  void anotherObs() {
    if (obsX < mouseX-3*obsL/2 ) {
      for (int n = 0; n < rgb.length; n++) {
        rgb[n] = random(150, 200);
      }
      obsX = width;
      obsH = random(0, 7*height/8);
      obsL = 100;
      obsSpace = 85;
      obsY1 = 0;
      obsY2 = obsH + obsSpace ;
      score++;
      obsX += obsV;
      obsV += 1.2;
    }
  }
}
