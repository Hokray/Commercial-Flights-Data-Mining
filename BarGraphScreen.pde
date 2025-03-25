class BarGraphScreen extends ScreenGeneric {
  BarGraphScreen() {
    super(1);
    addWidget(1150, 30, 100, 50, 255, "Go Back");
  }
  
  void draw() {
    background(0);
    drawWidgets();
    
    textFont(stdFont);
    int i = 0;
    int base = 500;
    
    int firstBarHeight = 0;
    
    for (String airport: graphBarChartMain.sortedDestinationFrequencies.keySet()) 
    {
      if (i == 20) break;
      String key = airport.toString();
      Integer value = graphBarChartMain.destinationFrequencies.get(airport);
      int rectLeft = 250 + i*40;
      //int rectRight = rectLeft+50;
      int rectTop = base - 100 - value/100;
      int rectHeight = value/100;
    
      if (i == 0)
        firstBarHeight = rectHeight;
      
      // every 100 pixle is 10000 flights 
      //text(value, 50, value/100);
      
      
      rect(rectLeft, rectTop, 30, rectHeight);
      text(key, rectLeft, base -60);
      //System.out.println(key + " " + value);
      ++i;
    }
    
    rect(200, 80, 3, 320);
    rect(100, 400, 1000, 3);
    
    rect(190, 100 - 2, 10, 4);
    rect(190, 150 - 2, 10, 4);
    rect(190, 200 - 2, 10, 4);
    rect(190, 250 - 2, 10, 4);
    rect(190, 300 - 2, 10, 4);
    rect(190, 350 - 2, 10, 4);
    rect(190, 400 - 2, 10, 4);
    
    text("30000", 150, 106);
    text("25000", 150, 150);
    text("20000", 150, 200);
    text("15000", 150, 250);
    text("10000", 150, 300);
    text("5000", 150, 350);
    text("0", 150, 400);
    
    textSize(40);
    text("frequency of destination airports", 400, 50);
  }
  
  void mousePressed() {
    
  }
}
