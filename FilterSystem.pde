class FilterSystem //Relocate Search engine here!
{
  //Constructor of class FilterSystem
  FilterSystem()
  {
   
  }
  
  void mousePressed() {
    // Check if the mouse is inside the rectangle
    if (mouseX > boxX && mouseX < boxX + boxWidth && mouseY > boxY && mouseY < boxY + boxHeight) 
    {
      inputActive = true; // Activate input when clicked inside the box
    } else
    {
      inputActive = false; // Deactivate input if click is outside the box
    }
  }
  
  //Draw method of class FilterSystem
  void draw()
  {
      //This bl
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
      text("Number entered: " + storedNumber, 50, boxY + 27 + 35);
      
      text("Click to enter a departure airport code", 50, 50+70);
      stroke(0);
      fill(255);
      rect(boxX, boxY+50+70, boxWidth, boxHeight, 10);
    
    
      if (storedNumber >= 1 && storedNumber <= pages) 
      {
        for (int i = (storedNumber - 1) * 20; i < (storedNumber - 1) * 20+ 20; i++) {
          readingData data = dataList.get(i);
          text(i+1 +")  "+ data.airline + " " + data.flNumber + ". Departing " + data.departureState + " and arriving at " + data.arrivalState, 400, textPrY);
          textPrY += 35;
        }
      } 
   
  }
    
    
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}
