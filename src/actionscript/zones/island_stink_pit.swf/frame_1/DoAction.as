function initialize()
{
   var i;
   for(i = 1; i <= 9; i++)
   {
      var obj = eval("mcCoin" + i);
      obj.coinNumber = i;
      obj.blnCoinExists = true;
      var crd = {x: obj._x, y: obj._y};
      localToGlobal(crd);
      var n = grid_mc.getNodeAtCrd(crd);
      owner.addEventForNode({node: n, owner: this, method: "onHasCome", arg: [obj, n]});
   }
}
function onHasCome(mc, node)
{
   this.attachMovie("mcSplash", "mcSplash", this.getNextHighestDepth(), {_x: mc._x, _y: mc._y});
   if(mc.blnCoinExists)
   {
      mc._visible = false;
      mc.blnCoinExists = false;
      owner.changeMoney(1);
   }
   coinsCrossed++;
   var dirtyLevel = owner.user_cls.getDirtLevel();
   if(coinsCrossed == 2 || lastCoin == 0)
   {
      coinsCrossed = 0;
      if(dirtyLevel < 5)
      {
         dirtyLevel++;
         owner.user_cls.setDirtLevel(dirtyLevel, 0);
      }
   }
   lastCoin = mc.coinNumber;
   bitty_mc.setFootPrintsColor(footprintsColor);
   if(mc.coinNumber == 1 || mc.coinNumber == 9)
   {
      setTimeout(this, "updateDirtLevel", 3000);
   }
   for(i = 1; i <= 9; i++)
   {
      var obj = eval("mcCoin" + i);
      var crd = {x: obj._x, y: obj._y};
      localToGlobal(crd);
      var n = grid_mc.getNodeAtCrd(crd);
      owner.addEventForNode({node: n, owner: this, method: "onHasCome", arg: [obj, n]});
   }
}
function updateDirtLevel()
{
   if(lastCoin == 1 || lastCoin == 9)
   {
      if(owner.user_cls.getDirtLevel() > 1)
      {
         bitty_mc.setFootPrintsColor(10053171);
      }
   }
}
function playIt()
{
   mcBubbles.play();
   mcBubbles._visible = true;
   if(!owner.blnBeachSound)
   {
      beach_sfx.playSound(10000);
   }
   pit_sfx.playSound(10000);
}
function stopIt()
{
   mcBubbles.stop();
   mcBubbles._visible = false;
   beach_sfx.stopSound();
   pit_sfx.stopSound();
   owner.blnBeachSound = false;
}
stop();
var owner = this._parent._parent;
var grid_mc = owner.grid_mc;
var bitty_mc = owner.bitty_mc;
var lastCoin = 0;
var coinsCrossed = 0;
var footprintsColor = 3483674;
this.attachMovie("soundfx_mc", "beach_sfx", this.getNextHighestDepth());
this.beach_sfx.init("env_beach");
owner.addSFXSound(beach_sfx);
this.attachMovie("soundfx_mc", "pit_sfx", this.getNextHighestDepth());
this.pit_sfx.init("stink_pit");
owner.addSFXSound(pit_sfx);
initialize();
