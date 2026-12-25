package com.arkadium.worms.game.weapon
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.ProjectEvent;
   import com.arkadium.worms.game.data.GameMode;
   import com.arkadium.worms.game.data.GameSettings;
   import com.arkadium.worms.game.data.UserType;
   import com.arkadium.worms.game.display.ExtMovieClip;
   import com.arkadium.worms.game.utils.GeomMath;
   import com.arkadium.worms.game.weapon.data.WeaponType;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol155")]
   public class Bullet extends ExtMovieClip
   {
      
      protected var _nStartX:Number = 0;
      
      protected var _nStartY:Number = 0;
      
      public var _mcBlackHoleExplosion:MovieClip;
      
      public var _cExplosion:MovieClip;
      
      private var _bVisibla:Boolean = true;
      
      public var _mcBigRocketExplosion:MovieClip;
      
      protected var _nAngle:Number = 0;
      
      public var _mcBlueExplosion:MovieClip;
      
      public var _mcBlackHole:MovieClip;
      
      private var _nWormOwner:int;
      
      private var _id:int = 0;
      
      private var _iType:int;
      
      public var _mcRockExplode:MovieClip;
      
      private var _cBodyBullet:MovieClip;
      
      protected var _nPower:Number = 0;
      
      protected var _nTime:Number = 0;
      
      private var _bFirstPointUsed:int;
      
      public function Bullet()
      {
         super();
         addFrameScript(0,frame1);
         gotoAndStop(3);
         _cExplosion.stop();
         _mcRockExplode.stop();
         _mcBlueExplosion.stop();
         _mcBigRocketExplosion.stop();
         _mcBlackHoleExplosion.stop();
         visible = true;
         _bVisibla = true;
         _bFirstPointUsed = 20;
      }
      
      public function get power() : Number
      {
         return _nPower;
      }
      
      public function explosion(param1:int = 0, param2:String = "red") : void
      {
         var _loc3_:MovieClip = null;
         _bFirstPointUsed = 40;
         switch(param1)
         {
            case 0:
               if(_id == WeaponType.ROCKET)
               {
                  _loc3_ = _cExplosion;
               }
               if(_id == WeaponType.BIG_ROCKET)
               {
                  _loc3_ = _mcBigRocketExplosion;
               }
               if(_id == WeaponType.BLACK_HOLE)
               {
                  _loc3_ = _mcBlackHoleExplosion;
               }
               if(_id == WeaponType.LASER)
               {
                  _loc3_ = _cExplosion;
               }
               if(_id == WeaponType.MINE)
               {
                  _loc3_ = _cExplosion;
               }
               break;
            case 1:
               if(_id == WeaponType.ROCKET || _id == WeaponType.BIG_ROCKET || _id == WeaponType.MINE || _id == WeaponType.LASER)
               {
                  if(param2 == "blue")
                  {
                     _loc3_ = _mcBlueExplosion;
                  }
                  if(param2 == "red")
                  {
                     _loc3_ = _mcRockExplode;
                  }
               }
               else if(_id == WeaponType.BLACK_HOLE)
               {
                  _loc3_ = _mcBlackHole;
               }
         }
         _loc3_.addEventListener(Event.ENTER_FRAME,onEnter,false,0,true);
         _cBodyBullet.visible = false;
         rotation = 0;
         _loc3_.gotoAndPlay(2);
      }
      
      public function set power(param1:Number) : void
      {
         _nPower = param1;
      }
      
      public function get id() : int
      {
         return _id;
      }
      
      public function set angle(param1:Number) : void
      {
         rotation = param1;
         _nAngle = param1 * GeomMath.RADIAN;
      }
      
      public function set id(param1:int) : void
      {
         _id = param1;
         if(Boolean(_cBodyBullet) && contains(_cBodyBullet))
         {
            removeChild(_cBodyBullet);
         }
         _cBodyBullet = null;
         switch(_id)
         {
            case WeaponType.ROCKET:
               _cBodyBullet = new rocket();
               break;
            case WeaponType.BLACK_HOLE:
               _cBodyBullet = new blackHole();
               break;
            case WeaponType.BIG_ROCKET:
               _cBodyBullet = new bigRocket();
               break;
            case WeaponType.MINE:
               _cBodyBullet = new mine();
               break;
            case WeaponType.LASER:
               _cBodyBullet = new laser();
         }
         if(_cBodyBullet)
         {
            addChild(_cBodyBullet);
         }
      }
      
      public function get startY() : Number
      {
         return _nStartY;
      }
      
      private function onEnter(param1:Event) : void
      {
         if(MovieClip(param1.currentTarget).currentLabel == "end")
         {
            MovieClip(param1.currentTarget).removeEventListener(Event.ENTER_FRAME,onEnter);
            _cBodyBullet.visible = true;
            visible = false;
            _bVisibla = false;
            EventManager.getInstance().dispatchEvent(new ProjectEvent("EXPLOSION_ENDS"));
         }
      }
      
      public function get startX() : Number
      {
         return _nStartX;
      }
      
      public function showBody(param1:Boolean) : void
      {
         _cBodyBullet.visible = param1;
      }
      
      public function clearMe() : void
      {
         if(_cExplosion.hasEventListener(Event.ENTER_FRAME))
         {
            _cExplosion.removeEventListener(Event.ENTER_FRAME,onEnter);
         }
         if(_mcBigRocketExplosion.hasEventListener(Event.ENTER_FRAME))
         {
            _mcBigRocketExplosion.removeEventListener(Event.ENTER_FRAME,onEnter);
         }
         if(_mcBlackHoleExplosion.hasEventListener(Event.ENTER_FRAME))
         {
            _mcBlackHoleExplosion.removeEventListener(Event.ENTER_FRAME,onEnter);
         }
         if(_mcRockExplode.hasEventListener(Event.ENTER_FRAME))
         {
            _cExplosion.removeEventListener(Event.ENTER_FRAME,onEnter);
         }
         if(_mcBlackHole.hasEventListener(Event.ENTER_FRAME))
         {
            _cExplosion.removeEventListener(Event.ENTER_FRAME,onEnter);
         }
         _cExplosion.stop();
         _mcBlackHole.stop();
         _mcRockExplode.stop();
      }
      
      public function update() : void
      {
         if(_bFirstPointUsed <= 0)
         {
            _nWormOwner = -1;
            _bFirstPointUsed = 40;
         }
         else
         {
            var _loc6_:int = int(_bFirstPointUsed - 1);
            _bFirstPointUsed = _loc6_;
         }
         var _loc1_:Number = _nPower;
         _nTime += 0.1;
         var _loc2_:Number = _nStartX + _loc1_ * _nTime * Math.cos(_nAngle);
         var _loc3_:Number = _nStartY + _loc1_ * _nTime * Math.sin(_nAngle) + 10 * _nTime * _nTime / 2;
         var _loc4_:Number = Math.atan2(_loc3_ - y,_loc2_ - x) * 180 / Math.PI + 90;
         rotation = _loc4_;
         x = _loc2_;
         y = _loc3_;
      }
      
      public function set userType(param1:int) : void
      {
         _iType = param1;
         if(_iType == UserType.ENEMY)
         {
            if(GameSettings.mode == GameMode.SINGLE)
            {
               _cBodyBullet.gotoAndStop("enemy");
            }
            else
            {
               _cBodyBullet.gotoAndStop("user");
            }
         }
         if(_iType == UserType.USER)
         {
            if(GameSettings.mode == GameMode.SINGLE)
            {
               _cBodyBullet.gotoAndStop("user");
            }
            else
            {
               _cBodyBullet.gotoAndStop("enemy");
            }
         }
      }
      
      public function get angle() : Number
      {
         return _nAngle;
      }
      
      public function set wormOwner(param1:int) : void
      {
         _nWormOwner = param1;
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      public function get wormOwner() : int
      {
         return _nWormOwner;
      }
      
      public function set startX(param1:Number) : void
      {
         x = _nStartX = param1;
         _nTime = 0.1;
      }
      
      public function get visibla() : Boolean
      {
         return _bVisibla;
      }
      
      public function set startY(param1:Number) : void
      {
         y = _nStartY = param1;
         _nTime = 0.1;
      }
   }
}

