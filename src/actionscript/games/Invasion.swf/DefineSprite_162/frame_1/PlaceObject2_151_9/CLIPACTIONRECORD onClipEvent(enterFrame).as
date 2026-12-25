onClipEvent(enterFrame){
   if(_root.lpammo > 0)
   {
      this.gotoAndStop(1);
   }
   else
   {
      this.gotoAndStop(2);
   }
}
