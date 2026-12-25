if(this._x < 1000)
{
   onEnterFrame = function()
   {
      if(_root.whatLevel == 2)
      {
         this.gotoAndStop(2);
      }
      else if(_root.whatLevel == 3)
      {
         this.gotoAndStop(3);
      }
   };
}
stop();
