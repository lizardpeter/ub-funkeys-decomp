on(release){
   this._parent._parent.mode = "pearl";
   if(this._parent._parent.pearl_node != null)
   {
      var _array = this._parent._parent._parent._parent.grid_mc.getFreeNeighborsForNode(this._parent._parent.pearl_node);
      var cnt = _array.length;
      if(cnt > 0)
      {
         this._parent._parent._parent._parent.bitty_mc.walkToNode(this._parent._parent.pearl_node);
         var i = 0;
         while(i < cnt)
         {
            this._parent._parent._parent._parent.bitty_mc.addEvent({node:_array[i],owner:this._parent._parent._parent._parent,method:"activeObject",arg:[this._parent._parent._parent]});
            i++;
         }
      }
   }
}
