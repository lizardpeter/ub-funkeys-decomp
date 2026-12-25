package com.arkadium.worms.game.utils
{
   import com.arkadium.worms.common.SoundManager;
   import com.arkadium.worms.game.bonuses.CBonus;
   import com.arkadium.worms.game.bonuses.CBonusType;
   import com.arkadium.worms.game.player.GameObjectContainer;
   import com.arkadium.worms.game.player.Player;
   import com.arkadium.worms.game.weapon.data.WeaponType;
   import flash.display.DisplayObject;
   import flash.filters.BitmapFilter;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   
   public class GameEngineUtils
   {
      
      public static const HEALTH_COST:Number = 10;
      
      public static const SHOOTING_COST_HEALTH:Number = 45;
      
      public static const BIG_ROCKET_POWER_RADIUS:Number = 130;
      
      public static const BIG_ROCKET_POWER_HEALT:Number = 100;
      
      public static const LASER_POWER_HEALT:Number = 80;
      
      public static const LASER_POWER_RADIUS:Number = 100;
      
      public static const MINE_POWER_HEALT:Number = 40;
      
      public static const ROCKET_POWER_RADIUS:Number = 70;
      
      public static const ROCKET_POWER_HEALT:Number = 10;
      
      public static const BLACK_HOLE_ROCKET_POWER_RADIUS:Number = 100;
      
      public static const BLACK_HOLE_ROCKET_POWER_HEALT:Number = 40;
      
      public static const KIT_HEALTH:Number = 50;
      
      public static const TIME_BETWEEN_KITS:Number = 40;
      
      public function GameEngineUtils()
      {
         super();
      }
      
      public static function getVacantWeapon(param1:Player) : int
      {
         var _loc4_:Number = NaN;
         var _loc2_:int = -1;
         var _loc3_:int = -1;
         while(_loc2_ == -1)
         {
            _loc4_ = Math.random();
            _loc3_ = int(_loc4_ * 4.9) + 1;
            trace("tempWeapon" + _loc3_);
            trace("rnd" + _loc4_);
            if(_loc3_ == WeaponType.ROCKET)
            {
               return _loc3_;
            }
            if(param1.getAmmoById(_loc3_) > 0)
            {
               param1.subtractAmmoById(_loc3_,1);
               return _loc3_;
            }
            if(param1.getAmmoById(WeaponType.BIG_ROCKET) <= 0 && param1.getAmmoById(WeaponType.BLACK_HOLE) <= 0 && param1.getAmmoById(WeaponType.LASER) <= 0 && param1.getAmmoById(WeaponType.MINE) <= 0)
            {
               return WeaponType.ROCKET;
            }
         }
         return _loc2_;
      }
      
      public static function setActive(param1:Array, param2:Boolean) : *
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            Player(param1[_loc3_].gameObject).active = param2;
            _loc3_++;
         }
      }
      
      public static function setVisibleToObjects(param1:Array, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] is DisplayObject)
            {
               param1[_loc3_].visible = param2;
            }
            if(param1[_loc3_] is GameObjectContainer)
            {
               param1[_loc3_].gameObject.visible = param2;
            }
            _loc3_++;
         }
      }
      
      public static function cutLongWord(param1:TextField) : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(param1.textWidth > param1.width - 10)
         {
            _loc2_ = param1.text;
            _loc2_ += "...";
            param1.text = _loc2_;
            _loc3_ = param1.textWidth;
            _loc4_ = _loc3_;
            while(_loc4_ >= param1.width - 10)
            {
               if(param1.textWidth <= param1.width - 10)
               {
                  break;
               }
               param1.text = param1.text.substring(param1.text.length - 4,0) + "...";
               _loc4_--;
            }
         }
      }
      
      public static function setBonus(param1:Player, param2:CBonus) : *
      {
         var _loc3_:Number = NaN;
         switch(param2.type)
         {
            case CBonusType.AID:
               _loc3_ = param1.health;
               _loc3_ += KIT_HEALTH;
               param1.health = Math.min(_loc3_,100);
               SoundManager.getInstance().playSound("bonus");
               break;
            case CBonusType.BIG_ROCKET_AMMO:
               param1.bigRocketsAmmo += 1;
               SoundManager.getInstance().playSound("bonus");
               break;
            case CBonusType.BLACK_HOLE_AMMO:
               param1.blackHoleAmmo += 1;
               SoundManager.getInstance().playSound("bonus");
               break;
            case CBonusType.EXTRA_MOVE:
               param1.extraMovesBonuses += 1;
               SoundManager.getInstance().playSound("bonus");
               break;
            case CBonusType.MINE_WEAPON:
               param1.health -= MINE_POWER_HEALT;
               param2.gotoAndPlay("explosion");
         }
         trace("Player Have Bonuses :Black hole ammo ",param1.blackHoleAmmo," Rocket Ammo ",param1.bigRocketsAmmo," Extra Moves ",param1.extraMoves);
      }
      
      public static function getGlowFilter(param1:Number = 14, param2:Number = 15597568, param3:Number = 1, param4:Number = 15, param5:Number = 15, param6:Boolean = false, param7:Boolean = false) : BitmapFilter
      {
         var _loc8_:Number = BitmapFilterQuality.HIGH;
         return new GlowFilter(param2,param3,param4,param5,param1,_loc8_,param6,param7);
      }
      
      public static function addDefaultJump(param1:Array, param2:Boolean, param3:Boolean) : *
      {
         var _loc5_:Player = null;
         var _loc4_:int = 0;
         while(_loc4_ < param1.length)
         {
            _loc5_ = Player(param1[_loc4_].gameObject);
            _loc5_.extraMoves = 1;
            _loc4_++;
         }
      }
   }
}

