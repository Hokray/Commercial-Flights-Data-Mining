class Graphs 
{
  HashMap<String, Integer> destinationFrequencies = new HashMap();
  Map<String, Integer> sortedDestinationFrequencies;
  
  
  //default Constructor of class Graphs
  Graphs()
  {
    this.sortedDestinationFrequencies = sortByValue(destinationFrequencies);
  }
  
  //Overload contructor (to filter graphs!)
  Graphs(HashMap<String,Integer> Variable, String filter) 
  {
 //   this.sortedDestinationFrequencies = filteredGraph(Variable, filter);
  }
  
  //this method load the Data for the Graph 
  void loadGraphData(ArrayList<readingData> dataList) 
  {
        for (readingData dataProcessor : dataList) 
        {
            String destination = dataProcessor.destinationAirport;
            Integer freq = destinationFrequencies.get(destination);
            if (freq == null) 
            {
              freq = 0;
            }
            freq++;
            destinationFrequencies.put(destination, freq);
        }
        sortedDestinationFrequencies = sortByValue(destinationFrequencies);
    }
  
  
  //this method is the one responsible of creating the Hashmap of key-values pairs (keys are the airport names and values are integers refering to the frequency!)
  HashMap<String, Integer> sortByValue(HashMap<String, Integer> hm) 
  {
        // Create a list from elements of HashMap
        List<Map.Entry<String, Integer> > list = new LinkedList<Map.Entry<String, Integer> >(hm.entrySet());

        // Sort the list
        Collections.sort(list, new Comparator<Map.Entry<String, Integer> >() 
        {
            public int compare(Map.Entry<String, Integer> o1, Map.Entry<String, Integer> o2) 
            {
                return (o2.getValue()).compareTo(o1.getValue());
            }
        });
        
        // put data from sorted list to hashmap 
        HashMap<String, Integer> temp = new LinkedHashMap<String, Integer>();
        for (Map.Entry<String, Integer> aa : list) 
        {
            temp.put(aa.getKey(), aa.getValue());
        }
        return temp;
  }
  
  //sortedDestinationFrequencies = sortByValue(destinationFrequencies); 
  
  
  
  //HashMap<String, Integer> filteredGraph(HashMap<String, Integer> hm, String filter) 
  {
    
    
    
    
    
  }
  
  
  void draw()
  {
    
    
    
    
    
    
  }
    
    
  
  
  
  
  
  
  
  
  
  
  
  
  
}
