class Helicopter extends MovieClip
{
   function Helicopter() /*: 6 */
   {
      super();
      this.tweenY = new mx.transitions.Tween(this, "_y", mx.transitions.easing.Regular.easeOut, -100, 200, 30, false);
      this.tweenX = new mx.transitions.Tween(this, "_x", mx.transitions.easing.Regular.easeOut, 300, 200, 30, false);
      _root.attachMovie("ceilMc", "ceilMc", 10, {_x: _root._helicopter._x, _y: _root._helicopter._y + 50});
      _root.createEmptyMovieClip("simpleLine", 2);
      Helicopter.IS_BOX_MOVING = false;
      Helicopter.IS_BOX_UP = true;
      Helicopter.ABBLE_TO_PUSH = false;
      Helicopter.BOX_ON_THE_FLOOR = false;
      this._xscale = -100;
      this.lightMc._Y_ = this.lightMc._y;
      _root.ceilMc.createEmptyMovieClip("container1", 1);
      _root.ceilMc.createEmptyMovieClip("container2", 2);
      _root.ceilMc.container1._x -= 40;
      _root.ceilMc.container1._y += 35;
      _root.ceilMc.container2._x -= 20;
      _root.ceilMc.container2._y += 35;
      Snd.helicopterLoop.start(0, 99999);
      this.tweenX.onMotionChanged = function()
      {
         KeyControl.arrangeBackgroundByHelicopter2();
      };
      this.tweenX.onMotionFinished = function()
      {
         _root.lifeNum = 100;
      };
   }
   function arrangeCell()
   {
      ceilMc._xscale = this._yscale;
      ceilMc._yscale = ceilMc._xscale;
      ceilMc._x += Helicopter.BOX_ON_THE_FLOOR ? (this._x - ceilMc._x) / 70 : (this._x - ceilMc._x) / 2;
      if(Const.GAME_START)
      {
         ceilMc._rotation = (-ceilMc._x + this._x) / 2;
      }
      if(ceilMc._y > 500)
      {
         ceilMc._y = 500;
      }
      if(Helicopter.IS_BOX_UP)
      {
         ceilMc._y += (this._y + 50 - ceilMc._y) / 2;
      }
      else
      {
         ceilMc._y += (this._y + 200 - ceilMc._y) / 5;
      }
   }
   function sLine()
   {
      var _loc4_ = this._x;
      var _loc3_ = this._y;
      var _loc6_ = ceilMc._x;
      var _loc2_ = ceilMc._y;
      var _loc5_ = _loc2_ - (_loc2_ - _loc3_) / 2;
      simpleLine.clear();
      simpleLine.lineStyle(3, 11098754, 100);
      simpleLine.moveTo(_loc4_, _loc3_);
      simpleLine.curveTo(_loc4_, _loc5_, _loc6_, _loc2_);
   }
   function onEnterFrame() /*: 9 */
   {
      if(Helicopter.BUG1)
      {
         if(Helicopter.IS_BOX_MOVING)
         {
            this.sLine();
         }
         this.arrangeCell();
         if(!Helicopter.IS_BOX_MOVING)
         {
            this.sLine();
         }
      }
      else
      {
         this.arrangeCell();
         this.sLine();
      }
      if(!Const.GAME_START)
      {
         return;
      }
      if(Math.random() < 0.005 * Const.NUM_ROUND && Const.ARR_ENEMIES.length < Const.numEnemies)
      {
         FlyingEnemy.addNewEnemy();
      }
      if(Const.ARR_ENEMIES[0]._name.substring(1) == undefined)
      {
         return;
      }
      if(Math.random() < 0.02)
      {
         _loc3_ = Const.ARR_ENEMIES[Const.getRand(0, Const.ARR_ENEMIES.length)];
         if(!_loc3_.IS_SHORT)
         {
            return;
         }
         _loc4_ = undefined;
         _loc4_ = _root.mcBg.attachMovie("blaster", "blaster" + Const.ARR_BLASTERS.length, 1000 + Const.ARR_BLASTERS.length, {_x: _loc3_._x, _y: _loc3_._y, targets: _loc3_, enemy: _loc3_});
         Const.ARR_BLASTERS.push(_loc4_);
      }
   }
   function helicopterDead()
   {
      Snd.helicopterDie.start();
      _root.loseLife_mc.gotoAndPlay(2);
      Const.NUM_POINTS = Const.NUM_ROUND_POINTS;
      Const.setScore(-100);
      if(controlPanel.lives._currentframe == 3)
      {
         Main.gameOver();
         return;
      }
      controlPanel.lives.nextFrame();
      Snd.helicopterDie.start();
      _root.helicopter.removeMovieClip();
      _root.ceilMc.removeMovieClip();
      _root.simpleLine.removeMovieClip();
      if(Const.IS_PUSHED)
      {
         _root.FUNKEYS_LEFT--;
      }
      Const.GAME_START = false;
      Const.IS_PUSHED = false;
      main.startNewLevel(false);
   }
   function takingDamage()
   {
      _root.helicopter._x += 1 - Math.random() * 2;
      _root.helicopter._y += 1 - Math.random() * 2;
      _root.lifeNum -= 1.3;
      _root.controlPanel.lifeBar.lifeBar.gotoAndStop(Math.ceil(_root.lifeNum));
      if(_root.lifeNum <= 0)
      {
         _root.helicopter.helicopterDead();
      }
   }
   function takingBlaster(numXpos) /*: 4 0 */
   {
      this.attachMovie("damage", "damage" + Const.getRand(0, 10), Const.getRand(0, 10), {_y: -40 + Const.getRand(0, 50), _x: -40 + Const.getRand(0, 50)});
   }
   function turnBoxToFloor() /*: 10 */
   {
      Helicopter.BOX_ON_THE_FLOOR = false;
      BOX_ON_THE_HELI = false;
      Helicopter.ABBLE_TO_PUSH = false;
      Snd.cage_lower.start();
      if(!Helicopter.IS_BOX_UP)
      {
         gs.TweenLite.to(_root.ceilMc, 1, {_y: _root.ceilMc._y + 150, ease: mx.transitions.easing.Bounce.easeOut, onComplete: this.__MOTION_FINISHED, onUpdate: this.__MOTION_CHANGED, onCompleteParams: [this], onUpdateParams: [this]});
         Helicopter.IS_BOX_MOVING = true;
         _root.simpleLine.p = 0;
         gs.TweenLite.to(_root.simpleLine, 0.4, {p: 5, onComplete: this.__MOTION_FINISHED2});
      }
      if(Helicopter.IS_BOX_UP)
      {
         gs.TweenLite.to(_root.ceilMc, 1, {_y: this._y + 50, ease: mx.transitions.easing.None.easeOut, onComplete: this.__MOTION_FINISHED, onUpdate: this.__MOTION_CHANGED, onCompleteParams: [this], onUpdateParams: [this]});
         Helicopter.IS_BOX_MOVING = true;
      }
   }
   function __MOTION_FINISHED()
   {
      Helicopter.IS_BOX_MOVING = false;
      if(!Helicopter.IS_BOX_UP)
      {
         Helicopter.ABBLE_TO_PUSH = true;
         Helicopter.BOX_ON_THE_FLOOR = true;
         _loc3_ = _root.ceilMc._x - _root.mcBg._x;
         if(_loc3_ >= Const.RESCUE_POINT)
         {
            People.leaveFunkey();
            if(People.checkLeavedFunkey() != -1)
            {
               Helicopter.IS_BOX_UP = !Helicopter.IS_BOX_UP;
               this.turnBoxToFloor();
               Helicopter.BOX_ON_THE_FLOOR = false;
               Helicopter.ABBLE_TO_PUSH = false;
            }
         }
      }
      else
      {
         BOX_ON_THE_HELI = true;
      }
   }
   function __MOTION_FINISHED2()
   {
      Snd.cage_hit_ground.start();
   }
   function __MOTION_CHANGED()
   {
   }
}
