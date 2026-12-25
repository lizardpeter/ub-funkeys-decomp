onClipEvent(enterFrame){
   this.tfLoading.text = "loading " + Math.round(100 * _parent.getBytesLoaded() / _parent.getBytesTotal()) + "%";
   if(_parent.getBytesLoaded() == _parent.getBytesTotal())
   {
      if(_parent._parent == null || _parent._parent == undefined)
      {
         _parent.stop();
      }
      else
      {
         _parent.gotoAndStop(5);
      }
   }
}
