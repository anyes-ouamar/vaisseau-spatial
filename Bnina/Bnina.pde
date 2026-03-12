Vaisseau vaisseau;
Obstacles obstacles;
Settings Set;
Settings[] etoiles = new Settings[1001];
boolean start=false;
void setup() {
  fullScreen();
  vaisseau = new Vaisseau();
  obstacles = new Obstacles(3);
  Set = new Settings();
  for (int i = 0; i < etoiles.length; i++) {
    etoiles[i] = new Settings();
  }
}

void draw() {
  /****************************debut de partie*********************/
  Set.sets(color(0), color(255, 0, 0));

  if (key==' ') {
    if (start) {
      background(0, 4, 70);
      for (int i = 0; i < etoiles.length; i++) {
        etoiles[i].dessiner(random(3), random(4, 7), int(random(3, 6)));
      }
      /************************************le score****************************/
      vaisseau.affichageDeScore();

      /************************************Vaisseau****************************/

      vaisseau.dessiner();
      vaisseau.bouger();

      /**********************dessiner les obstacles*****************************/
      obstacles.dessiner();
      obstacles.bouger();

      /***************************reglages des obstacles****************************/
      obstacles.anotherObs();


      /******************************FIN PARTIE*****************************/
      vaisseau.theEnd(obstacles.obsX, obstacles.obsH);
    }
  }
} 

/************************************************/
void keyPressed () {
  start=true;
}
