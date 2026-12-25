function init()
{
   thisKind1 = this._parent.kind_1;
   if(thisKind1 == "405")
   {
      _global.setTimeout(this, "initOthers", 10000);
      flowersArray = this._parent._parent.getActiveObjectByParams("distraction", this._parent.kind);
   }
}
function initOthers()
{
   var _loc2_ = random(flowersArray.length);
   if(lastShownFlower == _loc2_)
   {
      initOthers();
      return;
   }
   lastShownFlower = _loc2_;
   if(_loc2_ == 0)
   {
      showFlower();
   }
   else
   {
      flowersArray[_loc2_].container_mc.showFlower(this);
   }
}
function showFlower(_mainFlower)
{
   mainFlower = _mainFlower;
   var _loc2_ = utils.storages.CStaticStorage.getData("PATH_ITEMS").toString() + this._parent.kind_1 + ".swf";
   container_mc.createEmptyMovieClip("flower", 5);
   container_mc.flower.loadMovie(_loc2_);
   container_mc.onEnterFrame = function()
   {
      if(this.flower.getBytesLoaded() == this.flower.getBytesTotal() && this.flower._width > 0)
      {
         delete this.onEnterFrame;
         this._parent.initFlower();
      }
   };
}
function initFlower()
{
   var _loc2_ = random(7) + 1;
   container_mc.flower.gotoAndStop(_loc2_);
   this.attachMovie("_btn", "_btn", 10);
   _btn.onRelease = utils.delegate.DelegateX.create(this, initButton);
   _btn.addHint(this.hintMes);
}
function initButton() /*: 5 */
{
   var _loc2_ = {x: 30, y: 80};
   this.localToGlobal(_loc2_);
   this._parent._parent.clickOnObject(this._parent, _loc2_, "up");
}
function startDistraction(__url, __path, __level, __dirt5_url)
{
   var _loc2_ = this._parent.kind_1 + getItemLetter();
   CLogger.trace("FLOWER:: currentframe " + container_mc.flower._currentframe);
   CLogger.trace("FLOWER:: itemID " + _loc2_);
   this._parent._parent.awardItem(_loc2_);
   container_mc.flower.removeMovieClip();
   removeMovieClip(_btn);
   this._parent._parent.root.toolBar_mc.showMessage(this.hintMesPick);
   if(mainFlower == undefined)
   {
      initOthers();
   }
   else
   {
      mainFlower.initOthers();
   }
}
function getItemLetter()
{
   var _loc1_ = container_mc.flower._currentframe;
   switch(_loc1_)
   {
      case 1:
         return "a";
         break;
      case 2:
         return "b";
         break;
      case 3:
         return "c";
         break;
      case 4:
         return "d";
         break;
      case 5:
         return "e";
         break;
      case 6:
         return "f";
         break;
      case 7:
         return "g";
         break;
   }
}
stop();
var thisKind1;
var container_mc;
var mainFlower;
var flowersArray = new Array();
var lastShownFlower = -1;
init();
