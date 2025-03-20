class Screen 
{
  ArrayList<Widget> widgets;
  Widget changeButton;
  int screen_id;
  color screen_bc;
  
  Screen(int screen_id, color screen_bc) 
  {
    this.screen_id = screen_id;
    this.screen_bc = screen_bc;
    widgets = new ArrayList();
    // add a button which changes the screen
    addWidget(50, 250, 50, 50, 255, "Main");
    addWidget(50, 350, 50, 50, 255, "Search");
    addWidget(50, 450, 50, 50, 255, "Graph");
  }
  
  void draw() {
    if (currentScreen == 2) { // masha's code relocated
      background(0);
      textFont(stdFont);
      int textPrY = 20; // Starting point of printing the flights - Y coordinate
    
      //counting the number of "pages" so all the fliets will fit in
      int pages = int(cntNumFl/20);
    
      text("Click to enter a page number ", 50, 50);
      text("between 1 - " + pages, 80, 70);
      noStroke();
      fill(255);
      rect(boxX, boxY, boxWidth, boxHeight, 10);
    
      // Displaing input text
      fill(0);
      text(userInput, boxX + 15, boxY + 27);
    
      fill(255);
      text("Number entered: " + storedNumber, 50, 150);
    
      if (storedNumber >= 1 && storedNumber <= pages) {
        for (int i = (storedNumber - 1) * 20; i < (storedNumber - 1) * 20+ 20; i++) {
          readingData data = dataList.get(i);
          text(i+1 +")  "+ data.airline + " " + data.flNumber + ". Departing " + data.departureState + " and arriving at " + data.arrivalState, 400, textPrY);
          textPrY += 35;
        }
      } 
    }
    else if (currentScreen == 3) { // Kevin graph
        background(0);
        textFont(stdFont);
        
        int i = 0;
        int base = 500;
        
        for (String airport: sortedDestinationFrequencies.keySet()) {
          if (i == 40) break;
          String key = airport.toString();
          Integer value = destinationFrequencies.get(airport);
          int rectLeft = 50 + i*20;
          int rectRight = rectLeft+15;
          int rectTop = base - 100 - value/100;
          int rectHeight = value/100;
          
          rect(rectLeft, rectTop, 15, rectHeight);
          //System.out.println(key + " " + value);
          ++i;
        }
      
        dataList.get(0).printData();
        
    }
    else if (currentScreen == screen_id) {
      background(screen_bc);
      for (int i = 0; i<widgets.size(); i++) {
        Widget aWidget = (Widget) widgets.get(i);
        aWidget.draw();
      }
      text(screen_id, 100, 100);
    }
  }
  
  void addWidget(int x, int y, int width, int height, color widgetColor, String label) {
    widgets.add(new Widget(x, y, width, height, widgetColor, label));
  }
}
