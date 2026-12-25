onClipEvent(load){
   function __f_click(eventObj)
   {
      this._parent.fullscreen_off_cbx.selected = !this.selected;
      this._parent._parent.playClickSFX();
   }
   this.addEventListener("click",__f_click);
}
