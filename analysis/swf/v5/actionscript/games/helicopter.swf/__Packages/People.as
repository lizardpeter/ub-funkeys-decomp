class People extends MovieClip
{
   var index;
   var innerMovie;
   var mc;
   var randomBitty;
   static var CLASS = "People";
   var ind = 0;
   var bugCounter = 0;
   var abbleToTween = true;
   var isPushed = false;
   var isActive = true;
   var lifeNum = 100;
   var numLives = 100;
   var isFall = false;
   static var ARR_PUSHED = new Array();
   static var ARR_BITTY = new Array();
   static var NUM_PUSHED = 0;
   function People(_NAME_, _X_, _Z_)
   {
      super();
      var _loc3_ = this.createEmptyMovieClip("mc",20);
      _loc3_._x -= 30;
      _loc3_._y -= 35;
      _loc3_.loadMovie(Const.PATH + this.randomBitty + ".swf");
      this.innerMovie = _loc3_;
      this.setDepth();
   }
   function onEnterFrame()
   {
      if(this.isFall)
      {
         this.funkeyFall();
      }
      if(!Const.GAME_START)
      {
         return undefined;
      }
      if(Math.random() < 0.01 && this.isActive)
      {
         this.funkeyTween();
      }
      var _loc3_ = _root.ceilMc._x - _root.mcBg._x;
      if(Helicopter.ABBLE_TO_PUSH && _loc3_ < Const.RESCUE_POINT && NUM_PUSHED < 2)
      {
         pushFunkey(this);
      }
   }
   function funkeyTween()
   {
      var _loc10_ = this;
      if(_loc10_.isPushed)
      {
         return undefined;
      }
      var _loc5_;
      var _loc4_;
      var _loc3_;
      var _loc2_;
      var _loc8_;
      var _loc9_;
      var _loc6_;
      var _loc11_;
      var _loc7_;
      if(this.abbleToTween)
      {
         this.abbleToTween = false;
         _loc5_ = this._x;
         _loc4_ = this._y;
         _loc3_ = 420 + Const.getRand(0,100);
         _loc2_ = Const.getRand(300,Const.RESCUE_POINT);
         _loc8_ = _loc2_ - _loc5_;
         _loc9_ = _loc3_ - _loc4_;
         _loc6_ = (Math.abs(_loc8_) + Math.abs(_loc9_)) / 50;
         if(Const.NUM_ROUND >= 4)
         {
            _loc6_ /= 2;
         }
         gs.TweenLite.to(this,_loc6_,{_x:_loc2_,_y:_loc3_,ease:mx.transitions.easing.Regular.easeOut,onUpdate:this.__MOTION_CHANGED,onComplete:this.__MOTION_STOPPED,onCompleteParams:[this],onUpdateParams:[this]});
         _loc11_ = Math.floor(180 + Math.atan2(_loc3_ - _loc4_,(- _loc2_ + _loc5_) / 3) / 3.141592653589793 * 180);
         _loc7_ = Math.floor((_loc11_ + 22) % 360 / 45);
         switch(_loc7_)
         {
            case 0:
               this.mc.gotoAndPlay("right");
               break;
            case 1:
               this.mc.gotoAndPlay("right_up");
               break;
            case 2:
               this.mc.gotoAndPlay("up");
               break;
            case 3:
               this.mc.gotoAndPlay("left_up");
               break;
            case 4:
               this.mc.gotoAndPlay("left");
               break;
            case 5:
               this.mc.gotoAndPlay("left_down");
               break;
            case 6:
               this.mc.gotoAndPlay("down");
               break;
            case 7:
               this.mc.gotoAndPlay("right_down");
            default:
               return;
         }
      }
   }
   function __MOTION_STOPPED(movie)
   {
      movie.abbleToTween = true;
      movie.mc.gotoAndStop(1);
   }
   function __MOTION_CHANGED(movie)
   {
      if(Const.GAME_START)
      {
         if(!this.isFall)
         {
            if(movie == undefined)
            {
               killTweensOf(movie,false);
            }
            if(movie.mc._currentframe == 1)
            {
               gs.TweenLite.killTweensOf(movie,false);
            }
            if(movie.mc._currentframe % 10 == 5)
            {
               movie.mc.gotoAndPlay(movie.mc._currentframe - 9);
            }
         }
      }
      movie._xscale = 80 + movie._y / 30;
      movie._yscale = movie._xscale;
      movie.setDepth();
   }
   function funkeyDead()
   {
      Const.setScore(-50);
      this.removeMovieClip();
      Const.ARR_PEOPLES.splice(this.index);
      _root.FUNKEYS_LEFT = _root.FUNKEYS_LEFT - 1;
   }
   function setDepth()
   {
      var _loc2_ = 2 * Math.floor(this._y / 2 - 150);
      this.swapDepths(_loc2_);
   }
   static function checkLeavedFunkey()
   {
      if(Const.ARR_PEOPLES.length == Const.numTotalPeoples)
      {
         return -1;
      }
   }
   static function checkRescuedFunkeys()
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < Const.ARR_PEOPLES.length)
      {
         if(Const.ARR_PEOPLES[_loc2_]._x < Const.RESCUE_POINT + 200)
         {
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      _root.FUNKEYS_LEFT = _loc3_ + NUM_PUSHED;
      controlPanel.rescuedIndicator.mask._x = -600 + (_root.controlPanel.step - _root.FUNKEYS_LEFT) * 20.3 + 21;
      return _loc3_;
   }
   function funkeyFall()
   {
      this.mc.gotoAndStop("snake");
   }
   static function applyFunkeysHead(num)
   {
   }
   static function pushFunkey(mc)
   {
      var _loc2_ = mc;
      var _loc3_;
      if(_loc2_.hitTest(_root.ceilMc))
      {
         ARR_PUSHED[NUM_PUSHED] = mc;
         NUM_PUSHED++;
         Snd.funkeyPicked.start();
         _loc2_.isPushed = true;
         _root.helicopter.numFunkeyLives = _loc2_.numLives;
         _loc3_ = _loc2_.randomBitty;
         _loc2_.removeMovieClip();
         _root.ceilMc["container" + NUM_PUSHED].loadMovie(Const.PATH + _loc3_ + ".swf");
         Const.PUSHED_BITTY = _loc3_;
         ARR_PUSHED[NUM_PUSHED - 1].PUSHED_BITTY = _loc3_;
         ARR_PUSHED[NUM_PUSHED - 1].PUSHED_FUNKEY = _loc3_;
         ARR_BITTY[NUM_PUSHED - 1] = _loc3_;
         _root.ceilMc.funkey1.isPushed = true;
         Const.IS_PUSHED = true;
         Const.PUSHED_FUNKEY = mc;
         Const.ARR_PEOPLES.splice(_loc2_.index,1);
         if(NUM_PUSHED == 2)
         {
            Snd.cage_full.start();
         }
         if(_root.ceilMc._x - _root.mcBg._x >= Const.RESCUE_POINT)
         {
            Const.setScore(-100);
         }
      }
   }
   static function leaveFunkey()
   {
      var _loc3_ = _root.ceilMc._x - _root.mcBg._x;
      var _loc7_ = Const.ARR_PEOPLES.length + 1 + Const.getRand(1,330);
      if(_root.mcBg["funkey" + Number(Number(_loc7_) + Number(i))] != undefined)
      {
         _loc7_ = Const.ARR_PEOPLES.length + 1 + Const.getRand(1,330);
      }
      if(NUM_PUSHED != 0)
      {
         Snd.funkeyDrop.start();
      }
      var i = 0;
      var _loc2_;
      while(i < ARR_PUSHED.length)
      {
         trace(_root.mcBg.getInstanceAtDepth());
         _loc2_ = _root.mcBg.attachMovie("funkey1","funkey" + Number(Number(_loc7_) + Number(i)),950 + NUM_PUSHED,{_x:_loc3_ + Const.getRand(1,30),_y:500 + Const.getRand(1,20),randomBitty:ARR_BITTY[i]});
         _loc2_.setDepth();
         Const.ARR_PEOPLES.push(_loc2_);
         _root.ceilMc["container" + (i + 1)].unloadMovie();
         if(_loc3_ >= Const.RESCUE_POINT)
         {
            _loc2_.isActive = false;
            _loc2_.walkToRescuePoint();
         }
         i++;
      }
      Const.IS_PUSHED = false;
      ARR_PUSHED.length = 0;
      NUM_PUSHED = 0;
   }
   static function leaveFunkeyToPlace()
   {
      var _loc6_ = Const.ARR_PEOPLES.length + 1;
      Snd.lose_funky_lightning.start();
      var _loc10_ = _root.helicopter._x - _root.mcBg._x;
      var _loc2_ = 0;
      var _loc5_;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < ARR_PUSHED.length)
      {
         _loc5_ = _loc10_ - 100 + Const.getRand(0,100);
         _loc4_ = 450 + Const.getRand(1,100);
         _loc3_ = _root.mcBg.attachMovie("funkey1","funkey" + _loc6_ + _loc2_,300 + _loc6_ + _loc2_,{_x:_loc5_,_y:_loc4_,randomBitty:ARR_BITTY[_loc2_]});
         Const.ARR_PEOPLES.push(_loc3_);
         _root.ceilMc["container" + (_loc2_ + 1)].unloadMovie();
         _loc2_ = _loc2_ + 1;
      }
      ARR_PUSHED.length = 0;
      NUM_PUSHED = 0;
      _root.FUNKEYS_LEFT = checkRescuedFunkeys();
   }
   function walkToRescuePoint()
   {
      gs.TweenLite.to(this,1 + Math.random() * 2,{_x:Const.RESCUE_POINT + 200,_y:450 + Const.getRand(0,20),ease:mx.transitions.easing.None.easeOut,onUpdate:this.__update,onComplete:this.__stop,onCompleteParams:[this],onUpdateParams:[this]});
      _root.mcBg.rescueMc.rescueIndicator.gotoAndPlay(1);
   }
   function __update(movie)
   {
      if(movie == undefined)
      {
         gs.TweenLite.killTweensOf(movie,false);
      }
      movie.innerMovie.gotoAndStop("right");
      if(movie.mc._currentframe % 10 == 5)
      {
         movie.mc.gotoAndPlay(movie.mc._currentframe - 9);
      }
   }
   function __stop(movie)
   {
      Const.setScore(100);
      movie.removeMovieClip();
      _root.FUNKEYS_LEFT = _root.FUNKEYS_LEFT - 1;
      checkRescuedFunkeys();
      KeyControl.checkEndLevel();
   }
}
