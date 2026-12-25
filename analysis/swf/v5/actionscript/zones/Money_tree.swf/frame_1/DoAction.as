function shakeTree(__funkeyurl)
{
   this.tree_mc.sFunkeyURL = __funkeyurl;
   nLoseCoins = 0;
   nShakes++;
   var _loc3_;
   var _loc5_;
   if(nShakes <= 8)
   {
      if(nShakes == 1)
      {
         _loc3_ = _root.MsgMng.getMsgById("moneytree2");
         if(_loc3_ != null && _loc3_ != "")
         {
            _root.toolBar_mc.showMessage(_loc3_);
         }
      }
   }
   else
   {
      _loc5_ = Math.floor(Math.random() * 6);
      if(_loc5_ == 0)
      {
         nLoseCoins = 5 + Math.floor(Math.random() * 10);
      }
   }
   var _loc4_ = _root.User.getBalance("coins");
   nLoseCoins = nLoseCoins <= _loc4_ ? nLoseCoins : _loc4_;
   if(nLoseCoins > 0)
   {
      this.tree_mc.nLoseCoins = -1 * nLoseCoins;
      this.tree_mc.gotoAndPlay("chomp");
   }
   else
   {
      this.tree_mc.gotoAndPlay("coin");
   }
}
stop();
var nLoseCoins = 0;
var nShakes = 0;
var hint1 = _root.MsgMng.getMsgById("moneytree1");
if(hint1 != null && hint1 != "")
{
   this.tree_mc._btn.addHint(hint1);
   this.tree_mc.hintMes1 = hint1;
}
if(this.shake_sfx == null)
{
   this.attachMovie("soundfx_mc","shake_sfx",this.getNextHighestDepth());
   this.shake_sfx.init("moneytree");
}
if(this.swallow_sfx == null)
{
   this.attachMovie("soundfx_mc","swallow_sfx",this.getNextHighestDepth());
   this.swallow_sfx.init("swallow");
}
