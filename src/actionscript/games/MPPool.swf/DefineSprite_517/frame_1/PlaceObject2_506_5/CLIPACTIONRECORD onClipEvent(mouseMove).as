onClipEvent(mouseMove){
   if(this._parent.blnActive)
   {
      if(!this.hitTest(_root._xmouse,_root._ymouse) && !this._parent._parent.hitTest(_root._xmouse,_root._ymouse))
      {
         this._parent.onCloseMenu();
      }
   }
}
