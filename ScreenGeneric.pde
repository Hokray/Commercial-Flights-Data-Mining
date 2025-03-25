abstract class ScreenGeneric {
  int screenId;
  ArrayList<Widget> widgets;
  
  abstract void draw();
  abstract void mousePressed();
  
  ScreenGeneric(int screenId) {
    this.screenId = screenId;
    this.widgets = new ArrayList<Widget>();
  }
  
  Widget addWidget(int x, int y, int width, int height, color widgetColor, String label) 
  {
    Widget widget = new Widget(x, y, width, height, widgetColor, label); 
    widgets.add(widget);
    return widget;
  }
  
  void drawWidgets() {
    for (int i = 0; i < widgets.size(); i++)
    {
      Widget aWidget = (Widget) widgets.get(i);
      aWidget.draw();
    }
  }
  
  int getId() {
    return this.screenId;
  }
  
}
