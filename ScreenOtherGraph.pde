class ScreenOtherGraph extends Screen
{
  Widget backBtn;
  Widget filterBtn;
  Graph graph = new Graph();
  int[] angles = { 30, 10, 45, 35, 60, 38, 75, 67 };
  
  ScreenOtherGraph() {
    super(ScreenId.OtherGraph);
    backBtn = addWidget(1150, 30, 100, 50, 255, "Go Back");
    filterBtn = addWidget(1150, 30+100, 100, 50, 255, "Filter");     
  }
  
  void draw()
  {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
    
    pieChart(300, angles);

  }
  
  void mousePressed()
  {
    if (backBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.GraphSelector;
    }
    if (filterBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Filter;
    }

  }
  void pieChart(float diameter, int[] data) {
    
    
    for (FlightEntry entry:filteredList) {
//      entry.airline
    }
    
    float lastAngle = 0;
    for (int i = 0; i < data.length; i++) {
      float gray = map(i, 0, data.length, 0, 255);
      fill(gray);
      arc(width/2, height/2, diameter, diameter, lastAngle, lastAngle+radians(data[i]));
      lastAngle += radians(data[i]);
    }
  }
}
