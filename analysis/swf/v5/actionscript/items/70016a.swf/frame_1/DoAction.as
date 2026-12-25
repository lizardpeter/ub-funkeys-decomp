function init()
{
   root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
   item = this._parent;
   owner = item.owner;
   _mc.stop();
   _mc.ball_mc.gotoAndStop(1);
   _global.setTimeout(this,"initSFX",100);
}
function initSFX(Void)
{
   this.attachMovie("soundfx_mc","click_sfx",this.getNextHighestDepth());
   click_sfx.init("Click_Ball",false);
   owner.addSFXSound(click_sfx);
   this.attachMovie("soundfx_mc","electrocution_sfx",this.getNextHighestDepth());
   electrocution_sfx.init("Electrocution",false);
   owner.addSFXSound(electrocution_sfx);
}
function putIt(Void)
{
}
function dragIt(_phantom)
{
   this._visible = false;
   stopAnimation();
}
function stopDragIt()
{
   this._visible = true;
}
function clickOnIt(resievedXML)
{
   CLogger.trace("ELECTRO :: resievedXML= " + resievedXML);
   click_sfx.playSound(1);
   var _loc4_;
   var _loc5_;
   var _loc3_;
   var _loc2_;
   if(!resievedXML)
   {
      sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id);
      this.bitty_mc = owner.bitty_mc;
   }
   else
   {
      _loc4_ = resievedXML.attributes.id;
      _loc5_ = resievedXML.attributes.s;
      _loc3_ = this.owner.ChatPluginMng.aPlayers.length;
      _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(_loc4_ == this.owner.ChatPluginMng.aPlayers[_loc2_].id)
         {
            this.bitty_mc = this.owner.ChatPluginMng.aScreens[_loc5_][this.owner.ChatPluginMng.aPlayers[_loc2_].avatar];
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   var _loc7_ = {x:12,y:42};
   this.localToGlobal(_loc7_);
   var _loc6_ = this.owner.grid_mc.getNodeAtCrd(_loc7_);
   if(_loc6_.x == this.bitty_mc.node.x && _loc6_.y == this.bitty_mc.node.y)
   {
      this.startAnimation();
   }
   else if(this.owner.grid_mc.isNodeFree(_loc6_))
   {
      this.bitty_mc.walkToNode(_loc6_);
      this.bitty_mc.addEvent({node:_loc6_,owner:this,method:"startAnimation"});
   }
}
function startAnimation()
{
   CLogger.trace("ELECTRO :: startAnimation = " + this.bitty_mc);
   _mc.gotoAndStop(2);
   _mc.ball_mc.gotoAndPlay(1);
   this.bitty_mc.rotate("stop");
   this.bitty_mc.setGuided(false);
   this.bitty_mc.setActive(false);
}
function stopAnimation()
{
   _mc.gotoAndStop(1);
   _mc.ball_mc.gotoAndStop(1);
   this.bitty_mc.setGuided(true);
   this.bitty_mc.setActive(true);
}
function checkSpecialFunkey()
{
   if(bitty_mc.data.special != "0")
   {
      return true;
   }
   return false;
}
function hideFunkey()
{
   this.bitty_mc._visible = false;
}
function showFunkey()
{
   this.bitty_mc._visible = true;
}
function playElectroSound()
{
   electrocution_sfx.playSound(1);
}
function sendItemClicked(__ord, __sid)
{
   CLogger.trace("ELECTRO :: onItemClick: " + __ord + " | " + __sid);
   if(__ord == null)
   {
      return undefined;
   }
   var _loc3_ = new XML();
   var _loc2_ = _loc3_.createElement("ia");
   _loc2_.attributes.o = __ord;
   _loc2_.attributes.s = __sid;
   _loc2_.attributes.id = this.root.ArkOne.getUser().userId;
   _loc2_.attributes.a = "clickOnIt";
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
stop();
var rid = "70016a";
var root;
var owner;
var item;
var bitty_mc;
var funkey_mc;
var soundfx_mc;
init();
