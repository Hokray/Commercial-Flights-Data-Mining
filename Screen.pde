class Screen //REVIEW CLASS SCREEN
{
  ArrayList<Widget> widgets;
  Widget changeButton;
  int screen_id;
  color screen_bc;
  float initialSizeText = 16;
  
  //Constructor of class Screen
  Screen(int screen_id, color screen_bc) 
  {
    this.screen_id = screen_id;
    this.screen_bc = screen_bc;
    widgets = new ArrayList();
    // add buttons which changes the screen
    if (screen_id == 1) {
      addWidget(250, 250, 150, 100, 255, "Graphs");
      addWidget(750, 250, 150, 100, 255, "Search");
    }
    if (screen_id == 2 || screen_id == 3) {
      addWidget(1000, 100, 100, 50, 255, "Go Back");
    }
  }
  
  //Draw method for class Screen
  void draw() 
  {
     if (currentScreen == screen_id) 
     {
      background(screen_bc);
      for (int i = 0; i<widgets.size(); i++)
      {
        Widget aWidget = (Widget) widgets.get(i);
        aWidget.draw();
      }
      text(screen_id, 20, 30);
     }
     
     
     
    //This block of code show the Search Engine (move to FilterSystem!) 
    if (currentScreen == 2) 
    { 
      textFont(stdFont);
      int textPrY = 20; // Starting point of printing the flights - Y coordinate
    
      //counting the number of "pages" so all the fliets will fit in
      int pages = int(cntNumFl/20);
    
      text("Click to enter a page number ", 50, 50);
      text("between 1 - " + pages, 80, 70);
      stroke(0);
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





    if (currentScreen == 3) // Kevin graph Bar Graph for 20 most popular airports (this one is the general one, I will create 4 more bar charts filtered depending on the time of day!)
    { 
//        background(0);
        textFont(stdFont);
        
//      background(0);
      textFont(stdFont);
      
      int i = 0;
      int base = 500;
      
      int firstBarHeight = 0;
      
      for (String airport: graph.sortedDestinationFrequencies.keySet()) 
      {
        if (i == 20) break;
        String key = airport.toString();
        Integer value = graph.destinationFrequencies.get(airport);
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
      text("frequency of destination airports", 500, 50);
      textSize(initialSizeText);
    }
  }
  
  void addWidget(int x, int y, int width, int height, color widgetColor, String label) 
  {
    widgets.add(new Widget(x, y, width, height, widgetColor, label));
  }
}
