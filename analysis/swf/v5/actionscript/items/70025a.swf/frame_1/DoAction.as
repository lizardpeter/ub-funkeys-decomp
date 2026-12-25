function init()
{
   root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
   item = this._parent;
   owner = item.owner;
   growTimeout = 21600000;
   currentLevel = "0";
   _mc.stop();
}
function putIt(Void)
{
   _mc.gotoAndStop(2);
   plant = _mc.anim_mc;
   var _loc3_;
   var _loc2_;
   var _loc4_;
   var _loc5_;
   var _loc1_;
   if(item.data_xml.attributes.st)
   {
      currentLevel = item.data_xml.attributes.st;
      if(currentLevel != "0")
      {
         plant.gotoAndStop(currentLevel);
      }
      if(currentLevel == "F")
      {
         _loc3_ = new Date();
         _loc2_ = Number(item.data_xml.attributes.t);
         _loc4_ = _loc3_.getTime();
         _loc5_ = _loc4_ - _loc2_;
         _loc1_ = growTimeout - _loc5_;
         if(_loc1_ > 0)
         {
            currentInterval = setTimeout(vanishFlowers,_loc1_);
         }
         else
         {
            vanishFlowers();
         }
      }
   }
   else
   {
      item.data_xml.attributes.st = "0";
   }
}
function dragIt(_phantom)
{
   this._visible = false;
}
function stopDragIt()
{
   this._visible = true;
}
function clickOnIt(resievedXML)
{
   var _loc5_;
   if(resievedXML)
   {
      _loc5_ = resievedXML.attributes.st;
      plant.gotoAndPlay(_loc5_);
      plant.play();
      return undefined;
   }
   if(this.owner.sType == "crib_chat")
   {
      return undefined;
   }
   if(!item.data_xml)
   {
      CLogger.trace("PLANT :: DEMO " + _mc._currentframe);
      if(_mc._currentframe == 1)
      {
         _mc.gotoAndStop(2);
         plant = _mc.anim_mc;
      }
      plant.play();
      return undefined;
   }
   var _loc2_ = new Date();
   var _loc3_;
   var _loc4_;
   var _loc6_;
   if(item.data_xml.attributes.t)
   {
      _loc3_ = Number(item.data_xml.attributes.t);
      _loc4_ = _loc2_.getTime();
      _loc6_ = _loc4_ - _loc3_;
      if(_loc6_ < growTimeout && currentLevel != "F")
      {
         root.toolBar_mc.showMessage(root.MsgMng.getMsgById("trunk_70025_blocked"));
         return undefined;
      }
   }
   if(currentLevel != "F")
   {
      plant.play();
      sendItemClicked(this.item.cnt.toString(),this.owner.room_screen_id,currentLevel);
   }
   switch(currentLevel)
   {
      case "0":
         currentLevel = "A";
         break;
      case "A":
         currentLevel = "B";
         break;
      case "B":
         currentLevel = "C";
         break;
      case "C":
         currentLevel = "D";
         break;
      case "D":
         currentLevel = "E";
         break;
      case "E":
      case "F":
      case "G":
         clearTimeout(currentInterval);
         currentInterval = setTimeout(vanishFlowers,growTimeout);
         currentLevel = "F";
   }
   item.data_xml.attributes.st = currentLevel;
   item.data_xml.attributes.t = _loc2_.getTime();
}
function vanishFlowers()
{
   sendItemClicked(item.cnt.toString(),owner.room_screen_id,currentLevel);
   clearTimeout(currentInterval);
   currentLevel = "G";
   plant.gotoAndStop(currentLevel);
   item.data_xml.attributes.st = currentLevel;
}
function sendItemClicked(__ord, __sid, __state)
{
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
   _loc2_.attributes.st = __state;
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild),this.owner.ChatPluginMng.room_type);
}
stop();
var root;
var owner;
var item;
var plant;
var soundfx_mc;
var growTimeout;
var currentLevel;
var currentInterval;
init();
rid = "70025a";
