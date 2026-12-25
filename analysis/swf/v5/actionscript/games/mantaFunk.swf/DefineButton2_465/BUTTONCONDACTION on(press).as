on(press){
   if(!testPause)
   {
      _root.pauser = true;
      testPause = true;
      trace("test pause on!");
   }
   else
   {
      _root.pauser = false;
      testPause = false;
      trace("test pause off!");
      _root.unpause();
   }
}
