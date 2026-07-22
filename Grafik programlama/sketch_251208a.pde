// ===============================================================
// Zoomlu & Yavaş Rotational Symmetry – Processing Version
// p5.js versiyonunun tamamen aynısı
// ===============================================================

int numCurves = 150;   
int numCopies = 12;    
float radius = 280;

// Renk paleti
color[] palette;

// Zoom
float zoom = 1.0;
float targetZoom = 1.0;

void setup() {
  size(800, 800, P2D);
  smooth(8);
  colorMode(HSB, 360, 100, 100);
  background(10);
  frameRate(2);

  // Renk paletleri (p5.js sürümüne uygun)
  color[][] palettes = {
    { color(0,80,100), color(30,80,100), color(60,80,100), color(120,80,100), color(180,80,100) },
    { color(300,80,100), color(260,80,100), color(220,80,100), color(180,80,100) },
    { color(20,90,100), color(40,90,100), color(60,90,100), color(80,90,100) }
  };

  palette = palettes[(int)random(palettes.length)];
}

void draw() {
  background(10,10);

  // KAMERA MERKEZİ
  translate(width/2, height/2);
  scale(zoom);

  // Zoom animasyonu (p5.js ile birebir aynı tarz)
  zoom = lerp(zoom, targetZoom, 0.05);

  // Renkli rotational symmetry
  for (int i = 0; i < numCurves; i++) {
    float angle = random(TWO_PI);
    float len = radius * (0.3 + random(0.7));

    float x1 = cos(angle) * len;
    float y1 = sin(angle) * len;

    float ctrlOffset = random(40, 200);
    float x2 = cos(angle + random(-0.5, 0.5)) * ctrlOffset;
    float y2 = sin(angle + random(-0.5, 0.5)) * ctrlOffset;

    float x3 = cos(angle + random(-1, 1)) * len;
    float y3 = sin(angle + random(-1, 1)) * len;

    // Renk (p5.js ile aynı stil)
    color base = palette[(int)random(palette.length)];
    stroke(base, 40);
    strokeWeight(1.5);
    noFill();

    // Çoklu döndürme (rotational symmetry)
    for (int c = 0; c < numCopies; c++) {
      pushMatrix();
      rotate(TWO_PI * c / numCopies);
      bezier(x1, y1, x2, y2, x2, y2, x3, y3);
      popMatrix();
    }

    // Zoom hedefi animasyonu
    if (i == numCurves/2) {
      targetZoom = 1.8;    // içeri yakınlaştır
    }
  }

  // Yavaş geri zoom
  if (zoom > 1.7) targetZoom = 1.0;
}
