function initIt()
{
}
function startDistraction()
{
   this.leaves_mc.gotoAndStop(2);
}
function addLeavesPath(__crd) /*: 5 2 */
{
   globalToLocal(__crd);
   this.attachMovie("leavesPath_mc", "path_" + this.cnt.toString() + "_mc", this.cnt, {_x: __crd.x, _y: __crd.y}).gotoAndStop(this.cnt);
   this.cnt++;
}
function stopDistraction()
{
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.grid_mc = this.zone_mc.grid_mc;
this.cnt = 1;
