function clickOnIt(resievedXML)
{
   CLogger.trace("ANIITEMS :: resievedXML " + resievedXML);
   var _loc3_;
   if(!resievedXML)
   {
      if(_mc._currentframe == 1)
      {
         sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id,"1");
         playIt();
      }
      else
      {
         sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id,"0");
         stopIt();
      }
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
   if(_mc._currentframe == 1)
   {
      _mc.gotoAndPlay(2);
   }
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
function playSounds(i)
{
   trace(i);
   this["mc_" + i.toString() + "_sfx"].playSound(1);
}
function playIt(Void)
{
}
function stopIt(Void)
{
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
var item = this._parent;
var owner = item.owner;
this._lockroot = true;
stop();
_bAnimation = false;
this.attachMovie("soundfx_mc","mc_0_sfx",this.getNextHighestDepth()).init("SWALLOWS_snd",false);
this.attachMovie("soundfx_mc","mc_1_sfx",this.getNextHighestDepth()).init("TADA1_snd",false);
this.attachMovie("soundfx_mc","mc_2_sfx",this.getNextHighestDepth()).init("PLET_snd",false);
this.attachMovie("soundfx_mc","mc_3_sfx",this.getNextHighestDepth()).init("COMICDRP_snd",false);
