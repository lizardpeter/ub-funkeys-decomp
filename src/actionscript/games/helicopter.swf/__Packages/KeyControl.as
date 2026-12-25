class KeyControl
{
   var keyListener = new Object();
   static var STEP_UP = 80;
   static var STEP_DOWN = 80;
   var xTween = null;
   var yTween = null;
   var isKeyPressed = false;
   function KeyControl()
   {
      KeyControl.MOVE_X = 4;
      KeyControl.MOVE_Y = 6;
      this.mc = _root.helicopter;
      this.HELI = _root.helicopter;
      this.startup();
      _root.holder.onEnterFrame = MyDelegate.create(this, this.keyCapture);
      Key.addListener(this.keyListener);
   }
   function keyCapture()
   {
      if(!Const.GAME_START)
      {
         return;
      }
      if(!Helicopter.BOX_ON_THE_FLOOR)
      {
         KeyControl.MOVE_X = 4;
         KeyControl.MOVE_Y = 6;
      }
      else
      {
         KeyControl.MOVE_X = 1;
         KeyControl.MOVE_Y = 4;
      }
      if(Key.isDown(39))
      {
         this.HELI._xscale = -100;
         this.HELI._rotation = 15;
         if(_root.mcBg._x >= Const.maxX)
         {
            this.HELI._x += KeyControl.MOVE_X;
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
            this.HELI._x -= KeyControl.MOVE_X;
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
            this.HELI._y -= KeyControl.MOVE_Y;
         }
      }
      if(Key.isDown(40))
      {
         if(this.mc._y <= Const.minY)
         {
            this.HELI._y += KeyControl.MOVE_Y;
         }
      }
      KeyControl.arrangeBackgroundByHelicopter2();
   }
   function __KeyDown()
   {
      if(!Const.GAME_START)
      {
         return;
      }
      switch(Key.getCode())
      {
         case 32:
            break;
         case 90:
            _root.helicopter.lightMc.gotoAndPlay(1);
            break;
      }
   }
   function __KeyUp() /*: 7 */
   {
      if(!Const.GAME_START)
      {
         return;
      }
      _root.helicopter.lightMc._y = _root.helicopter.lightMc._Y_;
      _root.helicopter.trixie._rotation = 0;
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
            _loc3_ = Const.getRand(2000, 5000);
            if(_root.mcBg["beam" + _loc3_] == undefined)
            {
               if(Const.NUM_POINTS > 0)
               {
                  Const.setScore(-1);
                  _root.mcBg.attachMovie("beam", "beam" + _loc3_, 500 + _loc3_, {_xscale: _root.helicopter._xscale, _x: -_root.mcBg._x + _root.helicopter._x, _y: _root.helicopter._y + Math.abs(_root.helicopter._rotation) + 10});
               }
            }
            break;
      }
   }
   function startup()
   {
      this.keyListener.onKeyDown = this.__KeyDown;
      this.keyListener.onKeyUp = this.__KeyUp;
   }
   static function checkEndLevel()
   {
      for(var _loc2_ = 0; _loc2_ < Const.ARR_PEOPLES.length; _loc2_++)
      {
         if(Const.ARR_PEOPLES[_loc2_]._x < Const.RESCUE_POINT + 200)
         {
            return;
         }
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
