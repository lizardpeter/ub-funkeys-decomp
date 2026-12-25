function init()
{
   root = MovieClip(CStaticStorage.getData("APP_ROOT"));
   item = this._parent;
   owner = item.owner;
   _mc.stop();
}
function clickOnIt(Void)
{
   if(owner.grid_mc)
   {
      return undefined;
   }
   if(_mc._currentframe == 1)
   {
      _mc.gotoAndStop(2);
   }
   else if(_mc._currentframe == 2)
   {
      _mc.gotoAndStop(1);
   }
}
function putIt(Void)
{
   _mc.gotoAndStop(2);
}
function dragIt(_phantom)
{
   this._visible = false;
}
function stopDragIt()
{
   this._visible = true;
}
function checkIfNodeBusy(obj, objX, objY)
{
   if(!owner.grid_mc)
   {
      return false;
   }
   var _loc1_ = {x:objX,y:objY};
   obj.localToGlobal(_loc1_);
   var _loc2_ = owner.grid_mc.getNodeAtCrd(_loc1_);
   return _loc2_.busy;
}
stop();
var rid = "70012a";
var root;
var owner;
var item;
init();
