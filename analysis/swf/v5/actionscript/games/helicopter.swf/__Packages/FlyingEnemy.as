class FlyingEnemy extends MovieClip
{
   var IS_SHORT;
   var _Y_;
   var boltmove;
   var hue;
   var life;
   var ind = 0;
   var abbleToTween = true;
   static var DISORDER_Y = 200;
   static var ARR_COLORS1 = new Array(0,0,-80,90,100,0);
   static var ARR_COLORS2 = new Array(0,-90,50,20,-80,40);
   function FlyingEnemy(_NAME_, _X_, _Z_)
   {
      super();
      this._Y_ = this._y;
      this.IS_SHORT = Boolean(Const.getRand(0,2));
      this.life = 4;
      this.applyRandomColor();
      this.__MOTION_CHANGED(this);
      this.setDepth();
      gs.TweenLite.from(this,0.05,{_alpha:0});
   }
   function onPress()
   {
      trace(this);
      trace(this.getDepth());
      trace(Const.ARR_ENEMIES);
   }
   function onEnterFrame()
   {
      if(!Const.GAME_START)
      {
         return undefined;
      }
      if(Math.random() < 0.01)
      {
         this.enemyTween();
      }
      var _loc3_;
      var _loc4_;
      if(this.boltmove._visible && this.boltmove._currentframe < 36)
      {
         _loc3_ = Const.getNearClip(Const.ARR_PEOPLES,this);
         _loc4_ = Number(this._y + 450) > _loc3_._y && Number(this._y + 350) < _loc3_._y;
         if(Const.isSmallerThat(_loc3_,this,50) && _loc4_)
         {
            Const.getNearClip(Const.ARR_PEOPLES,this).funkeyFall();
            Const.setScore(-1);
            Const.getNearClip(Const.ARR_PEOPLES,this).funkeyTweenX.stop();
         }
         if(Const.isDistanceSmaller(this._x + this._parent._x,_root.helicopter._x,70) && this._y < _root.helicopter._y)
         {
            if(Const.GAME_START)
            {
               _root.helicopter.takingDamage();
               _root.helicopter.takingBlaster(this._x + this._parent._x);
               if(People.NUM_PUSHED != 0)
               {
                  People.leaveFunkeyToPlace();
               }
            }
         }
      }
   }
   function enemyTween()
   {
      var _loc2_ = this;
      var _loc7_;
      var _loc3_;
      var _loc6_;
      var _loc4_;
      var _loc8_;
      var _loc9_;
      var _loc5_;
      if(this.abbleToTween)
      {
         _loc7_ = this._x;
         _loc3_ = Const.getRand(300,Const.RESCUE_POINT - 100);
         _loc6_ = this._y;
         _loc4_ = 50 + Const.getRand(0,DISORDER_Y);
         _loc8_ = _loc3_ - _loc7_;
         _loc9_ = _loc4_ - _loc6_;
         _loc5_ = (Math.abs(_loc8_) + Math.abs(_loc9_)) / 50 / Const.NUM_ROUND;
         switch(this.IS_SHORT)
         {
            case true:
               gs.TweenLite.to(_loc2_,_loc5_,{_x:_loc3_,_y:_loc4_,ease:mx.transitions.easing.Regular.easeIn,onUpdate:this.__MOTION_CHANGED,onComplete:this.__MOTION_FINISHED,onCompleteParams:[_loc2_],onUpdateParams:[_loc2_]});
               break;
            case false:
               gs.TweenLite.to(_loc2_,_loc5_ / 3,{_x:_loc3_,_y:_loc4_,ease:mx.transitions.easing.Regular.easeInOut,onUpdate:this.__MOTION_CHANGED,onComplete:this.__MOTION_FINISHED,onCompleteParams:[_loc2_],onUpdateParams:[_loc2_]});
         }
         this.abbleToTween = false;
      }
   }
   function __MOTION_FINISHED(mc)
   {
      mc.abbleToTween = true;
      var _loc3_;
      if(!mc.IS_SHORT)
      {
         mc.laserMc._visible = false;
         _loc3_ = 800 - mc._y;
         mc.attachMovie("boltmove","boltmove",1,{_x:-30,_y:65});
         _root.mcBg.attachMovie("burnOut","burnOut" + Const.getRand(0,20),2 + Const.getRand(0,20),{_x:mc._x + 10,_y:mc._y + 110 + 320});
         Snd.burnLight.start(3);
         mc.cloudMc.swapDepths(3);
      }
   }
   function __MOTION_CHANGED(mc)
   {
      mc._xscale = 80 + mc._y / 5;
      mc._yscale = mc._xscale;
      mc.setDepth();
   }
   function applyRandomColor()
   {
      var _loc2_ = new ru.etcs.filters.ColorFilter();
      var _loc3_;
      if(this.IS_SHORT)
      {
         _loc3_ = ARR_COLORS1[Const.NUM_ROUND];
      }
      else
      {
         _loc3_ = ARR_COLORS2[Const.NUM_ROUND];
      }
      _loc2_.hue = _loc3_;
      this.filters = [_loc2_];
      this.hue = _loc2_.hue;
   }
   function increaseHue()
   {
      var _loc2_ = new ru.etcs.filters.ColorFilter();
      var _loc0_;
      var _loc3_ = this.hue += 10;
      _loc2_.hue = _loc3_;
      this.filters = [_loc2_];
      this.hue = _loc2_.hue;
   }
   function tryToDead()
   {
      this.gotoAndPlay(29);
   }
   function enemyDead()
   {
      gs.TweenLite.killTweensOf(this,false);
      Const.deleteFromArray(this,Const.ARR_ENEMIES);
      this.removeMovieClip();
   }
   function setDepth()
   {
      var _loc2_ = 500 + 2 * Math.floor(this._y / 2 - 150);
      this.swapDepths(_loc2_);
   }
   static function addNewEnemy()
   {
      var _loc2_ = 0;
      while(_loc2_ < Const.ARR_ENEMIES.length)
      {
         Const.ARR_ENEMIES[_loc2_]._name = "flyingEnemy" + _loc2_;
         _loc2_ = _loc2_ + 1;
      }
      var _loc3_ = _root.mcBg.attachMovie("flyingEnemy","flyingEnemy" + Const.ARR_ENEMIES.length,900,{_x:Const.getRand(500,Const.RESCUE_POINT),_y:Const.getRand(50,DISORDER_Y)});
      _loc3_.index = Const.ARR_ENEMIES.length;
      Const.ARR_ENEMIES.push(_loc3_);
   }
   function beamToEnemy()
   {
   }
}
