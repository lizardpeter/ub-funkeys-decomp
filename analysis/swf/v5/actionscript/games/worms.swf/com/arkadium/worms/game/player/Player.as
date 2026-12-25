package com.arkadium.worms.game.player
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.ProjectEvent;
   import com.arkadium.worms.common.SoundManager;
   import com.arkadium.worms.game.data.UserType;
   import com.arkadium.worms.game.manager.ConnectionManager;
   import com.arkadium.worms.game.player.body.HealthBar;
   import com.arkadium.worms.game.player.body.PlayerBody;
   import com.arkadium.worms.game.player.body.WeaponMenu;
   import com.arkadium.worms.game.player.events.MenuEvent;
   import com.arkadium.worms.game.player.events.PlayerEvent;
   import com.arkadium.worms.game.utils.GeomMath;
   import com.arkadium.worms.game.weapon.data.WeaponType;
   import external.caurina.transitions.Tweener;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol226")]
   public class Player extends MovieClip
   {
      
      public static var DIRECTION_RIGHT:String = "right";
      
      public static var DIRECTION_LEFT:String = "left";
      
      private var _iWeaponType:int = -1;
      
      protected var _nStartX:Number = 0;
      
      protected var _nStartY:Number = 0;
      
      private var _mcSubBody:MovieClip;
      
      private var _nMaxPower:Number = 120;
      
      private var _iExtraMoves:int = 1;
      
      protected var _nAngle:Number = 0;
      
      private var _cPath:Shape;
      
      private const MAX_LENGTH:Number = 100;
      
      private var _iRocketsAmmo:int = 0;
      
      private var _iType:int;
      
      private var _iExtraMovesBonuses:int = 0;
      
      private var _smcGun:MovieClip;
      
      private var _sOrient:String = "left";
      
      protected var _nTime:Number = 0;
      
      protected var _nPower:Number = 0;
      
      public var _cMenuWeapon:WeaponMenu;
      
      public var _mcArms:MovieClip;
      
      public var _cPathGet:Sprite;
      
      private var _iLaserAmmo:int = 4;
      
      private var _aCurvePoints:Array;
      
      public var _cHealthBar:HealthBar;
      
      public var _smcWheels:MovieClip;
      
      private var _iMinesAmmo:int = 4;
      
      private var _cBody:PlayerBody;
      
      private var _id:int = -1;
      
      private var _iHoleAmmo:int = 0;
      
      private var _bMenuState:Boolean;
      
      public var _mcTower:MovieClip;
      
      private var _nMinPower:Number = 2;
      
      private var _mcGrandFa:*;
      
      private var _iBigRocketsAmmo:int = 2;
      
      public function Player()
      {
         addFrameScript(5,frame6,16,frame17);
         super();
         if(stage)
         {
            init();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,init);
         }
      }
      
      public function get maxPower() : Number
      {
         return _nMaxPower;
      }
      
      public function set maxPower(param1:Number) : void
      {
         _nMaxPower = param1;
      }
      
      private function changeVisibleState(param1:int) : void
      {
         switch(param1)
         {
            case UserType.USER:
               _mcArms.gotoAndStop("player");
               _smcWheels.gotoAndStop("player");
               _smcGun.gotoAndStop("player");
               _mcSubBody.gotoAndStop("player");
               break;
            case UserType.ENEMY:
               _mcArms.gotoAndStop("enemy");
               _smcWheels.gotoAndStop("enemy");
               _smcGun.gotoAndStop("enemy");
               _mcSubBody.gotoAndStop("enemy");
         }
      }
      
      public function set power(param1:Number) : void
      {
         _nPower = param1;
      }
      
      public function set active(param1:Boolean) : void
      {
         if(param1)
         {
            _cPathGet.visible = false;
            _cBody.addEventListener(MouseEvent.CLICK,onMenuOpen);
         }
         else
         {
            _cBody.removeEventListener(MouseEvent.CLICK,onMenuOpen);
         }
      }
      
      public function onStopDrawPathOutOfSreen(param1:MouseEvent) : void
      {
         _mcGrandFa.removeEventListener(MouseEvent.MOUSE_UP,onStopDrawPath);
         _mcGrandFa.removeEventListener(MouseEvent.ROLL_OUT,onStopDrawPathOutOfSreen);
         _mcGrandFa.removeEventListener(MouseEvent.MOUSE_MOVE,onDrawPath);
         _cPath.visible = false;
         _cPath.graphics.clear();
         _cPathGet.x = _cBody.x;
         _cPathGet.y = _cBody.y;
         mouseEnabled = mouseChildren = true;
      }
      
      private function init(param1:Event = null) : void
      {
         stop();
         _mcGrandFa = parent.parent;
         _smcWheels.stop();
         _smcGun = _mcTower._smcGun;
         _smcGun.stop();
         _cBody = _mcTower._cBody;
         _mcSubBody = _cBody._smcSubBody;
         removeEventListener(Event.ADDED_TO_STAGE,init);
         _cBody.buttonMode = true;
         _cMenuWeapon.init();
         _cMenuWeapon.visible = false;
         _cMenuWeapon.addEventListener(MenuEvent.WEAPON_SELECTED,onWeaponSelect);
         _cPath = new Shape();
         _cPath.x = _cBody.x;
         _cPath.y = _cBody.y;
         addChildAt(_cPath,0);
         _nPower = 0;
         _nAngle = 0;
         _cPathGet.buttonMode = true;
         _cPathGet.visible = false;
         _bMenuState = false;
      }
      
      public function manualPush(param1:Number, param2:Number, param3:int = 1) : void
      {
         _nAngle = param1;
         _nPower = param2;
         dispatchEvent(new PlayerEvent(PlayerEvent.PUSH_BULLET,{
            "weapon":param3,
            "angle":_nAngle,
            "power":_nPower,
            "type":_iType
         }));
      }
      
      public function get id() : int
      {
         return _id;
      }
      
      public function get power() : Number
      {
         return _nPower;
      }
      
      public function get extraMovesBonuses() : int
      {
         return _iExtraMovesBonuses;
      }
      
      private function onStopDrawPath(param1:MouseEvent) : void
      {
         trace("stop draw Path");
         mouseEnabled = mouseChildren = true;
         _cPathGet.removeEventListener(MouseEvent.MOUSE_DOWN,onStartDrawPath);
         _mcGrandFa.removeEventListener(MouseEvent.MOUSE_MOVE,onDrawPath);
         _mcGrandFa.removeEventListener(MouseEvent.MOUSE_UP,onStopDrawPath);
         _cBody.addEventListener(MouseEvent.CLICK,onMenuOpen);
         _cPathGet.alpha = 0;
         if(_iWeaponType != WeaponType.JUMP)
         {
            _cBody.viewState = PlayerBody.SHOOT;
         }
         else
         {
            gotoAndPlay("prejump");
            _mcTower.gotoAndPlay("prejump");
            removeEventListener(Event.ENTER_FRAME,onCheckPreJump);
         }
         dispatchEvent(new PlayerEvent(PlayerEvent.PUSH_BULLET,{
            "weapon":_iWeaponType,
            "angle":_nAngle,
            "power":_nPower,
            "type":_iType
         }));
         _cPath.graphics.clear();
      }
      
      public function set extraMoves(param1:int) : void
      {
         _iExtraMoves = param1;
         _cMenuWeapon.ammoExtraMoves = _iExtraMoves;
      }
      
      public function jump() : void
      {
         gotoAndPlay("prejump");
         _mcTower.gotoAndPlay("prejump");
      }
      
      private function onCheckOpened(param1:Event) : void
      {
         if(_cMenuWeapon.currentLabel == "close")
         {
            _cMenuWeapon.stop();
            _cMenuWeapon.lock(false);
            _cMenuWeapon.removeEventListener(Event.ENTER_FRAME,onCheckOpened);
         }
      }
      
      private function onCheckClosed(param1:Event) : void
      {
         if(_cMenuWeapon.currentLabel == "end")
         {
            _cMenuWeapon.stop();
            _cMenuWeapon.removeEventListener(Event.ENTER_FRAME,onCheckClosed);
            onCloseMenu(null);
         }
      }
      
      public function get startX() : Number
      {
         return _nStartX;
      }
      
      public function get startY() : Number
      {
         return _nStartY;
      }
      
      public function get laserAmmo() : int
      {
         return _iLaserAmmo;
      }
      
      public function get type() : int
      {
         return _iType;
      }
      
      public function set id(param1:int) : void
      {
         _id = param1;
      }
      
      private function onInitDrawPath() : void
      {
         _cPathGet.addEventListener(MouseEvent.MOUSE_DOWN,onStartDrawPath);
         dispatchEvent(new PlayerEvent(PlayerEvent.PRE_PUSH_BULLET,{
            "weapon":_iWeaponType,
            "angle":_nAngle,
            "power":_nPower
         }));
      }
      
      public function set extraMovesBonuses(param1:int) : void
      {
         _iExtraMovesBonuses = param1;
      }
      
      public function get minHealth() : Number
      {
         return _cHealthBar.minHealth;
      }
      
      internal function frame17() : *
      {
         stop();
      }
      
      private function onMenuOpen(param1:MouseEvent) : void
      {
         SoundManager.getInstance().playSound("click_tank");
         trace("OPEN MENU-->>>");
         _cMenuWeapon.ammoExtraMoves = _iExtraMoves;
         _cMenuWeapon.ammoExtraBonuses = _iExtraMovesBonuses;
         _cMenuWeapon.ammoBigRockets = _iBigRocketsAmmo;
         _cMenuWeapon.ammoBlackHole = _iHoleAmmo;
         _cMenuWeapon.ammoLaser = _iLaserAmmo;
         _cMenuWeapon.ammoMines = _iMinesAmmo;
         _iWeaponType = -1;
         _cMenuWeapon.visible = true;
         _bMenuState = true;
         _cMenuWeapon.gotoAndPlay("open");
         _cMenuWeapon.addEventListener(Event.ENTER_FRAME,onCheckOpened);
         dispatchEvent(new PlayerEvent(PlayerEvent.MENU_OPEN,{"id":_id}));
      }
      
      private function onCloseMenu(param1:MenuEvent) : void
      {
         _cMenuWeapon.visible = false;
         _bMenuState = false;
         if(_iWeaponType != -1 && _iWeaponType != WeaponType.LASER)
         {
            _cPathGet.alpha = 0;
            _cPathGet.x = _cBody.x;
            _cPathGet.y = _cBody.y;
            _cPathGet.scaleX = _cPathGet.scaleY = 0;
            _cPathGet.visible = true;
            Tweener.removeTweens(_cPathGet);
            Tweener.addTween(_cPathGet,{
               "alpha":1,
               "scaleX":1,
               "scaleY":1,
               "time":0.1,
               "transition":"easeInBounce",
               "onComplete":onInitDrawPath
            });
         }
         else
         {
            _cPathGet.visible = false;
         }
      }
      
      public function get health() : Number
      {
         return _cHealthBar.health;
      }
      
      internal function frame6() : *
      {
         stop();
      }
      
      public function set startY(param1:Number) : void
      {
         y = _nStartY = param1;
         _nTime = 0;
      }
      
      public function set laserAmmo(param1:int) : void
      {
         _iLaserAmmo = param1;
      }
      
      private function onStartDrawPath(param1:MouseEvent) : void
      {
         _cPath.visible = true;
         if(_iWeaponType == WeaponType.JUMP)
         {
            gotoAndPlay("jump");
            _mcTower.gotoAndPlay("jump");
            addEventListener(Event.ENTER_FRAME,onCheckPreJump);
         }
         _cBody.removeEventListener(MouseEvent.CLICK,onMenuOpen);
         _mcGrandFa.addEventListener(MouseEvent.MOUSE_MOVE,onDrawPath);
         _mcGrandFa.addEventListener(MouseEvent.ROLL_OUT,onStopDrawPathOutOfSreen);
         _mcGrandFa.addEventListener(MouseEvent.MOUSE_UP,onStopDrawPath);
      }
      
      public function get minesAmmo() : int
      {
         return _iMinesAmmo;
      }
      
      public function get weaponType() : int
      {
         return _iWeaponType;
      }
      
      public function closeMenu() : void
      {
         if(_bMenuState)
         {
            _cMenuWeapon.removeEventListener(Event.ENTER_FRAME,onCheckOpened);
            _cMenuWeapon.addEventListener(Event.ENTER_FRAME,onCheckClosed);
            _cMenuWeapon.gotoAndPlay("close");
            _cMenuWeapon.lock(true);
         }
         _iWeaponType = -1;
         _cPathGet.visible = false;
      }
      
      public function set startX(param1:Number) : void
      {
         x = _nStartX = param1;
         _nTime = 0;
      }
      
      public function get bigRocketsAmmo() : int
      {
         return _iBigRocketsAmmo;
      }
      
      public function set type(param1:int) : void
      {
         _iType = param1;
         changeVisibleState(_iType);
      }
      
      public function getAmmoById(param1:int) : int
      {
         switch(param1)
         {
            case WeaponType.ROCKET:
               return 100;
            case WeaponType.BIG_ROCKET:
               return _iBigRocketsAmmo;
            case WeaponType.BLACK_HOLE:
               return _iHoleAmmo;
            case WeaponType.MINE:
               return _iMinesAmmo;
            case WeaponType.LASER:
               return _iLaserAmmo;
            default:
               return 0;
         }
      }
      
      public function turretTurn(param1:String) : void
      {
         if(_sOrient == param1)
         {
            return;
         }
         _mcTower.scaleX *= -1;
         if(param1 == DIRECTION_RIGHT)
         {
            _mcTower.x = -8;
         }
         if(param1 == DIRECTION_LEFT)
         {
            _mcTower.x = 0;
         }
         _sOrient = param1;
      }
      
      private function onDrawPath(param1:MouseEvent) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         if(param1.stageX - parent.x < x)
         {
            turretTurn(DIRECTION_RIGHT);
         }
         if(param1.stageX - parent.x > x)
         {
            turretTurn(DIRECTION_LEFT);
         }
         var _loc2_:Number = Math.sqrt(Math.pow(_cPath.mouseY,2) + Math.pow(_cPath.mouseX,2));
         _nPower = Math.max(_nMinPower,Math.min(MAX_LENGTH,_loc2_) / MAX_LENGTH * _nMaxPower);
         _nAngle = Math.atan2(-_cPath.mouseY,-_cPath.mouseX);
         var _loc3_:Graphics = _cPath.graphics;
         _loc3_.clear();
         _loc3_.lineStyle(2,16777215,0.5);
         _loc3_.moveTo(0,0);
         _aCurvePoints = [];
         _aCurvePoints.push({
            "x":0,
            "y":0
         });
         var _loc4_:Number = 0;
         while(_loc4_ < 3)
         {
            _loc5_ = _nPower * _loc4_ * Math.cos(_nAngle);
            _loc6_ = _nPower * _loc4_ * Math.sin(_nAngle) + 10 * _loc4_ * _loc4_ / 2;
            _loc3_.lineTo(_loc5_,_loc6_);
            _aCurvePoints.push({
               "x":_loc5_,
               "y":_loc6_
            });
            _loc4_ += 0.5;
         }
         _cPathGet.x = _cBody.x - _nPower * Math.cos(_nAngle);
         _cPathGet.y = _cBody.y - _nPower * Math.sin(_nAngle);
         ConnectionManager.getInstance().dispatchEvent(new ProjectEvent(ProjectEvent.DRAW_PATH,{
            "curvePoints":_aCurvePoints,
            "startX":x,
            "startY":y
         }));
         param1.updateAfterEvent();
      }
      
      public function get extraMoves() : int
      {
         return _iExtraMoves;
      }
      
      public function endFly() : *
      {
         gotoAndPlay("enemyfly");
         _mcTower.gotoAndPlay("enemyfly");
      }
      
      public function set blackHoleAmmo(param1:int) : void
      {
         _iHoleAmmo = param1;
         _cMenuWeapon.ammoBlackHole = _iHoleAmmo;
      }
      
      public function set minHealth(param1:Number) : void
      {
         _cHealthBar.minHealth = param1;
      }
      
      public function set angle(param1:Number) : void
      {
         _nAngle = param1 * GeomMath.RADIAN;
      }
      
      public function get body() : PlayerBody
      {
         return _cBody;
      }
      
      public function set minPower(param1:Number) : void
      {
         _nMinPower = param1;
      }
      
      private function onWeaponSelect(param1:MenuEvent) : void
      {
         _cPathGet.visible = true;
         _iWeaponType = param1.weapon;
         if(_iWeaponType == WeaponType.JUMP)
         {
            if(_iExtraMoves > 0)
            {
               var _loc3_:int = int(_iExtraMoves - 1);
               _iExtraMoves = _loc3_;
            }
            else
            {
               _loc3_ = int(_iExtraMovesBonuses - 1);
               _iExtraMovesBonuses = _loc3_;
            }
         }
         if(_iWeaponType == WeaponType.BIG_ROCKET)
         {
            _loc3_ = int(_iBigRocketsAmmo - 1);
            _iBigRocketsAmmo = _loc3_;
         }
         if(_iWeaponType == WeaponType.BLACK_HOLE)
         {
            _loc3_ = int(_iHoleAmmo - 1);
            _iHoleAmmo = _loc3_;
         }
         if(_iWeaponType == WeaponType.LASER)
         {
            _loc3_ = int(_iLaserAmmo - 1);
            _iLaserAmmo = _loc3_;
            EventManager.getInstance().dispatchEvent(new PlayerEvent(PlayerEvent.START_SELECT_PREY,{
               "weapon":_iWeaponType,
               "angle":0,
               "power":0,
               "type":_iType
            }));
            _cBody.removeEventListener(MouseEvent.CLICK,onMenuOpen);
         }
         if(_iWeaponType == WeaponType.MINE)
         {
            _loc3_ = int(_iMinesAmmo - 1);
            _iMinesAmmo = _loc3_;
         }
         _cMenuWeapon.addEventListener(Event.ENTER_FRAME,onCheckClosed);
      }
      
      public function get curvePoints() : Array
      {
         return _aCurvePoints;
      }
      
      public function set maxHealth(param1:Number) : void
      {
         _cHealthBar.maxHealth = param1;
      }
      
      public function set health(param1:Number) : void
      {
         _cHealthBar.health = param1;
      }
      
      private function onCheckPreJump(param1:Event) : void
      {
         if(currentLabel == "prejump")
         {
            stop();
            _mcTower.stop();
            removeEventListener(Event.ENTER_FRAME,onCheckPreJump);
         }
      }
      
      public function update() : void
      {
         _nTime += 0.25;
         x = _nStartX + _nPower * _nTime * Math.cos(_nAngle);
         y = _nStartY + _nPower * _nTime * Math.sin(_nAngle) + 10 * _nTime * _nTime / 2;
      }
      
      public function get blackHoleAmmo() : int
      {
         return _iHoleAmmo;
      }
      
      public function get angle() : Number
      {
         return _nAngle;
      }
      
      public function set minesAmmo(param1:int) : void
      {
         _iMinesAmmo = param1;
      }
      
      public function set bigRocketsAmmo(param1:int) : void
      {
         _iBigRocketsAmmo = param1;
         _cMenuWeapon.ammoBigRockets = _iBigRocketsAmmo;
      }
      
      public function get maxHealth() : Number
      {
         return _cHealthBar.maxHealth;
      }
      
      public function get minPower() : Number
      {
         return _nMinPower;
      }
      
      public function set weaponType(param1:int) : *
      {
         _iWeaponType = param1;
      }
      
      public function subtractAmmoById(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case WeaponType.ROCKET:
               return;
            case WeaponType.BIG_ROCKET:
               _iBigRocketsAmmo -= param2;
               return;
            case WeaponType.BLACK_HOLE:
               _iHoleAmmo -= param2;
               return;
            case WeaponType.MINE:
               _iMinesAmmo -= param2;
               return;
            case WeaponType.LASER:
               _iLaserAmmo -= param2;
               return;
            default:
               return;
         }
      }
   }
}

