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
    widgets = new ArrayList(); //arraylist of widgets (buttons)
    //add buttons which changes the screen (**HERE YOU CAN ADD MORE WIDGETS**!)
    if (screen_id == 1) //MENU SCREEN 
    {
      addWidget(250, 250, 150, 100, 255, "Graphs");
      addWidget(750, 250, 150, 100, 255, "Search");
    }
    if (screen_id == 2 || screen_id == 3) //Search and Graphs screen 
    {
      addWidget(1150, 30, 100, 50, 255, "Go Back");
      if (screen_id == 3) //graphs screen
      {
        addWidget(200, 600, 300, 100, 255, "First Half Of the Month");
        //addWidget(400, 600, 60, 50, 255, "Afternoon");
        //addWidget(600, 600, 60, 50, 255, "Evening");
        addWidget(800, 600, 300, 100, 255, "Final Half Of the Month");
      }
        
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
     
     
     
    //This block of code show the Search Engine (moved to FilterSystem!) 
    if (currentScreen == 2) 
    { 
      generalSearch.draw(); 
    }

    if (currentScreen == 3) // Kevin graph Bar Graph for 20 most popular destination airports (this one is the general one, I will create 4 more bar charts filtered depending on the time of day!)
    { 
//        background(0);
        textFont(stdFont);
        
//      background(0);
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
      textSize(initialSizeText);
    }
    
    //instead of changing screen, make an if with the graph screen and something else!
    if (currentScreen == 3 && showFilteredGraph) 
    {
      //  background(0); //This will make the "Filtered Graph" on top of the normal one, this is if we dont want to create more screen objects
          if (currentScreen == screen_id) 
     {
      background(screen_bc); //This will make the "Filtered Graph" on top of the normal one, this is if we dont want to create more screen objects
      
        Widget aWidget = (Widget) widgets.get(1);
        aWidget.draw();
     
      text(screen_id, 20, 30);
     }
        textFont(stdFont);
        
//      background(0);
      textFont(stdFont);
      
      int i = 0;
      int base = 500;
      
     int firstBarHeight = 0;
      
      for (String airport: graphBarChartFiltered1.sortedDestinationFrequencies.keySet()) 
      {
        if (i == 20) break;
        String key = airport.toString();
        Integer value = graphBarChartFiltered1.destinationFrequencies.get(airport);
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
      text("frequency of destination airports (FILTERED FIRST HALF OF MONTH!)", 300, 50);
      textSize(initialSizeText);
    }
    
    
    
    
    
     if (currentScreen == 3 && showFilteredGraph2) 
    {
      //  background(0); //This will make the "Filtered Graph" on top of the normal one, this is if we dont want to create more screen objects
          if (currentScreen == screen_id) 
     {
      background(screen_bc); //This will make the "Filtered Graph" on top of the normal one, this is if we dont want to create more screen objects
      
        Widget aWidget = (Widget) widgets.get(2);
        aWidget.draw();
     
      text(screen_id, 20, 30);
     }
        textFont(stdFont);
        
//      background(0);
      textFont(stdFont);
      
      int i = 0;
      int base = 500;
      
     int firstBarHeight = 0;
      
      for (String airport: graphBarChartFiltered2.sortedDestinationFrequencies.keySet()) 
      {
        if (i == 20) break;
        String key = airport.toString();
        Integer value = graphBarChartFiltered2.destinationFrequencies.get(airport);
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
      text("frequency of destination airports (FILTERED  FINAL HALF OF MONTH!)", 300, 50);
      textSize(initialSizeText);
    }
    
    
  }
    
      
  
  
  
  
  //this method add more widgets to the ArrayList widgets!
  void addWidget(int x, int y, int width, int height, color widgetColor, String label) 
  {
    widgets.add(new Widget(x, y, width, height, widgetColor, label));
  }
  
  
  
}
