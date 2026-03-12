class Vaisseau {

  float vaisseauX, vaisseauY ;

  Vaisseau() {
  }

  void dessiner() {
    fill(#B89CED, 75);
    arc(vaisseauX, vaisseauY, 40, 45, -PI, 0);
    fill(89, 45, 113);
    rect(vaisseauX-35, vaisseauY, 70, 16);
    arc(vaisseauX+35, vaisseauY+8, 20, 16, -PI/2, PI/2);
    arc(vaisseauX-35, vaisseauY+8, 20, 16, PI/2, 3*PI/2);
    line(vaisseauX+35, vaisseauY, vaisseauX+35, vaisseauY+16);
    fill(130, 100, 220);
    rect(vaisseauX-4, vaisseauY+4, 8, 8);
    stroke(152, 154, 164);
    line(vaisseauX, vaisseauY+16, vaisseauX, vaisseauY+32);
    line(vaisseauX-15, vaisseauY+16, vaisseauX-30, vaisseauY+32);
    line(vaisseauX+15, vaisseauY+16, vaisseauX+30, vaisseauY+32);
  }

  void bouger() {
    vaisseauX = mouseX;
    vaisseauY = mouseY;
  }

  void theEnd(float x, float h) {
    if (vaisseauX+30 > x && vaisseauY-20 <= h || vaisseauX+30 > x && vaisseauY+25 >= h+obstacles.obsSpace) {
      noLoop();
      background(157);
      fill(0);
      textSize(width/25);
      text("Votre score est : "+obstacles.score, width/6, height/2 );
      textSize(width/65);
      text("Appuyez sur ECHAP pour quitter...", width/3, 3*height/5);
    }
  }

  void affichageDeScore() {
    fill(255);
    textSize(width/50);
    text("score : " + obstacles.score, width/12, height/12);
  }
} 
