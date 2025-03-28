class ScreenMenu extends Screen {
  Widget graphBtn;
  Widget searchBtn;
  
  ScreenMenu() {
    super(ScreenId.Menu);
    graphBtn = addWidget(width/5, height/2, 300, 180, 255, "Graphs", 48);
    searchBtn = addWidget(width/7*4, height/2, 300, 180, 255, "Search", 48);
  }
  
  void draw() {
    background(defaultColor);
    drawWidgets();
    text(screenId.value(), 20, 30);
    
  }
  
  void mousePressed() {
    if (graphBtn.onWidget(mouseX, mouseY)) 
    {
      currentScreen = ScreenId.GraphSelector;
    }
    if (searchBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = ScreenId.Filter;
    }
  }
}
