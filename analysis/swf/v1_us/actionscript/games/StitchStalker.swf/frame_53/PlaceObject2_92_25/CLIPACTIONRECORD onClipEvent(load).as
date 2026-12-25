onClipEvent(load){
   function mKeyStroke()
   {
      var i;
      var key_down = -1;
      if(400 < getTimer() - pCrTimer)
      {
         i = 1;
         while(i < 91)
         {
            if(Key.isDown(i))
            {
               key_down = i;
            }
            i++;
         }
         if(key_down >= 48)
         {
            pCrCheck = pCrCheck + key_down + ":";
            pCrTimer = getTimer();
            if(pCrCheck == "87:66:67:72:48:50:")
            {
               pCrCheck = "";
               pCrOn = true;
               mCr();
            }
         }
         else if(key_down == 13 || key_down == 32)
         {
            pCrCheck = "";
            pCrTimer = getTimer();
         }
      }
   }
   function mCr()
   {
      this.gotoAndPlay("show");
      _root.debug_clip._visible = true;
      _root.debug_clip._x = 50;
   }
}
