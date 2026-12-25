onClipEvent(load){
   function __f_click(eventObj)
   {
      this._visible = false;
      _parent.unloadGame();
   }
   this.addEventListener("click",__f_click);
}
