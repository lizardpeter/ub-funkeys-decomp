onClipEvent(enterFrame){
   if(_root.rpammo > 0)
   {
      this.gotoAndStop(1);
   }
   else
   {
      this.gotoAndStop(2);
   }
}
