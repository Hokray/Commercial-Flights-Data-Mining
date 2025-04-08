class ScreenBarGraph extends Screen //THIS CLASS CONTAIN THE SCREEN WHERE THE GRAPH APPEARS!
{
  Widget backBtn;
  Widget firstBtn;
  Widget middleBtn;
  Widget secondBtn;
  Widget filterBtn;
  
  boolean showFilteredGraph = false; //for FilteredBarChart
  boolean showFilteredGraph2 = false; //for FilteredBarChart
  Graph graph = new Graph();
  
  //Constructor of class ScreenBarGraph
  ScreenBarGraph() 
  {
    super(ScreenId.BarGraph);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    filterBtn = addWidget(1150, 30+100, 100, 50, 255, "Filter");
    firstBtn = addWidget(200, 600, 300, 100, 255, "First Half Of the Month");
    middleBtn = addWidget(200, 600, 300, 100, 255, "First Half Of the Month");
    secondBtn = addWidget(800, 600, 300, 100, 255, "Final Half Of the Month");
  }
  
  //this method initiliaze specific parts of this screen (for the graphs!)
  void init() 
  {
    if (showFilteredGraph)
      graph.loadGraphDataFiltered(filteredList, true);
    else if (showFilteredGraph2)
      graph.loadGraphDataFiltered(filteredList, false);
    else
      graph.loadGraphDataMainBarChart(filteredList);

  }
  
  @Override
  void draw() 
  {
    background(defaultColor);
    drawWidgets();
//    text(screenId.value(), 20, 30);

    textFont(stdFont);
    textSize(stdFontSize);
    
    String title = "frequency of destination airports";
    int titleX = width/2;
    
    if (showFilteredGraph) {
      title = "frequency of destination airports (FILTERED FIRST HALF OF MONTH!)";
      titleX = width/2;
    }
    
    else if (showFilteredGraph2) {
      title = "frequency of destination airports (FILTERED FINAL HALF OF MONTH!)";
      titleX = width/2;
    }
    
    else {
    }
    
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
     //<>//
    textFont(headFont);
    textSize(headFontSize); //<>// //<>//
    text(title, titleX, 50);
  } //<>//
  
  @Override
  void mousePressed()
  {
    if (backBtn.onWidget(mouseX, mouseY)) //<>//
    {
      currentScreen = ScreenId.GraphSelector; //<>// //<>//
    }
    if (filterBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Filter;
    }
    if (firstBtn.onWidget(mouseX, mouseY))  //<>//
    {
      showFilteredGraph = !showFilteredGraph;
      showFilteredGraph2 = false;
      backBtn.toggle();
      secondBtn.toggle();
      init();
    }
    if (secondBtn.onWidget(mouseX, mouseY))
    {
      showFilteredGraph = false;
      showFilteredGraph2 = !showFilteredGraph2;
      backBtn.toggle();
      firstBtn.toggle();
      init();
    }
  }
}
