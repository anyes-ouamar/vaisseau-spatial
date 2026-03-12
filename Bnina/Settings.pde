class Settings {
  float x, y;
  color couleur;

  Settings() {
    x = random(width);
    y = random(height);
    couleur = color(113, 172, 193);
  }

  void sets(color background, color couleur) {
    background(background);
    fill(couleur);
    textSize(width/30);
    text("Appuyez sur ESPACE pour jouer...", width/5, height/2);
  }
  void dessiner(float radius1, float radius2, int npoints) {
    float angle = TWO_PI / npoints;
    float halfAngle = angle/2.0;
    beginShape();
    for (float a = 0; a < TWO_PI; a += angle) {
      fill(couleur);
      float sx = x + cos(a) * radius2;
      float sy = y + sin(a) * radius2;
      vertex(sx, sy);
      sx = x + cos(a+halfAngle) * radius1;
      sy = y + sin(a+halfAngle) * radius1;
      vertex(sx, sy);
    }
    endShape(CLOSE);
  }
}
