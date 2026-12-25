on(release){
   if(this.bitty_mc.node.y < 160)
   {
      this.start_mc = this.pailB_mc;
      this.position_str = "left_down";
      this._parent.path_node = {x:142,y:155};
      this.end_node = {x:144,y:160};
   }
   else
   {
      this.start_mc = this.pail_mc;
      this.position_str = "right_up";
      this._parent.path_node = {x:144,y:170};
      this.end_node = {x:144,y:162};
   }
   this._parent.owner = this;
   this._parent.fun = "playAnimation";
   this._parent._parent.clickBridge(this._parent);
}
