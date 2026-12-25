function clickOnIt(resievedXML)
{
   CLogger.trace("ANIITEMS :: resievedXML " + resievedXML);
   var _loc3_;
   if(!resievedXML)
   {
      sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id,"1");
      playIt();
   }
   else
   {
      _loc3_ = resievedXML.attributes.st;
      if(_loc3_ == "0")
      {
         stopIt();
      }
      else
      {
         playIt();
      }
   }
}
function playIt(Void)
{
   _mc.play();
}
function stopIt(Void)
{
   _mc.gotoAndStop(1);
}
function dragIt(_phantom)
{
   CLogger.trace("ANIITEMS :: DRAG ");
   this._visible = false;
}
function stopDragIt()
{
   CLogger.trace("ANIITEMS :: STOP DRAG ");
   this._visible = true;
}
function putIt(Void)
{
}
function removeIt(Void)
{
}
function dispatchFunkeyNode(funkey)
{
}
function sendItemClicked(__ord, __sid, __state)
{
   CLogger.trace("ANIITEMS :: onItemClick: " + __ord + " | " + __sid);
   if(__ord == null)
   {
      return undefined;
   }
   var _loc3_ = new XML();
   var _loc2_ = _loc3_.createElement("ia");
   _loc2_.attributes.o = __ord;
   _loc2_.attributes.s = __sid;
   _loc2_.attributes.id = "0";
   _loc2_.attributes.a = "clickOnIt";
   _loc2_.attributes.st = __state;
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
stop();
_mc.stop();
this.attachMovie("soundfx_mc","mc_sfx_1",this.getNextHighestDepth()).init("item_fireworks_1");
this.attachMovie("soundfx_mc","mc_sfx_2",this.getNextHighestDepth()).init("item_fireworks_2");
this.attachMovie("soundfx_mc","mc_sfx_3",this.getNextHighestDepth()).init("item_fireworks_land_1");
this.attachMovie("soundfx_mc","mc_sfx_4",this.getNextHighestDepth()).init("item_fireworks_land_2");
var item = this._parent;
var owner = item.owner;
