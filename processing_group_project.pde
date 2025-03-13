//MAIN METHOD

//goals for this week need to get a github up and learn how to use it 
//aswell as getting the program to read the data from a csv and sort that data into classes

Table table;
ArrayList<readingData> dataList = new ArrayList<>();
PFont stdFont;



void setup() 
{
  size(1280, 720); // Optional if you want a window
  stdFont = loadFont("AgencyFB-Bold-18.vlw");

  // Load the CSV file 
  table = loadTable("flights_full.csv", "header");

  println(table.getRowCount() + " total number of rows in table");

  for (TableRow row : table.rows()) //not really sure what this means just copied it from the processig webpage
  {
    readingData dataProcessor = new readingData(row);
    //dataProcessor.printData();
    dataList.add(dataProcessor);

  }
  
  dataList.get(0).printData();
  
}

void draw() {
    background(0);
    textFont(stdFont);
    readingData data0 = dataList.get(0);
    readingData data1 = dataList.get(1);
    readingData data2 = dataList.get(2);
    text("" + data0.airline + " " + data0.flNumber + ". Departing " + data0.departureState + " and arriving at " + data0.arrivalState, 100, 100);
    text("" + data1.airline + " " + data1.flNumber + ". Departing " + data1.departureState + " and arriving at " + data1.arrivalState, 100, 150);
    text("" + data2.airline + " " + data2.flNumber + ". Departing " + data2.departureState + " and arriving at " + data2.arrivalState, 100, 200);
}
