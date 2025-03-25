class MenuScreen extends ScreenGeneric {
  Widget graphBtn;
  Widget searchBtn;
  
  MenuScreen() {
    super(0);
    graphBtn = addWidget(250, 250, 150, 100, 255, "Graphs");
    searchBtn = addWidget(750, 250, 150, 100, 255, "Search");
  }
  
  void draw() {
    background(0);
    drawWidgets();
    text(screenId, 20, 30);
  }
  
  void mousePressed() {
    if (graphBtn.onWidget(mouseX, mouseY)) 
    {
      currentScreen = 1;
    }
    if (searchBtn.onWidget(mouseX, mouseY))
    {
      currentScreen = 2;
    }
  }
}
