function init()
{
   item = this._parent;
   owner = item.owner;
   _mc.stop();
   _global.setTimeout(this, "initSFX", 100);
   if(this._parent && !owner.grid_mc)
   {
      putIt();
   }
}
function putIt(Void)
{
   _mc.gotoAndStop(2);
   _mc.liquid.stop();
   _mc.allStuff.stop();
   makeSingleColorVisible();
}
function clickOnIt(Void)
{
}
function dragIt(_phantom)
{
   this._visible = false;
}
function stopDragIt()
{
   this._visible = true;
}
function initSFX(Void)
{
   this.attachMovie("soundfx_mc", "click_sfx", this.getNextHighestDepth());
   click_sfx.init("Click_Color", false);
   owner.addSFXSound(click_sfx);
   this.attachMovie("soundfx_mc", "explosion_sfx", this.getNextHighestDepth());
   explosion_sfx.init("Explosion", false);
   owner.addSFXSound(explosion_sfx);
}
function clickOnBottle(color)
{
   if(bottlesBlocked && !weRecieve)
   {
      return;
   }
   if(!weRecieve)
   {
      sendBottleClicked(this.item.cnt.toString(), this.owner.room_screen_id, color);
   }
   else
   {
      weRecieve = false;
   }
   click_sfx.playSound(1);
   _mc.allStuff.gotoAndPlay(color);
   _mc.liquid.gotoAndPlay(color);
   if(firstColor == "")
   {
      firstColor = color;
      makeSingleColorVisible();
   }
   else
   {
      firstColor = findNewColor(firstColor, color);
   }
   bottlesBlocked = true;
   this.onEnterFrame = mx.utils.Delegate.create(this, waitForAnimationEnd);
}
function findNewColor(fcolor, scolor)
{
   if(fcolor == "red" && scolor == "red" || scolor == "red" && fcolor == "red")
   {
      return "red";
   }
   else if(fcolor == "red" && scolor == "yellow" || scolor == "red" && fcolor == "yellow")
   {
      return "orange";
   }
   else if(fcolor == "red" && scolor == "blue" || scolor == "red" && fcolor == "blue")
   {
      return "purple";
   }
   else if(fcolor == "red" && scolor == "green" || scolor == "red" && fcolor == "green")
   {
      return "black";
   }
   else if(fcolor == "yellow" && scolor == "yellow" || scolor == "yellow" && fcolor == "yellow")
   {
      return "yellow";
   }
   else if(fcolor == "yellow" && scolor == "blue" || scolor == "yellow" && fcolor == "blue")
   {
      return "darkgreen";
   }
   else if(fcolor == "yellow" && scolor == "green" || scolor == "yellow" && fcolor == "green")
   {
      return "grey";
   }
   else if(fcolor == "blue" && scolor == "blue" || scolor == "blue" && fcolor == "blue")
   {
      return "blue";
   }
   else if(fcolor == "blue" && scolor == "green" || scolor == "blue" && fcolor == "green")
   {
      return "grey";
   }
   else if(fcolor == "green" && scolor == "green" || scolor == "green" && fcolor == "green")
   {
      return "green";
   }
   return "blow";
}
function playBlowAnimation()
{
   explosion_sfx.playSound(1);
   _mc.liquid.gotoAndPlay("blowBubble");
   firstColor = "";
}
function makeSingleColorVisible(_color)
{
   _mc.liquid.red_mc._visible = false;
   _mc.liquid.yellow_mc._visible = false;
   _mc.liquid.green_mc._visible = false;
   _mc.liquid.blue_mc._visible = false;
   _mc.liquid.purple_mc._visible = false;
   _mc.liquid.orange_mc._visible = false;
   _mc.liquid.pink_mc._visible = false;
   _mc.liquid.darkgreen_mc._visible = false;
   _mc.liquid.grey_mc._visible = false;
   _mc.liquid.black_mc._visible = false;
   _mc.liquid.white_mc._visible = false;
   if(_color)
   {
      _mc.liquid[_color + "_mc"]._visible = true;
   }
}
function waitForAnimationEnd()
{
   if(_mc.liquid.animationEnd == 1)
   {
      bottlesBlocked = false;
      _mc.allStuff.gotoAndStop(1);
      _mc.liquid.gotoAndPlay("redBubble");
      if(firstColor == "red" || firstColor == "yellow" || firstColor == "blue" || firstColor == "green")
      {
         _mc.liquid.gotoAndStop(1);
         makeSingleColorVisible(firstColor);
         delete this.onEnterFrame;
         this.onEnterFrame = null;
      }
   }
   if(_mc.liquid.animationEnd == 2)
   {
      bottlesBlocked = false;
      _mc.liquid.gotoAndStop(1);
      if(firstColor == "blow")
      {
         playBlowAnimation();
      }
      else
      {
         makeSingleColorVisible(firstColor);
      }
      delete this.onEnterFrame;
      this.onEnterFrame = null;
   }
}
function sendBottleClicked(__ord, __sid, __color)
{
   CLogger.trace("ANIITEMS :: onItemClick: " + __ord + " | " + __sid);
   if(__ord == null)
   {
      return;
   }
   var _loc3_ = new XML();
   var _loc2_ = _loc3_.createElement("ia");
   _loc2_.attributes.o = __ord;
   _loc2_.attributes.s = __sid;
   _loc2_.attributes.id = "0";
   _loc2_.attributes.a = "serverSaidClickOnBottle";
   _loc2_.attributes.st = __color;
   _loc3_.appendChild(_loc2_);
   this.owner.ChatPluginMng.ChatPlugin.sendEvent(new Array(_loc3_.firstChild), this.owner.ChatPluginMng.room_type);
}
function serverSaidClickOnBottle(resievedXML)
{
   var _loc1_ = resievedXML.attributes.st;
   weRecieve = true;
   clickOnBottle(_loc1_);
}
stop();
var rid = "70013a";
var owner;
var item;
var firstColor = "";
var bottlesBlocked = false;
var weRecieve = false;
init();
