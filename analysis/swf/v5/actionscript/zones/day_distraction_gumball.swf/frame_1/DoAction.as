function init()
{
   var _loc2_ = 1;
   var _loc3_;
   while(_loc2_ < 4)
   {
      _loc3_ = this.attachMovie("soundfx_mc","soundfx" + _loc2_ + "_mc",200 + _loc2_);
      _loc3_.init("gumball_distraction_" + _loc2_);
      zone_mc.addSFXSound(_loc3_);
      _loc2_ = _loc2_ + 1;
   }
   this._btn.addHint(this.zone_mc.message_cl.getMsgById("dis_gumball_over"));
}
function clickOnIt()
{
   this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_gumball_click"));
   var _loc3_ = {x:45,y:105};
   this.localToGlobal(_loc3_);
   var _loc2_ = this.zone_mc.grid_mc.getNodeAtCrd(_loc3_);
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startDistraction();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"startDistraction",arg:null});
   }
}
function startDistraction()
{
   this._btn.enabled = false;
   this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
   this.bitty_mc.addAction({name:"setActive",arg:false});
   this.loadFunkey();
   this.zone_mc.changeMoney(-1,"coins");
   this.gotoAndPlay("gumComesOut");
}
function stopDistraction(__n)
{
   if(__n > 0)
   {
      this.zone_mc.changeMoney(__n,"coins");
      this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_gumball_r2"));
   }
   else
   {
      this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_gumball_r1"));
   }
   this.gotoAndStop(1);
   this.funkey_mc.container_mc.removeMovieClip();
   this.funkey_mc.dirt_mc.removeMovieClip();
   this.funkey_mc._visible = false;
   this.bitty_mc._visible = true;
   this.bitty_mc.setActive(true);
   this._btn.enabled = true;
}
function loadFunkey()
{
   var _loc2_ = this.path_str + (this.zone_mc.user_cls.getDirtLevel() != 5 ? bitty_mc.data.url : bitty_mc.sDirt5_url);
   if(this.funkey_mc.container_mc == null)
   {
      this.funkey_mc.createEmptyMovieClip("container_mc",1).loadMovie(_loc2_);
   }
   this.funkey_mc._visible = false;
   if(this.funkey_mc.dirt_mc == null)
   {
      this.funkey_mc.createEmptyMovieClip("dirt_mc",2).loadMovie(this.path_str + "dirt.swf");
   }
   this.funkey_mc.dirt_mc._visible = false;
   this.funkey_mc.owner = this;
   this.funkey_mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0 && this.dirt_mc.getBytesLoaded() >= this.dirt_mc.getBytesTotal() && this.dirt_mc._width > 0)
      {
         this.owner.onFunkeyLoad();
      }
   };
}
function onFunkeyLoad()
{
   this.funkey_mc.container_mc._x = -29;
   this.funkey_mc.container_mc._y = -52;
   this.funkey_mc.dirt_mc._visible = true;
   if(bitty_mc.data.special == "0")
   {
      this.setDirtLevel(this.zone_mc.user_cls.getDirtLevel(),this.funkey_mc.dirt_mc);
   }
   this.funkey_mc.container_mc.gotoAndStop("stop");
   this.bitty_mc._visible = false;
   this.funkey_mc._visible = true;
}
function setDirtLevel(__level, __mc)
{
   var _loc1_ = 1;
   while(_loc1_ < 6)
   {
      if(__level >= _loc1_ && _loc1_ != 5)
      {
         if(__mc.container_mc["level" + _loc1_ + "_mc"] == null)
         {
            __mc.addDirt("dirt" + _loc1_ + "_id","level" + _loc1_ + "_mc",_loc1_);
         }
         __mc.container_mc["level" + _loc1_ + "_mc"].gotoAndStop(10);
      }
      _loc1_ = _loc1_ + 1;
   }
}
function playIt()
{
}
function stopIt()
{
}
stop();
if(soundfx1_mc == null)
{
   var root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
   var zone_mc = this._parent._parent;
   var bitty_mc = zone_mc.bitty_mc;
   var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY",""));
   setTimeout(this,"init",10000);
}
