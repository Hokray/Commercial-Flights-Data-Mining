class Widget //REVIEW CLASS WIDGET
{
  int x_pos;
  int y_pos;
  int width;
  int height;
  color bg_color;
  String label;

  //Constructor of class Widget
  Widget(int x_pos, int y_pos, int width, int height, color bg_color, String label)
  {
    this.x_pos = x_pos;
    this.y_pos = y_pos;
    this.width = width;
    this.height = height;
    this.bg_color = bg_color;
    this.label = label;
  }
  
  //Draw method for class Widget
  void draw() 
  {
    fill(bg_color);
    rect(x_pos, y_pos, width, height);
    text(label, x_pos, y_pos);
  }
  
  boolean onWidget(int mX, int mY) 
  {
    if (mX>x_pos && mX < x_pos+width && mY >y_pos && mY <y_pos+height) 
    {
      return true;
    }
    else return false;
  }
}
