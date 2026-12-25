onClipEvent(load){
   function __f_click(eventObj)
   {
      _parent._y = -1000;
      _parent._parent.textArea1._y = -1000;
   }
   this.addEventListener("click",__f_click);
}
