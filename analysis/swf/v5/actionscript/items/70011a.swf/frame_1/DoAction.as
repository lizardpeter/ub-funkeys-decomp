function init()
{
   item = this._parent;
   owner = item.owner;
   _mc.stop();
   var _loc2_ = 1;
   var _loc3_;
   while(_loc2_ <= 7)
   {
      _loc3_ = this.attachMovie("soundfx_mc","soundfx" + _loc2_ + "_mc",this.getNextHighestDepth());
      _loc3_.init("Piano_Key_" + _loc2_,false);
      this._parent._parent.addSFXSound(this.soundfx_mc);
      _loc2_ = _loc2_ + 1;
   }
   if(this._parent && !owner.grid_mc)
   {
      putIt();
   }
}
function clickOnIt()
{
}
function putIt(Void)
{
   _mc.gotoAndStop(2);
   _global.setTimeout(this,"initKeys",50);
}
function dragIt(_phantom)
{
   this._visible = false;
}
function stopDragIt()
{
   this._visible = true;
}
function initKeys()
{
   var _loc1_ = 1;
   while(_loc1_ <= 7)
   {
      _mc["p" + _loc1_].onInitialize(_loc1_);
      _loc1_ = _loc1_ + 1;
   }
}
function dispatchFunkeyNode(funkey)
{
   var _loc1_ = 1;
   while(_loc1_ <= 7)
   {
      if(_mc["p" + _loc1_].hitTest(funkey._x,funkey._y,true))
      {
         if(!_mc["p" + _loc1_].getState())
         {
            _mc["p" + _loc1_].stepOn();
         }
      }
      else if(_mc["p" + _loc1_].getState())
      {
         _mc["p" + _loc1_].stepOut();
      }
      _loc1_ = _loc1_ + 1;
   }
}
function liftKey(_keyNum)
{
   _mc["p" + _keyNum].stepOut();
}
function clickOnKey(__key)
{
   if(__key == undefined || __key == "")
   {
      return undefined;
   }
   if(!weRecieve)
   {
      sendKeyClicked(this.item.cnt.toString(),this.owner.room_screen_id,__key);
   }
   else
   {
      weRecieve = false;
   }
   switch(__key)
   {
      case 1:
         this.soundfx1_mc.playSound(1);
         break;
      case 2:
         this.soundfx2_mc.playSound(1);
         break;
      case 3:
         this.soundfx3_mc.playSound(1);
         break;
      case 4:
         this.soundfx4_mc.playSound(1);
         break;
      case 5:
         this.soundfx5_mc.playSound(1);
         break;
      case 6:
         this.soundfx6_mc.playSound(1);
         break;
      case 7:
         this.soundfx7_mc.playSound(1);
         break;
      case 8:
      case 9:
      case 10:
      case 11:
      case 12:
      default:
         return;
   }
}
function sendKeyClicked(__ord, __sid, __keyNum)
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
   _loc2_.attributes.a = "serverSaidClickOnKey";
   _loc2_.attributes.st = __keyNum;
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
function serverSaidClickOnKey(resievedXML)
{
   weRecieve = true;
   var _loc3_ = Number(resievedXML.attributes.st);
   CLogger.trace("ANIITEMS :: resievedXML: keyNum " + _loc3_);
   if(_loc3_ <= 7)
   {
      _mc["p" + _loc3_].stepOn();
      _global.setTimeout(this,"liftKey",300,_loc3_);
   }
   else
   {
      clickOnKey(_loc3_);
   }
}
stop();
var rid = "70011a";
var owner;
var item;
var weRecieve = false;
init();
