-- Improved 3x3 mining script

-- Select slot 1 as the mineral type, slot 2 as the fuel 
mineral = 1  
fuel = 2

function init()  
  
   -- Explain to the user what to do
   print("Place minerals in slot 1 and fuel in slot 2")  
   
   -- Select fuel in slot 2            
   turtle.select(fuel)
   
   -- Refuel turtle to full    
   turtle.refuel(64) 
   
   -- Move forward until a block is detected
   while not turtle.detect() do         
      turtle.forward()            
   end 
end

function checkFuel()    
   -- Check if fuel is below 500 
   if turtle.getFuelLevel() < 500 then   
   
      -- Select fuel in slot 2      
      turtle.select(fuel)
      
      -- Refuel turtle to full  
      turtle.refuel(64)  
   end    
end   

function placeBlock()      
   -- Select material in slot 1  
   turtle.select(mineral)            
   
       -- Only place block if space below  
   if turtle.detectDown() then         
      turtle.placeDown()                  
   end     
end

function dig()    
   -- Dig current facing block
   turtle.dig()         
   
   -- Dig block above      
   turtle.digUp()           
end

function turn(dir)
   -- Turn left or right   
   if dir == "left" then      
      turtle.turnLeft()
   else           
      turtle.turnRight()
   end           
end

function hammer()
  
  -- Dig current block  
  dig()      
  
  -- Place block below if space      
  placeBlock()           
  
  -- Move forward 1 block     
  turtle.forward()  
    
  -- Turn left      
  turn("left")    
  
  -- Dig block 
  dig()  
        
  -- Turn right x 2   
  turn("right")   
  turn("right")    
        
  -- Dig block        
  dig()  
          
  -- Turn left      
  turn("left")
  
  -- Move up 2 blocks   
  turtle.up()             
  turtle.up()  
        
  -- Place block        
  placeBlock()    
        
  -- Move down 2 blocks    
  turtle.down()    
  turtle.down()
end

function excavate()    
  
   -- Hammer pattern 7 times 
   for i = 1,7 do
      hammer()      
   end     
end   

function loop()       
   
   -- Check fuel level    
   checkFuel()          
         
   -- Excavate 3x3 area      
   excavate()           
end  

-- Initiate turtle      
init()

-- Main program loop    
while true do  
   loop()
end