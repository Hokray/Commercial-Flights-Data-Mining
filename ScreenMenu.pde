class ScreenMenu extends Screen {
  Widget graphBtn;
  Widget searchBtn;
  
  ScreenMenu() {
    super(ScreenId.MENU);
    graphBtn = addWidget(250, 250, 150, 100, 255, "Graphs");
    searchBtn = addWidget(750, 250, 150, 100, 255, "Search");
  }
  
  void draw() {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
  }
  
  void mousePressed() {
    if (graphBtn.onWidget(mouseX, mouseY)) 
    {
      currentScreen = ScreenId.GRAPH_SELECTOR;
    }
    if (searchBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.FILTER;
    }
  }
}
