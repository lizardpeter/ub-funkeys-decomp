onClipEvent(load){
   function __f_change(eventObj)
   {
      this._parent.code_mc.onUserSelect();
   }
   this.addEventListener("change",__f_change);
}
