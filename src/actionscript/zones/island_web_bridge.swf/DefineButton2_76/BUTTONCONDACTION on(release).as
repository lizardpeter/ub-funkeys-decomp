on(release){
   if(this.bitty_mc.node.y <= 115)
   {
      this.start_mc = this.webB_mc;
      this.position_str = "left_down";
      this._parent.path_node = {x:174,y:111};
      this.web_mc._visible = false;
   }
   else
   {
      this.start_mc = this.web_mc;
      this.position_str = "right_up";
      this._parent.path_node = {x:174,y:130};
      this.webB_mc._visible = false;
   }
   this._parent.owner = this;
   this._parent.fun = "startWebly";
   this._parent.atr = true;
   this._parent._parent.clickBridge(this._parent);
}
