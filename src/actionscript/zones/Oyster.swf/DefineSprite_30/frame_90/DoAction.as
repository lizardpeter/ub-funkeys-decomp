this.pearlShow_mc._visible = true;
var crd = {x: 180, y: 290};
this._parent.localToGlobal(crd);
var n = this._parent._parent._parent.grid_mc.getNodeAtCrd(crd);
if(n != null)
{
   n.busy = true;
   this._parent.pearl_node = n;
}
