package com.arkadium.worms.game.bonuses
{
   import flash.display.MovieClip;
   
   public class CBonus extends MovieClip
   {
      
      private var _timeOut:Number;
      
      private var _iId:int = -1;
      
      private var _nType:Number;
      
      private var _mcBody:MovieClip;
      
      private var _bStopRender:Boolean = true;
      
      public function CBonus(param1:Number = 3)
      {
         super();
         _nType = param1;
         switch(_nType)
         {
            case CBonusType.AID:
               _mcBody = new AID();
               break;
            case CBonusType.BIG_ROCKET_AMMO:
               _mcBody = new RocketAmmo();
               break;
            case CBonusType.BLACK_HOLE_AMMO:
               _mcBody = new HoleAmmo();
               break;
            case CBonusType.EXTRA_MOVE:
               _mcBody = new ExtraMove();
               break;
            case CBonusType.MINE_WEAPON:
               _mcBody = new mine();
         }
         addChild(_mcBody);
      }
      
      public function get timeOut() : Number
      {
         return _timeOut;
      }
      
      public function get render() : Boolean
      {
         return _bStopRender;
      }
      
      public function set render(param1:Boolean) : void
      {
         _bStopRender = param1;
      }
      
      public function get body() : MovieClip
      {
         return _mcBody;
      }
      
      public function set timeOut(param1:Number) : void
      {
         _timeOut = param1;
      }
      
      public function set id(param1:int) : void
      {
         _iId = param1;
      }
      
      public function get type() : Number
      {
         return _nType;
      }
      
      public function get id() : int
      {
         return _iId;
      }
   }
}

