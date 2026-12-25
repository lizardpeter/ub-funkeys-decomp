function initialize()
{
   var i;
   for(i = 1; i <= 10; i++)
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
   if(mc.blnCoinExists)
   {
      mc._visible = false;
      mc.blnCoinExists = false;
      owner.changeMoney(1);
   }
   coinsCrossed++;
   var _loc1_ = owner.user_cls.getDirtLevel();
   if(coinsCrossed == 2)
   {
      coinsCrossed = 0;
      if(_loc1_ < 5)
      {
         _loc1_++;
         owner.user_cls.setDirtLevel(_loc1_, 0);
      }
   }
   lastCoin = mc.coinNumber;
}
function updateDirtLevel()
{
   if(lastCoin == 1 || lastCoin == 10)
   {
      if(owner.user_cls.getDirtLevel() > 1)
      {
         bitty_mc.setFootPrintsColor(10053171);
      }
   }
}
stop();
var owner = this._parent._parent;
var grid_mc = owner.grid_mc;
var bitty_mc = owner.bitty_mc;
var lastCoin = 0;
var coinsCrossed = 0;
var footprintsColor = 3483674;
mcOver.onRollOver = function()
{
   this._parent.owner.root.toolBar_mc.showMessage(this._parent.owner.message_cl.getMsgById("dis_oil_pit"));
};
mcOver.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._xmouse, y: this._ymouse};
   this.localToGlobal(_loc2_);
   this._parent.owner.onMouseRelease(_loc2_.x, _loc2_.y);
};
initialize();
