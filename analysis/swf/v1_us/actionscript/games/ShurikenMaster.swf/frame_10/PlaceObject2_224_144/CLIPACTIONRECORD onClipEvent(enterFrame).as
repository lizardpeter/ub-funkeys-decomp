onClipEvent(enterFrame){
   if(blnRotation)
   {
      if(this._rotation == 0)
      {
         numRotation++;
      }
      if(numRotation == 4)
      {
         blnRotation = false;
         _global.myDarts.throwDart();
      }
      this._rotation += 4;
   }
}
