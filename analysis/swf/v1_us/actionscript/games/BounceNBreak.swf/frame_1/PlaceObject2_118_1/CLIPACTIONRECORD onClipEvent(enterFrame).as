onClipEvent(enterFrame){
   this.tfLoading.text = "loading " + Math.round(100 * _parent.getBytesLoaded() / _parent.getBytesTotal()) + "%";
   trace(Math.round(100 * _parent.getBytesLoaded() / _parent.getBytesTotal()));
   if(_parent.getBytesLoaded() == _parent.getBytesTotal())
   {
      _parent.gotoAndStop(5);
   }
}
