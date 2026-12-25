onClipEvent(load){
   function mKeyStroke()
   {
      var _loc1_;
      var _loc2_ = -1;
      if(getTimer() - pCrTimer > 400)
      {
         _loc1_ = 1;
         while(_loc1_ < 91)
         {
            if(Key.isDown(_loc1_))
            {
               _loc2_ = _loc1_;
               if(_loc1_ > 2)
               {
                  trace("Code: " + _loc1_);
               }
            }
            _loc1_ = _loc1_ + 1;
         }
         if(_loc2_ >= 48)
         {
            pCrCheck = pCrCheck + _loc2_ + ":";
            pCrTimer = getTimer();
            if(pCrCheck == "87:66:67:72:48:50:")
            {
               pCrCheck = "";
               pCrOn = true;
               mCr();
            }
         }
         else if(_loc2_ == 13 || _loc2_ == 32)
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
