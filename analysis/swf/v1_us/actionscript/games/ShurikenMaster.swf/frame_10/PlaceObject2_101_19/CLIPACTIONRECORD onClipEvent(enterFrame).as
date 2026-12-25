onClipEvent(enterFrame){
   if(_parent.blnCheck && this.hitTest(_parent.mcDart._x,_parent.mcDart._y,true))
   {
      _parent.addPoints(50,"bulldouble");
   }
}
