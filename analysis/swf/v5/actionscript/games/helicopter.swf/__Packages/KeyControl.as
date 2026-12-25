class KeyControl
{
   var HELI;
   var mc;
   static var MOVE_X;
   static var MOVE_Y;
   var keyListener = new Object();
   static var STEP_UP = 80;
   static var STEP_DOWN = 80;
   var xTween = null;
   var yTween = null;
   var isKeyPressed = false;
   function KeyControl()
   {
      MOVE_X = 4;
      MOVE_Y = 6;
      this.mc = _root.helicopter;
      this.HELI = _root.helicopter;
      this.startup();
      _root.holder.onEnterFrame = MyDelegate.create(this,this.keyCapture);
      Key.addListener(this.keyListener);
   }
   function keyCapture()
   {
      if(!Const.GAME_START)
      {
         return undefined;
      }
      if(!Helicopter.BOX_ON_THE_FLOOR)
      {
         MOVE_X = 4;
         MOVE_Y = 6;
      }
      else
      {
         MOVE_X = 1;
         MOVE_Y = 4;
      }
      if(Key.isDown(39))
      {
         this.HELI._xscale = -100;
         this.HELI._rotation = 15;
         if(_root.mcBg._x >= Const.maxX)
         {
            this.HELI._x += MOVE_X;
         }
      }
      else
      {
         this.HELI._rotation = 0;
      }
      if(Key.isDown(37))
      {
         this.HELI._xscale = 100;
         this.HELI._rotation = -15;
         if(_root.mcBg._x <= Const.minX)
         {
            this.HELI._x -= MOVE_X;
         }
      }
      else if(!Key.isDown(39))
      {
         this.HELI._rotation = 0;
      }
      if(Key.isDown(38))
      {
         if(this.mc._y >= Const.maxY)
         {
            this.HELI._y -= MOVE_Y;
         }
      }
      if(Key.isDown(40))
      {
         if(this.mc._y <= Const.minY)
         {
            this.HELI._y += MOVE_Y;
         }
      }
      arrangeBackgroundByHelicopter2();
   }
   function __KeyDown()
   {
      if(!Const.GAME_START)
      {
         return undefined;
      }
      switch(Key.getCode())
      {
         case 32:
         case 90:
            _root.helicopter.lightMc.gotoAndPlay(1);
         default:
            return;
      }
   }
   function __KeyUp()
   {
      if(!Const.GAME_START)
      {
         return undefined;
      }
      _root.helicopter.lightMc._y = _root.helicopter.lightMc._Y_;
      _root.helicopter.trixie._rotation = 0;
      var _loc3_;
      switch(Key.getCode())
      {
         case 38:
            this.yTween.stop();
            this.isKeyPressed = false;
            break;
         case 40:
            this.yTween.stop();
            this.isKeyPressed = false;
            break;
         case 37:
            this.xTween.stop();
            this.isKeyPressed = false;
            break;
         case 39:
            this.xTween.stop();
            this.isKeyPressed = false;
            break;
         case 32:
            Helicopter.IS_BOX_UP = !Helicopter.IS_BOX_UP;
            _root.helicopter.turnBoxToFloor();
            break;
         case 90:
            Snd.laserBeam.start(0);
            _loc3_ = Const.getRand(2000,5000);
            if(_root.mcBg["beam" + _loc3_] == undefined)
            {
               if(Const.NUM_POINTS > 0)
               {
                  Const.setScore(-1);
                  _root.mcBg.attachMovie("beam","beam" + _loc3_,500 + _loc3_,{_xscale:_root.helicopter._xscale,_x:- _root.mcBg._x + _root.helicopter._x,_y:_root.helicopter._y + Math.abs(_root.helicopter._rotation) + 10});
               }
            }
         default:
            return;
      }
   }
   function startup()
   {
      this.keyListener.onKeyDown = this.__KeyDown;
      this.keyListener.onKeyUp = this.__KeyUp;
   }
   static function checkEndLevel()
   {
      var _loc2_ = 0;
      while(_loc2_ < Const.ARR_PEOPLES.length)
      {
         if(Const.ARR_PEOPLES[_loc2_]._x < Const.RESCUE_POINT + 200)
         {
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(Const.NUM_ROUND != 5)
      {
         Snd.levelComplete.start();
         Main.stopGame();
         _root.newRound.gotoAndPlay(2);
      }
      else
      {
         Main.gameOver();
      }
   }
   static function arrangeClips()
   {
      _root.helicopter._x = 150 - _root.mcBg._x / 5;
   }
   static function arrangeBackgroundByHelicopter()
   {
      _root.mcBg._x = _root.helicopter._x * 2 - 700;
   }
   static function arrangeBackgroundByHelicopter2()
   {
      _root.mcBg._x = 700 - _root.helicopter._x * 5.4;
   }
   function stopTween()
   {
      this.xTween.stop();
      this.yTween.stop();
   }
}
