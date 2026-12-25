stop();
myListener = new Object();
myListener.onKeyUp = function()
{
   if(Key.getCode() == 145)
   {
      play();
   }
};
Key.addListener(myListener);
