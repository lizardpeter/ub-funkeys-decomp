on(release){
   if(this.bitty_mc.node.y <= 127)
   {
      this.start_mc = this.snowmanB_mc;
      this.position_str = "left_down";
      this._parent.path_node = {x:158,y:125};
      this.endPos_node = {x:158,y:137};
      this.snowman_mc._visible = false;
   }
   else if(this.bitty_mc.node.y >= 135)
   {
      this.start_mc = this.snowman_mc;
      this.position_str = "right_up";
      this._parent.path_node = {x:158,y:137};
      this.endPos_node = {x:158,y:124};
      this.snowmanB_mc._visible = false;
   }
   this._parent.owner = this;
   this._parent.fun = "startSnowman";
   this._parent.atr = true;
   this._parent._parent.clickBridge(this._parent);
}
