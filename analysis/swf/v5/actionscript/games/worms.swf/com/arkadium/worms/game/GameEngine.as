package com.arkadium.worms.game
{
   import com.arkadium.worms.common.EventManager;
   import com.arkadium.worms.common.ProjectEvent;
   import com.arkadium.worms.common.SoundManager;
   import com.arkadium.worms.game.bonuses.CBonus;
   import com.arkadium.worms.game.bonuses.CBonusType;
   import com.arkadium.worms.game.data.GameMode;
   import com.arkadium.worms.game.data.GameSettings;
   import com.arkadium.worms.game.data.UserType;
   import com.arkadium.worms.game.manager.ConnectionManager;
   import com.arkadium.worms.game.player.GameObjectContainer;
   import com.arkadium.worms.game.player.Player;
   import com.arkadium.worms.game.player.events.PlayerEvent;
   import com.arkadium.worms.game.ui.CPreySelector;
   import com.arkadium.worms.game.ui.CTimer;
   import com.arkadium.worms.game.ui.UserBar;
   import com.arkadium.worms.game.ui.events.MapEvent;
   import com.arkadium.worms.game.ui.minimap.MiniMap;
   import com.arkadium.worms.game.utils.CTimeout;
   import com.arkadium.worms.game.utils.Collision;
   import com.arkadium.worms.game.utils.GameEngineUtils;
   import com.arkadium.worms.game.utils.GeomMath;
   import com.arkadium.worms.game.utils.MathUtils;
   import com.arkadium.worms.game.utils.SWFLibrary;
   import com.arkadium.worms.game.utils.UtilsFly;
   import com.arkadium.worms.game.weapon.Bullet;
   import com.arkadium.worms.game.weapon.data.WeaponType;
   import com.arkadium.worms.game.world.ControlPanel;
   import com.arkadium.worms.game.world.WorldBaseItem;
   import external.caurina.transitions.Tweener;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLLoader;
   import flash.ui.Keyboard;
   import flash.utils.Dictionary;
   import lib.CLogger;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol288")]
   public class GameEngine extends MovieClip
   {
      
      private var _cViewPanelControl:ControlPanel;
      
      private var _levelIsOver:Boolean;
      
      private var _cBullet:Bullet;
      
      private var messWindow:MovieClip;
      
      private var _aGround:Array = [];
      
      private var _bGroundChanged:Boolean = true;
      
      public const SCREEN_WIDTH:int = 800;
      
      private var levelNumsTmp:Array;
      
      public var _smcEnemyHead:MovieClip;
      
      private var _nRenderedEnemy:Number = 0;
      
      public const GRAVITY:Number = 10;
      
      private var _sViewRenderTrans:String = "easeOutQuad";
      
      private var _dKey:Dictionary = new Dictionary(true);
      
      private var _nBulletTime:Number;
      
      private var _bCompMoved:Boolean = false;
      
      private var _iEnemyShootingId:int = -1;
      
      public var _smcClockEnemy:CTimer;
      
      private var _nTimeStep:Number = 0.25;
      
      private var levelList:XMLList;
      
      public var _cBackGround:MovieClip;
      
      private var _nTimeOut:Number;
      
      public const SCREEN_HEIGHT:int = 600;
      
      private var levelNumberToCreate:int;
      
      private var _nStepDistance:Number = 5;
      
      private var _iEnemySelected:int = -1;
      
      protected const MAX_HEIGHT:int = 1800;
      
      private var _lLevelLoader:URLLoader;
      
      private var _bIsOutOfSreen:Boolean = false;
      
      private var _numSteps:int = 0;
      
      private var _bStopKitFly:Boolean = false;
      
      protected var _nWorldWidth:Number;
      
      private var _bWhoPlay:Boolean = true;
      
      private var _aSelectors:Array;
      
      private var _nEnemyLastScore:Number;
      
      private var _bCreator:String;
      
      private var _bGameOver:Boolean = false;
      
      protected const MAX_WIDTH:int = 2400;
      
      private const NUM_STEPS:int = 4;
      
      private var levelTmp:Level;
      
      public var _smcUserHead:MovieClip;
      
      private var _nStartX:Number;
      
      private var _nStartY:Number;
      
      private var _bKeyPressed:*;
      
      private var _nCurrentY:Number;
      
      private var _bJumped:Boolean = false;
      
      private var _nTimePlayViewObject:Number = 0;
      
      private var _nCurrentX:Number;
      
      public var _cMinimap:MiniMap;
      
      private var _bExplosionDone:Boolean = false;
      
      private var _iPlayerSelected:int = 0;
      
      private var _nCurrentLevel:int;
      
      private var _nPlayerLives:Number;
      
      public var _mcParent:DisplayObject;
      
      private var _nKoeffY:Number;
      
      private var _nKoeffX:Number;
      
      private var _bRender:Boolean = true;
      
      private var _aKits:Array = [];
      
      protected const MIN_WIDTH:int = 800;
      
      private var _aEnemyUnit:Array = [];
      
      private var local:String;
      
      public var _cEnemyBar:UserBar;
      
      public var _sbtWaitingScreen:SimpleButton;
      
      private var _aPlayerUnit:Array = [];
      
      private var _spViewScreen:Sprite;
      
      private var _prevY:Number;
      
      private var _prevX:Number;
      
      private var _bRenderPlayer:Boolean = true;
      
      private var _cPlayViewObject:DisplayObject;
      
      private var _turnIsOver:Boolean;
      
      public var _smcClockPlayer:CTimer;
      
      private var data:Object;
      
      private var _bRenderEnemy:Boolean = true;
      
      private var _oTarget:Object = {};
      
      private var _nEnemyLives:Number;
      
      private var _nRenderedPlayer:Number = 0;
      
      private var _nPlayerLastScore:Number;
      
      public var _btHelp:SimpleButton;
      
      private var _nPrevX:Number;
      
      private var _nViewRenderTime:Number = 0.5;
      
      protected const MIN_HEIGHT:int = 600;
      
      private var _nPrevY:Number;
      
      protected var _nWorldHeight:Number;
      
      protected var _bUserTurn:Boolean = false;
      
      public var _cPlayerBar:UserBar;
      
      public function GameEngine()
      {
         super();
         var _loc1_:String = root.loaderInfo.url;
         local = _loc1_.substr(0,_loc1_.lastIndexOf("worms"));
         SWFLibrary.load(local,"worms/levels_lib.swf",onSkinLoaded);
         _nCurrentLevel = -1;
         _nPlayerLastScore = 0;
         _nEnemyLastScore = 0;
         _nPlayerLives = 3;
         _nEnemyLives = 3;
         EventManager.getInstance().addEventListener(PlayerEvent.START_SELECT_PREY,onChoosePrey);
         EventManager.getInstance().addEventListener("PAUSE_GAME",recievePause);
         _levelIsOver = true;
      }
      
      private function onExplosionEnds(param1:ProjectEvent = null) : void
      {
         EventManager.getInstance().removeEventListener("EXPLOSION_ENDS",onExplosionEnds);
         if(_bUserTurn)
         {
            sendToServer(getWormsStatus());
         }
         changeViewObject();
         onUpdateUserBar();
         _bExplosionDone = true;
      }
      
      private function nextTurn(param1:Event) : void
      {
         SoundManager.getInstance().playSound("times_up");
         var _loc2_:String = _bUserTurn ? "0" : "1";
         _smcClockPlayer.removeEventListener("TIME_IS_OVER",nextTurn);
         _smcClockEnemy.removeEventListener("TIME_IS_OVER",nextTurn);
         sendToLocal(new XML("<tc t=\'" + _loc2_ + "\'/>"));
      }
      
      private function onUpdateViewPanelComplete() : void
      {
      }
      
      public function changeViewObject() : void
      {
         if(_bGameOver)
         {
            return;
         }
         var _loc1_:int = 0;
         data = null;
         trace("++++++++++++ changeViewObject");
         _loc1_ = 0;
         while(_loc1_ < _aPlayerUnit.length)
         {
            GameObjectContainer(_aPlayerUnit[_loc1_]).reset();
            GameObjectContainer(_aPlayerUnit[_loc1_]).renderState = true;
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _aEnemyUnit.length)
         {
            GameObjectContainer(_aEnemyUnit[_loc1_]).reset();
            GameObjectContainer(_aEnemyUnit[_loc1_]).renderState = true;
            _loc1_++;
         }
         if(GameSettings.mode != GameMode.SINGLE)
         {
            _cPlayViewObject = null;
            if(_bUserTurn)
            {
               sendToServer(getWormsStatus());
            }
         }
      }
      
      private function onInitBulletPush(param1:PlayerEvent) : void
      {
      }
      
      private function onChoosePrey(param1:PlayerEvent) : void
      {
         var _loc3_:CPreySelector = null;
         removeSelectors();
         _aSelectors = [];
         var _loc2_:int = 0;
         while(_loc2_ < _aEnemyUnit.length)
         {
            _loc3_ = new CPreySelector(_aEnemyUnit[_loc2_].gameObject.id);
            _loc3_.x = _aEnemyUnit[_loc2_].gameObject.x;
            _loc3_.y = _aEnemyUnit[_loc2_].gameObject.y;
            _aSelectors.push(_loc3_);
            _spViewScreen.addChild(_loc3_);
            _loc3_.buttonMode = true;
            _loc3_.addEventListener(MouseEvent.MOUSE_DOWN,onSelectPrey,false,0,true);
            _loc2_++;
         }
      }
      
      private function ifWormCanJump(param1:*) : Boolean
      {
         var _loc2_:* = findControlPoints();
         var _loc3_:* = _aGround[_loc2_[0].platformId];
         var _loc4_:Array = new Array();
         trace("CURRENT ID " + _loc2_[0].platformId);
         var _loc5_:* = _loc2_.length;
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            if(_loc2_[_loc6_].platformId == _loc2_[0].platformId)
            {
               _loc4_.push(_loc2_[_loc6_]);
            }
            _loc6_++;
         }
         trace("currentPlatformPoints " + _loc4_.length);
         var _loc7_:Object = findPointForFire(param1,_loc4_);
         if(_loc7_.x == 0 && _loc7_.y == 0)
         {
            return false;
         }
         return true;
      }
      
      public function onRenderWorld() : void
      {
         onCorrectionWorld();
      }
      
      private function calcDamage(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         var _loc5_:Number = 0;
         _loc6_ = 0;
         while(_loc6_ < _aPlayerUnit.length)
         {
            _loc7_ = UtilsFly.calcDistance(new Point(GameObjectContainer(_aPlayerUnit[_loc6_]).gameObject.x,GameObjectContainer(_aPlayerUnit[_loc6_]).gameObject.y),new Point(param1,param2)) - GameObjectContainer(_aPlayerUnit[_loc6_]).gameObject.width / 2;
            if(_loc7_ < param4)
            {
               _loc5_ = Math.floor((param4 - _loc7_) * (param3 / param4));
               GameObjectContainer(_aPlayerUnit[_loc6_]).gameObject.health = GameObjectContainer(_aPlayerUnit[_loc6_]).gameObject.health - _loc5_;
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _aEnemyUnit.length)
         {
            _loc7_ = UtilsFly.calcDistance(new Point(GameObjectContainer(_aEnemyUnit[_loc6_]).gameObject.x,GameObjectContainer(_aEnemyUnit[_loc6_]).gameObject.y),new Point(param1,param2)) - GameObjectContainer(_aEnemyUnit[_loc6_]).gameObject.width / 2;
            if(_loc7_ < param4)
            {
               _loc5_ = Math.floor((param4 - _loc7_) * (param3 / param4));
               GameObjectContainer(_aEnemyUnit[_loc6_]).gameObject.health = GameObjectContainer(_aEnemyUnit[_loc6_]).gameObject.health - _loc5_;
            }
            _loc6_++;
         }
      }
      
      private function showMessage(param1:String, param2:Boolean = true) : void
      {
         pause(true,false);
         if(messWindow)
         {
            removeChild(messWindow);
            messWindow = null;
         }
         messWindow = new TurnPopup_mc();
         messWindow._smcInn._stfMessage.text = param1;
         addChild(messWindow);
         if(param2)
         {
            CTimeout.timeout(hideMessage,3000);
         }
         else
         {
            messWindow.gotoAndStop(15);
         }
      }
      
      private function setViewObject() : void
      {
         onUpdateViewPanel(_cPlayViewObject);
      }
      
      private function removeSelectors() : void
      {
         var _loc1_:int = 0;
         if(_aSelectors)
         {
            _loc1_ = 0;
            while(_loc1_ < _aSelectors.length)
            {
               _aSelectors[_loc1_].removeEventListener(MouseEvent.MOUSE_DOWN,onSelectPrey);
               _spViewScreen.removeChild(_aSelectors[_loc1_]);
               _loc1_++;
            }
         }
         _aSelectors = [];
      }
      
      private function onPlayerSelected(param1:PlayerEvent) : void
      {
         var _loc2_:* = 0;
         while(_loc2_ < _aPlayerUnit.length)
         {
            if(int(param1.data["id"]) != Player(_aPlayerUnit[_loc2_].gameObject).id)
            {
               Player(_aPlayerUnit[_loc2_].gameObject).closeMenu();
            }
            else
            {
               _iPlayerSelected = _loc2_;
            }
            _loc2_++;
         }
         removeSelectors();
         _cPlayViewObject = _aPlayerUnit[_iPlayerSelected].gameObject;
         _spViewScreen.addChild(_cPlayViewObject);
      }
      
      private function sendToServerNewTurn() : void
      {
         if(_levelIsOver)
         {
            return;
         }
         sendToServer(<dc/>);
      }
      
      private function hideMessage() : void
      {
         pause(false);
         if(messWindow)
         {
            removeChild(messWindow);
            messWindow = null;
         }
      }
      
      private function addKit(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:CBonus = null;
         trace("ADD KIIIIIIIIIIIIIIIIIIIIIIIIIITS");
         var _loc2_:Array = levelTmp.kitCoordsByLevelId(param1);
         trace(_loc2_);
         if(_loc2_)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc4_ = Number(_loc2_[_loc3_].x);
               _loc5_ = Number(_loc2_[_loc3_].y);
               if(_aKits.length > 0)
               {
                  _loc6_ = _aKits[_aKits.length - 1].id + 1;
               }
               else
               {
                  _loc6_ = 0;
               }
               _loc7_ = new CBonus(_loc2_[_loc3_].type);
               _loc7_.id = _loc6_;
               _loc7_.x = _loc4_;
               _loc7_.y = _loc5_;
               _spViewScreen.addChild(_loc7_);
               _aKits.push(_loc7_);
               _loc3_++;
            }
         }
      }
      
      private function removeAllKits() : *
      {
         var _loc1_:int = 0;
         while(_loc1_ < _aKits.length)
         {
            _spViewScreen.removeChild(_aKits[_loc1_]);
            _loc1_++;
         }
         _aKits = [];
      }
      
      private function updatePlayerGameObject(param1:Array) : void
      {
         var _loc3_:GameObjectContainer = null;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Bitmap = null;
         var _loc7_:BitmapData = null;
         var _loc8_:Bitmap = null;
         var _loc9_:Bitmap = null;
         var _loc10_:Rectangle = null;
         var _loc11_:* = undefined;
         var _loc12_:Player = null;
         var _loc2_:* = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = GameObjectContainer(param1[_loc2_]);
            _loc3_.render();
            if(_loc3_.gameObject.y > _nWorldHeight + SCREEN_HEIGHT)
            {
               _cPlayViewObject = _loc3_.gameObject;
               return;
            }
            if(_loc3_.renderState)
            {
               _loc4_ = -_loc3_.gameObject.x + SCREEN_WIDTH / 2;
               _loc5_ = -_loc3_.gameObject.y + SCREEN_HEIGHT / 2;
               _cMinimap.update(_loc4_,_loc5_);
               onUpdateViewPanel(_cPlayViewObject);
               GameEngineUtils.setVisibleToObjects(_aKits,false);
               GameEngineUtils.setVisibleToObjects(_aPlayerUnit,false);
               GameEngineUtils.setVisibleToObjects(_aEnemyUnit,false);
               _loc3_.gameObject.visible = false;
               _loc6_ = drawScreenShot(_spViewScreen,200,200,_loc3_.gameObject.x,_loc3_.gameObject.y);
               GameEngineUtils.setVisibleToObjects(_aKits,true);
               GameEngineUtils.setVisibleToObjects(_aPlayerUnit,true);
               GameEngineUtils.setVisibleToObjects(_aEnemyUnit,true);
               _loc3_.gameObject.visible = true;
               _loc7_ = new BitmapData(84,32 / 2,false);
               _loc7_.draw(_loc3_.gameObject._smcWheels);
               _loc8_ = new Bitmap(_loc7_);
               _loc9_ = new Bitmap(_loc7_);
               _loc8_.x = _loc3_.gameObject.x - 45;
               _loc8_.y = _loc3_.gameObject.y + 8;
               _loc9_.x = _loc3_.gameObject.x - 45;
               _loc9_.y = _loc3_.gameObject.y + 8 + 32 / 2;
               _spViewScreen.addChild(_loc8_);
               _spViewScreen.addChild(_loc9_);
               _loc10_ = Collision.getCollision(_loc8_,_loc6_);
               if((Boolean(_loc10_)) && _loc10_.size.length > 0)
               {
                  _loc3_.renderState = true;
                  _loc3_.gameObject.y -= 1.5 * (_loc3_.gameObject.y - _prevY);
                  _loc3_.gameObject.x -= 1.5 * (_loc3_.gameObject.x - _prevX);
                  _loc3_.reset();
                  _loc3_.render();
                  data = null;
               }
               else
               {
                  _prevX = _loc3_.gameObject.x;
                  _prevY = _loc3_.gameObject.y;
                  _loc10_ = Collision.getCollision(_loc9_,_loc6_);
                  if((Boolean(_loc10_)) && _loc10_.size.length > 0)
                  {
                     _loc3_.renderState = false;
                     _loc3_.gameObject.y -= _loc10_.height - 5;
                     if(_loc3_.gameObject.weaponType == WeaponType.JUMP)
                     {
                        _loc3_.gameObject.endFly();
                        _loc3_.gameObject.weaponType = -1;
                        if(GameSettings.mode == GameMode.SINGLE && !_bUserTurn)
                        {
                           _loc11_ = Math.random() > 0.5 ? -200 : 200;
                           _loc12_ = getWorm(_oTarget.id,UserType.USER);
                           CTimeout.timeout(AiShoot,3000,[_loc12_.x + int(_loc11_ / 2 * Math.random()),_loc12_.y,GameEngineUtils.getVacantWeapon(Player(_loc3_.gameObject)),Player(_loc3_.gameObject).id,Player(_loc3_.gameObject).type,levelNumberToCreate]);
                        }
                     }
                     _loc3_.reset();
                     data = null;
                  }
               }
               _spViewScreen.removeChild(_loc6_);
               _spViewScreen.removeChild(_loc9_);
               _spViewScreen.removeChild(_loc8_);
            }
            _loc2_++;
         }
      }
      
      private function removePlayer(param1:int) : void
      {
         var _loc2_:Player = GameObjectContainer(_aPlayerUnit[param1]).gameObject;
         removeWorm(_loc2_);
         _aPlayerUnit[param1] = null;
         _aPlayerUnit.splice(param1,1);
      }
      
      protected function onBulletFlow(param1:DisplayObject, param2:int, param3:int, param4:int, param5:int) : void
      {
         _cMinimap.lock = true;
         _cBullet.id = param4;
         _cBullet.userType = param5;
         _cBullet.visible = true;
         _cBullet.wormOwner = Player(param1).id;
         if(param4 == WeaponType.LASER)
         {
            _cBullet.startY = 0;
         }
         else
         {
            _cBullet.startY = param1.y;
         }
         _cBullet.startX = param1.x;
         _cBullet.angle = param2;
         _cBullet.power = param3;
         _cPlayViewObject = _cBullet;
         SoundManager.getInstance().playSound("bomb_flying");
         _dKey[Keyboard.LEFT] = false;
         _dKey[Keyboard.RIGHT] = false;
      }
      
      private function onSelectPrey(param1:MouseEvent) : void
      {
         removeSelectors();
         var _loc2_:Player = getWorm(CPreySelector(param1.currentTarget).id,1);
         _loc2_.dispatchEvent(new PlayerEvent(PlayerEvent.PUSH_BULLET,{
            "weapon":WeaponType.LASER,
            "angle":3 * Math.PI,
            "power":1,
            "type":0
         }));
      }
      
      private function onBulletPush(param1:PlayerEvent) : void
      {
         sendToServer(getWormsStatus());
         var _loc2_:Object = param1.data;
         var _loc3_:int = _loc2_["angle"] * GeomMath.DEGREE;
         var _loc4_:int = Player(param1.currentTarget).id;
         var _loc5_:XML = <fs/>;
         _loc5_.@uid = GameSettings.uid;
         _loc5_.@wid = _loc4_;
         _loc5_.@an = _loc3_;
         _loc5_.@pw = _loc2_["power"];
         _loc5_.@arm = _loc2_["weapon"];
         sendToServer(_loc5_);
         sendToLocal(_loc5_);
      }
      
      private function getWormsStatus() : XML
      {
         var _loc3_:Player = null;
         var _loc4_:XML = null;
         var _loc5_:Player = null;
         var _loc6_:XML = null;
         var _loc1_:XML = <ws/>;
         _loc1_.@uid = GameSettings.uid;
         var _loc2_:* = int(_aPlayerUnit.length);
         while(_loc2_--)
         {
            _loc3_ = GameObjectContainer(_aPlayerUnit[_loc2_]).gameObject;
            _loc4_ = <worm/>;
            _loc4_.@wid = _loc3_.id;
            _loc4_.@st = _loc3_.health;
            _loc4_.@x = _loc3_.x * 10;
            _loc4_.@y = _loc3_.y * 10;
            _loc1_.appendChild(_loc4_);
         }
         _loc2_ = int(_aEnemyUnit.length);
         while(_loc2_--)
         {
            _loc5_ = GameObjectContainer(_aEnemyUnit[_loc2_]).gameObject;
            _loc6_ = <worm/>;
            _loc6_.@wid = _loc5_.id;
            _loc6_.@st = _loc5_.health;
            _loc6_.@x = _loc5_.x * 10;
            _loc6_.@y = _loc5_.y * 10;
            _loc1_.appendChild(_loc6_);
         }
         return _loc1_;
      }
      
      private function AiShoot(param1:Number, param2:Number, param3:int, param4:Number, param5:Number, param6:int) : void
      {
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Point = null;
         var _loc10_:Point = null;
         var _loc12_:GameObjectContainer = null;
         var _loc11_:Player = null;
         if(param6 == levelNumberToCreate)
         {
            _loc11_ = getWorm(param4,param5);
         }
         if(_loc11_)
         {
            _loc11_.weaponType = param3;
            _loc12_ = GameObjectContainer(_aPlayerUnit[0]);
            if((Boolean(_loc12_)) && param3 == WeaponType.LASER)
            {
               _loc12_.gameObject.dispatchEvent(new PlayerEvent(PlayerEvent.PUSH_BULLET,{
                  "weapon":WeaponType.LASER,
                  "angle":3 * Math.PI,
                  "power":1,
                  "type":1
               }));
               return;
            }
            _loc9_ = new Point(_loc11_.x,_loc11_.y);
            _loc10_ = new Point(param1,param2);
            UtilsFly.calcTrajectory(_loc9_,_loc10_);
            if(_loc10_.x > _loc9_.x)
            {
               _loc11_.turretTurn(Player.DIRECTION_RIGHT);
            }
            else
            {
               _loc11_.turretTurn(Player.DIRECTION_LEFT);
            }
            if(_loc9_.x == UtilsFly.startPoint.x && _loc9_.y == UtilsFly.startPoint.y)
            {
               _loc7_ = -UtilsFly.nAngle;
               _loc8_ = Math.min(UtilsFly.power1,100);
            }
            else
            {
               _loc7_ = -UtilsFly.nMirrowAngle;
               _loc8_ = Math.min(UtilsFly.power2,100);
            }
            if(param3 == 0)
            {
               _loc11_.jump();
            }
            _loc11_.manualPush(_loc7_,_loc8_,param3);
         }
      }
      
      public function onInitialize(param1:*) : *
      {
         _mcParent = param1;
      }
      
      private function onUpdateMiniMap(param1:MapEvent) : void
      {
         onRenderWorld();
         _cMinimap.update(param1.x,param1.y);
      }
      
      private function onChangeWolrdPosition(param1:MapEvent) : void
      {
         Tweener.addTween(_spViewScreen,{
            "x":-param1.x,
            "y":-param1.y,
            "time":1,
            "onComplete":onRenderWorld
         });
         Tweener.addTween(_cBackGround,{
            "x":-param1.x * _nKoeffX,
            "y":-param1.y * _nKoeffY,
            "time":1
         });
      }
      
      private function onShowHelp(param1:MouseEvent) : void
      {
         trace("show help");
         ConnectionManager.getInstance().dispatchEvent(new GameEvent(GameEvent.SHOW_HELP));
      }
      
      private function waitingForTurnIsEnd() : void
      {
         var _loc2_:XML = null;
         if(_turnIsOver)
         {
            return;
         }
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _aPlayerUnit.length)
         {
            if(GameObjectContainer(_aPlayerUnit[_loc1_]).renderState)
            {
               return;
            }
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _aEnemyUnit.length)
         {
            if(GameObjectContainer(_aEnemyUnit[_loc1_]).renderState)
            {
               return;
            }
            _loc1_++;
         }
         _turnIsOver = true;
         CLogger.trace("turn should ends");
         if(GameSettings.mode == GameMode.MULTI)
         {
            CTimeout.timeout(sendToServerNewTurn,1000);
         }
         else if(GameSettings.mode == GameMode.SINGLE)
         {
            _loc2_ = <tc/>;
            _loc2_.@t = int(!_bUserTurn);
            CTimeout.timeout(sendToLocal,1000,[_loc2_]);
         }
      }
      
      private function onCorrectionWorld() : void
      {
         Tweener.removeTweens(_spViewScreen);
         var _loc1_:* = Math.max(Math.min(_spViewScreen.x,0),-_nWorldWidth);
         var _loc2_:* = Math.max(Math.min(_spViewScreen.y,0),-_nWorldHeight);
         Tweener.addTween(_spViewScreen,{
            "x":_loc1_,
            "y":_loc2_,
            "time":1
         });
         _cMinimap.update(_loc1_,_loc2_);
         Tweener.addTween(_cBackGround,{
            "x":_loc1_ * _nKoeffX,
            "y":_loc2_ * _nKoeffY,
            "time":1
         });
      }
      
      protected function sendToLocal(param1:XML) : void
      {
         _bIsOutOfSreen = false;
         var _loc2_:GameEvent = new GameEvent(GameEvent.MP_MESSAGE_RECIEVE,{"xml":param1});
         ConnectionManager.getInstance().dispatchEvent(_loc2_);
      }
      
      internal function check(param1:Event) : void
      {
         if(param1.target.currentLabel == "end")
         {
            param1.target.stop();
            param1.target.removeEventListener(Event.ENTER_FRAME,check);
            _spViewScreen.removeChild(param1.target as MovieClip);
         }
      }
      
      protected function onMakeWorld(param1:Number, param2:Number, param3:Number, param4:Boolean = true) : void
      {
         var _loc5_:Player = null;
         var _loc8_:WorldBaseItem = null;
         var _loc9_:* = 0;
         var _loc10_:GameObjectContainer = null;
         var _loc11_:WorldBaseItem = null;
         var _loc6_:* = 0;
         var _loc7_:Number = 3;
         MathUtils.seed = param3;
         MathUtils.reset();
         _loc6_ = _aGround ? int(_aGround.length) : 0;
         while(_loc6_--)
         {
            _spViewScreen.removeChild(_aGround[_loc6_]);
         }
         _aGround = [];
         _loc6_ = int(2 * _loc7_);
         CLogger.trace(" WORMS :: number of platform = " + _loc6_);
         while(_loc6_--)
         {
            _loc8_ = new WorldBaseItem();
            _loc8_.x = MathUtils.integer(0,_nWorldWidth);
            _loc8_.y = MathUtils.integer(100,_nWorldHeight);
            _spViewScreen.addChild(_loc8_);
            _loc9_ = int(_aGround.length);
            while(_loc9_--)
            {
               while(Collision.isColliding(_loc8_,_aGround[_loc9_]))
               {
                  _loc8_.x = MathUtils.integer(0,_nWorldWidth);
                  _loc8_.y = MathUtils.integer(100,_nWorldHeight);
               }
            }
            _aGround.push(_loc8_);
         }
         MathUtils.reset();
         _loc6_ = _aPlayerUnit ? int(_aPlayerUnit.length) : 0;
         while(_loc6_--)
         {
            _loc5_ = GameObjectContainer(_aPlayerUnit[_loc6_]).gameObject;
            _loc5_.active = false;
            _loc5_.removeEventListener(PlayerEvent.MENU_OPEN,onPlayerSelected);
            _loc5_.removeEventListener(PlayerEvent.PRE_PUSH_BULLET,onInitBulletPush);
            _loc5_.removeEventListener(PlayerEvent.PUSH_BULLET,onBulletPush);
            _spViewScreen.removeChild(_loc5_);
         }
         _loc6_ = _aEnemyUnit ? int(_aEnemyUnit.length) : 0;
         while(_loc6_--)
         {
            _spViewScreen.removeChild(GameObjectContainer(_aEnemyUnit[_loc6_]).gameObject);
         }
         _loc6_ = int(_aGround.length);
         while(_loc6_--)
         {
            _loc10_ = new GameObjectContainer();
            _loc11_ = _aGround[_loc6_];
            _loc5_ = new Player();
            _loc5_.id = _loc6_;
            _loc5_.addEventListener(PlayerEvent.PRE_PUSH_BULLET,onInitBulletPush);
            _loc5_.addEventListener(PlayerEvent.PUSH_BULLET,onBulletPush);
            _loc5_.x = MathUtils.integer(_loc11_.x + _loc5_.width / 2,_loc11_.x + _loc11_.width - _loc5_.width / 2);
            _loc5_.y = _loc11_.y - _loc5_.height;
            _spViewScreen.addChild(_loc5_);
            _loc10_.gameObject = _loc5_;
            _loc10_.reset();
            if(_loc6_ % 2)
            {
               _loc5_.active = param4;
               _loc5_.addEventListener(PlayerEvent.MENU_OPEN,onPlayerSelected);
               if(param4)
               {
                  _aPlayerUnit.push(_loc10_);
               }
               else
               {
                  _aEnemyUnit.push(_loc10_);
               }
               if(!param4)
               {
                  _loc5_.transform.colorTransform = new ColorTransform(1,1,0.25);
               }
               _cPlayerBar.maxHealth += _loc5_.health;
               _cPlayerBar.health += _loc5_.health;
            }
            else
            {
               _loc5_.active = !param4;
               if(!param4)
               {
                  _aPlayerUnit.push(_loc10_);
               }
               else
               {
                  _aEnemyUnit.push(_loc10_);
               }
               if(param4)
               {
                  _loc5_.transform.colorTransform = new ColorTransform(1,1,0.25);
               }
               _cEnemyBar.maxHealth += _loc5_.health;
               _cEnemyBar.health += _loc5_.health;
            }
         }
         _cBullet = new Bullet();
         _cBullet.visible = false;
         _spViewScreen.addChild(_cBullet);
      }
      
      private function onSkinLoaded() : void
      {
         SoundManager.getInstance().playSound("game_start");
         _spViewScreen = new Sprite();
         addChildAt(_spViewScreen,getChildIndex(_cBackGround) + 1);
         if(stage)
         {
            onGameInit();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,onGameInit);
         }
         EventManager.getInstance().addEventListener("START_NEW_LEVEL",preCreateLevel);
         levelTmp = new Level();
         levelNumsTmp = levelTmp.getRandomLevels(2);
         var _loc1_:XML = levelTmp.getLevelData();
         levelList = _loc1_.level;
         _cPlayerBar._tfName.text = GameSettings.userName ? GameSettings.userName : "RASTRO";
         _cEnemyBar._tfName.text = GameSettings.mode == GameMode.SINGLE ? "RASTRO" : GameSettings.opponentName;
         GameEngineUtils.cutLongWord(_cPlayerBar._tfName);
         GameEngineUtils.cutLongWord(_cEnemyBar._tfName);
         if(GameSettings.userAvatar == "00000122")
         {
            _smcUserHead.gotoAndStop(3);
         }
         else if(GameSettings.userAvatar == "0000011B")
         {
            _smcUserHead.gotoAndStop(2);
         }
         else
         {
            _smcUserHead.gotoAndStop(1);
         }
         if(GameSettings.opponentAvatar == "00000122")
         {
            _smcEnemyHead.gotoAndStop(3);
         }
         else if(GameSettings.opponentAvatar == "0000011B")
         {
            _smcEnemyHead.gotoAndStop(2);
         }
         else
         {
            _smcEnemyHead.gotoAndStop(1);
         }
         if(GameSettings.mode == GameMode.SINGLE)
         {
            createLevel();
         }
         else
         {
            showMessage("WAITING FOR OPPONENT",false);
         }
      }
      
      private function updateBullet() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Player = null;
         var _loc7_:Bitmap = null;
         var _loc8_:CBonus = null;
         var _loc9_:int = 0;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         _cBullet.update();
         var _loc5_:Number = -_cBullet.x + SCREEN_WIDTH / 2;
         var _loc6_:Number = -_cBullet.y + SCREEN_HEIGHT / 2;
         Tweener.addTween(_spViewScreen,{
            "x":_loc5_,
            "y":_loc6_,
            "time":1
         });
         _cMinimap.update(_loc5_,_loc6_);
         Tweener.addTween(_cBackGround,{
            "x":_loc5_ * _nKoeffX,
            "y":_loc6_ * _nKoeffY,
            "time":1
         });
         if(_cBullet.x < -SCREEN_WIDTH || _cBullet.x > _nWorldWidth + SCREEN_WIDTH || (_cBullet.y < -SCREEN_HEIGHT || _cBullet.y > _nWorldHeight + SCREEN_HEIGHT))
         {
            if(GameSettings.mode == GameMode.SINGLE)
            {
               changeViewObject();
            }
            _cBullet.explosion();
            _loc3_ = true;
         }
         if(!_loc3_)
         {
            _cBullet.visible = false;
            _loc7_ = drawScreenShot(_spViewScreen,100,100,_cBullet.x,_cBullet.y);
            _cBullet.visible = true;
            if(_cBullet.id == WeaponType.BLACK_HOLE)
            {
               _cBullet.showBody(false);
            }
            if(Collision.isColliding(_loc7_,_cBullet))
            {
               _loc1_ = 0;
               while(_loc1_ < _aGround.length)
               {
                  if(Collision.isColliding(_aGround[_loc1_],_cBullet))
                  {
                     _bGroundChanged = true;
                     trace("GROUND COLLISION");
                     if(_cBullet.id == WeaponType.ROCKET)
                     {
                        WorldBaseItem(_aGround[_loc1_]).explosion(_cBullet.x,_cBullet.y,GameEngineUtils.ROCKET_POWER_RADIUS);
                        if(GameSettings.mode == GameMode.SINGLE || _bUserTurn)
                        {
                           calcDamage(_cBullet.x,_cBullet.y,GameEngineUtils.ROCKET_POWER_HEALT,GameEngineUtils.ROCKET_POWER_RADIUS);
                        }
                     }
                     if(_cBullet.id == WeaponType.BLACK_HOLE)
                     {
                        WorldBaseItem(_aGround[_loc1_]).explosion(_cBullet.x,_cBullet.y,GameEngineUtils.BLACK_HOLE_ROCKET_POWER_RADIUS);
                        if(GameSettings.mode == GameMode.SINGLE || _bUserTurn)
                        {
                           calcDamage(_cBullet.x,_cBullet.y,GameEngineUtils.BLACK_HOLE_ROCKET_POWER_HEALT,GameEngineUtils.BLACK_HOLE_ROCKET_POWER_RADIUS);
                        }
                     }
                     if(_cBullet.id == WeaponType.BIG_ROCKET)
                     {
                        WorldBaseItem(_aGround[_loc1_]).explosion(_cBullet.x,_cBullet.y,GameEngineUtils.BIG_ROCKET_POWER_RADIUS);
                        if(GameSettings.mode == GameMode.SINGLE || _bUserTurn)
                        {
                           calcDamage(_cBullet.x,_cBullet.y,GameEngineUtils.BIG_ROCKET_POWER_HEALT,GameEngineUtils.BIG_ROCKET_POWER_RADIUS);
                        }
                     }
                     if(_cBullet.id == WeaponType.LASER)
                     {
                        WorldBaseItem(_aGround[_loc1_]).explosion(_cBullet.x,_cBullet.y,GameEngineUtils.BIG_ROCKET_POWER_RADIUS);
                        if(GameSettings.mode == GameMode.SINGLE || _bUserTurn)
                        {
                           calcDamage(_cBullet.x,_cBullet.y,GameEngineUtils.LASER_POWER_HEALT,GameEngineUtils.LASER_POWER_RADIUS);
                        }
                     }
                     if(_cBullet.id == WeaponType.MINE)
                     {
                        if(GameSettings.mode == GameMode.SINGLE)
                        {
                           changeViewObject();
                        }
                        _cBullet.visible = false;
                        _loc8_ = new CBonus(CBonusType.MINE_WEAPON);
                        _loc8_.x = _cBullet.x;
                        _loc8_.y = _cBullet.y;
                        if(_aKits.length > 0)
                        {
                           _loc9_ = _aKits[_aKits.length - 1].id + 1;
                        }
                        else
                        {
                           _loc9_ = 0;
                        }
                        _loc8_.id = _loc9_;
                        _aKits.push(_loc8_);
                        _spViewScreen.addChild(_loc8_);
                     }
                     _cMinimap.ground = _aGround;
                     if(WorldBaseItem(_aGround[_loc1_]).bodyNameInLib.toLowerCase().indexOf("blu") != -1)
                     {
                        _cBullet.explosion(1,"blue");
                     }
                     else
                     {
                        _cBullet.explosion(1);
                     }
                     _loc3_ = true;
                     onNormalize();
                     break;
                  }
                  _loc1_++;
               }
            }
            _spViewScreen.removeChild(_loc7_);
            if(!_loc3_)
            {
               _cBullet.showBody(true);
            }
         }
         if(!_loc3_)
         {
            if(_cBullet.id == WeaponType.BLACK_HOLE)
            {
               _cBullet.showBody(false);
            }
            _loc1_ = 0;
            while(_loc1_ < _aEnemyUnit.length)
            {
               _loc2_ = GameObjectContainer(_aEnemyUnit[_loc1_]).gameObject;
               if(_loc2_.id != _cBullet.wormOwner)
               {
                  if(Collision.isColliding(_loc2_,_cBullet))
                  {
                     if(GameSettings.mode == GameMode.MULTI && _bUserTurn || GameSettings.mode == GameMode.SINGLE)
                     {
                        if(_cBullet.id == 1)
                        {
                           _loc2_.health -= GameEngineUtils.ROCKET_POWER_HEALT;
                        }
                        if(_cBullet.id == 2)
                        {
                           _loc2_.health -= GameEngineUtils.BLACK_HOLE_ROCKET_POWER_HEALT;
                        }
                        if(_cBullet.id == 3)
                        {
                           _loc2_.health -= GameEngineUtils.BIG_ROCKET_POWER_HEALT;
                        }
                        if(_cBullet.id == WeaponType.MINE)
                        {
                           _loc2_.health -= GameEngineUtils.MINE_POWER_HEALT;
                        }
                        if(_cBullet.id == WeaponType.LASER)
                        {
                           _loc2_.health -= GameEngineUtils.LASER_POWER_HEALT;
                           trace("exp ENEMY");
                        }
                     }
                     SoundManager.getInstance().stopSound("bomb_flying");
                     SoundManager.getInstance().playSound("hit_target");
                     _loc3_ = true;
                     _loc4_ = true;
                     _cBullet.explosion();
                  }
               }
               _loc1_++;
            }
            _loc1_ = 0;
            while(_loc1_ < _aPlayerUnit.length)
            {
               _loc2_ = GameObjectContainer(_aPlayerUnit[_loc1_]).gameObject;
               if(_loc2_.id != _cBullet.wormOwner)
               {
                  if(Collision.isColliding(_loc2_,_cBullet))
                  {
                     if(GameSettings.mode == GameMode.MULTI && _bUserTurn || GameSettings.mode == GameMode.SINGLE)
                     {
                        if(_cBullet.id == 1)
                        {
                           _loc2_.health -= GameEngineUtils.ROCKET_POWER_HEALT;
                        }
                        if(_cBullet.id == 2)
                        {
                           _loc2_.health -= GameEngineUtils.BLACK_HOLE_ROCKET_POWER_HEALT;
                        }
                        if(_cBullet.id == 3)
                        {
                           _loc2_.health -= GameEngineUtils.BIG_ROCKET_POWER_HEALT;
                        }
                        if(_cBullet.id == WeaponType.MINE)
                        {
                           _loc2_.health -= GameEngineUtils.MINE_POWER_HEALT;
                        }
                        if(_cBullet.id == WeaponType.LASER)
                        {
                           _loc2_.health -= GameEngineUtils.LASER_POWER_HEALT;
                           trace("exp FRIEND");
                        }
                     }
                     trace("BULLET HIT " + _loc2_.health);
                     SoundManager.getInstance().stopSound("bomb_flying");
                     SoundManager.getInstance().playSound("hit_target");
                     _loc3_ = true;
                     _loc4_ = true;
                     _cBullet.explosion();
                  }
               }
               _loc1_++;
            }
            if(!_loc3_)
            {
               _cBullet.showBody(true);
            }
         }
         _loc1_ = 0;
         while(_loc1_ < _aKits.length)
         {
            if(Collision.isColliding(_aKits[_loc1_],_cBullet))
            {
               if(GameSettings.mode == GameMode.MULTI && _bUserTurn || GameSettings.mode == GameMode.SINGLE)
               {
                  if(CBonus(_aKits[_loc1_]).type == CBonusType.MINE_WEAPON && _cBullet.visible)
                  {
                     removeKit(_aKits[_loc1_]);
                     _loc3_ = true;
                     _cBullet.explosion();
                  }
               }
            }
            _loc1_++;
         }
         if(_loc3_)
         {
            onNormalize();
            _cMinimap.renderPlayerUnits(_aPlayerUnit);
            _cMinimap.renderEnemyUnits(_aEnemyUnit);
            EventManager.getInstance().addEventListener("EXPLOSION_ENDS",onExplosionEnds);
            _cPlayViewObject = null;
         }
      }
      
      private function onUpKey(param1:KeyboardEvent) : void
      {
         _bKeyPressed = false;
         _dKey[param1.keyCode] = false;
         var _loc2_:XML = <mv/>;
         _loc2_.@wid = Player(_cPlayViewObject).id;
         _loc2_.@dir = param1.keyCode;
         _loc2_.@ac = 1;
         sendToServer(_loc2_);
         sendToServer(getWormsStatus());
      }
      
      private function onAcceptPacket(param1:GameEvent) : void
      {
         var type:int = 0;
         var worm:Player = null;
         var cashe:XMLList = null;
         var thisLevel:int = 0;
         var roundTime:int = 0;
         var messTmp:String = null;
         var ang:Number = NaN;
         var status:XMLList = null;
         var i:int = 0;
         var reasonTemp:String = null;
         var len:int = 0;
         var ind:int = 0;
         var dist:Number = NaN;
         var p1:Point = null;
         var p2:Point = null;
         var rndX:* = undefined;
         var curWorm:Player = null;
         var dx:Number = NaN;
         var dy:Number = NaN;
         var curDist:Number = NaN;
         var setX:Number = NaN;
         var setY:Number = NaN;
         var e:GameEvent = param1;
         cashe = XMLList(e.obj["xml"]);
         var nameNode:String = cashe.localName().toLowerCase();
         trace(" ---> cashe = " + cashe.toXMLString());
         switch(nameNode)
         {
            case "nr":
               if(GameSettings.mode == GameMode.MULTI)
               {
                  hideMessage();
               }
               thisLevel = int(cashe.@l) - 1;
               _bCreator = cashe.@c;
               var _loc4_:int = int(_nCurrentLevel + 1);
               _nCurrentLevel = _loc4_;
               createLevel(thisLevel);
               break;
            case "tc":
               if(_levelIsOver)
               {
                  return;
               }
               _bExplosionDone = false;
               _bGroundChanged = false;
               removeSelectors();
               CTimeout.clearTimeout();
               EventManager.getInstance().removeEventListener("EXPLOSION_ENDS",onExplosionEnds);
               EventManager.getInstance().dispatchEvent(new ProjectEvent("REMOVE_LIFE"));
               EventManager.getInstance().addEventListener("REMOVE_LIFE",removeLife);
               GameEngineUtils.addDefaultJump(_aPlayerUnit,false,true);
               GameEngineUtils.addDefaultJump(_aEnemyUnit,false,true);
               _bUserTurn = cashe.@t == 1;
               roundTime = cashe.@p.length > 0 ? int(int(cashe.@p) / 1000) : 60;
               if(_bUserTurn)
               {
                  GameEngineUtils.setActive(_aPlayerUnit,true);
                  messTmp = "YOUR TURN";
                  SoundManager.getInstance().playSound("your_turn1");
               }
               else
               {
                  messTmp = "YOUR OPPONENT\'S TURN";
                  SoundManager.getInstance().playSound("your_turn2");
               }
               CTimeout.timeout(showMessage,300,[messTmp]);
               if(GameSettings.mode == GameMode.SINGLE)
               {
                  _smcClockPlayer.addEventListener("TIME_IS_OVER",nextTurn,false,0,true);
                  _smcClockEnemy.addEventListener("TIME_IS_OVER",nextTurn,false,0,true);
               }
               _cMinimap.clearPath();
               _smcClockPlayer.stopCount();
               _smcClockEnemy.stopCount();
               if(_bUserTurn)
               {
                  _smcClockPlayer.startCount(roundTime);
               }
               else
               {
                  _dKey[Keyboard.LEFT] = false;
                  _dKey[Keyboard.RIGHT] = false;
                  _smcClockEnemy.startCount(roundTime);
               }
               _sbtWaitingScreen.visible = !_bUserTurn;
               _cViewPanelControl.lock = !_bUserTurn;
               _cMinimap.lock = !_bUserTurn;
               _cMinimap.renderEnemyUnits(_aEnemyUnit);
               _cMinimap.renderPlayerUnits(_aPlayerUnit);
               if(_bUserTurn)
               {
                  if(_aPlayerUnit[_iPlayerSelected])
                  {
                     _cPlayViewObject = GameObjectContainer(_aPlayerUnit[_iPlayerSelected]).gameObject;
                  }
                  if(!_cPlayViewObject)
                  {
                     _iPlayerSelected = (_iPlayerSelected + 1) % _aPlayerUnit.length;
                  }
                  _cPlayViewObject = GameObjectContainer(_aPlayerUnit[_iPlayerSelected]).gameObject;
                  onUpdateViewPanel(_cPlayViewObject);
                  CLogger.trace(" MY TURN! ");
               }
               else
               {
                  CLogger.trace(" Waiting ");
                  if(GameSettings.mode == GameMode.SINGLE)
                  {
                     _iEnemySelected = (_iEnemySelected + 1) % _aEnemyUnit.length;
                     _cPlayViewObject = _aEnemyUnit[_iEnemySelected].gameObject;
                     onUpdateViewPanel(_cPlayViewObject);
                     len = int(_aPlayerUnit.length);
                     ind = -1;
                     dist = _nWorldWidth;
                     while(len--)
                     {
                        curWorm = _aPlayerUnit[len].gameObject;
                        dx = _cPlayViewObject.x - curWorm.x;
                        dy = _cPlayViewObject.y - curWorm.y;
                        curDist = Math.sqrt(dx * dx + dy * dy);
                        if(curDist < dist)
                        {
                           ind = len;
                           worm = curWorm;
                        }
                        dist = Math.min(curDist,dist);
                     }
                     p1 = new Point(_cPlayViewObject.x,_cPlayViewObject.y);
                     p2 = new Point(worm.x,worm.y);
                     rndX = Math.random() > 0.5 ? -200 : 200;
                     _oTarget.id = worm.id;
                     CTimeout.timeout(AiShoot,5000,[p2.x + rndX,p2.y,WeaponType.JUMP,Player(_cPlayViewObject).id,Player(_cPlayViewObject).type,levelNumberToCreate]);
                  }
               }
               break;
            case "jmp":
               break;
            case "fs":
               _turnIsOver = false;
               EventManager.getInstance().removeEventListener("REMOVE_LIFE",removeLife);
               if(GameSettings.mode == GameMode.SINGLE)
               {
                  type = _bUserTurn ? UserType.USER : UserType.ENEMY;
               }
               else
               {
                  type = GameSettings.uid != int(cashe.@uid) ? UserType.USER : UserType.ENEMY;
               }
               worm = getWorm(cashe.@wid,type);
               ang = (Number(cashe.@an) % 360 + 360) % 360;
               if(ang > 90 && ang < 270)
               {
                  worm.turretTurn(Player.DIRECTION_LEFT);
                  trace("LEFT");
               }
               else
               {
                  worm.turretTurn(Player.DIRECTION_RIGHT);
                  trace("RIGHT");
               }
               if(int(cashe.@arm) == WeaponType.JUMP)
               {
                  SoundManager.getInstance().playSound("jump");
                  data = {
                     "weapon":WeaponType.JUMP,
                     "angle":cashe.@an,
                     "power":cashe.@pw
                  };
                  worm.startX = worm.x;
                  worm.startY = worm.y;
                  worm.angle = cashe.@an;
                  worm.power = cashe.@pw;
                  _cPlayViewObject = worm;
                  if(GameSettings.mode == GameMode.MULTI)
                  {
                     worm.weaponType = WeaponType.JUMP;
                     worm.jump();
                  }
               }
               else
               {
                  SoundManager.getInstance().playSound("tank_shoot");
                  if(_bUserTurn)
                  {
                     _smcClockPlayer.stopCount();
                  }
                  else
                  {
                     _smcClockEnemy.stopCount();
                  }
                  setX = -worm.x + stage.stageWidth / 2;
                  setY = -worm.y + stage.stageHeight / 2;
                  Tweener.addTween(_spViewScreen,{
                     "x":setX,
                     "y":setY,
                     "time":1,
                     "onComplete":onBulletFlow,
                     "onCompleteParams":[worm,cashe.@an,cashe.@pw,cashe.@arm,type]
                  });
                  _cMinimap.update(setX,setY);
                  Tweener.addTween(_cBackGround,{
                     "x":setX * _nKoeffX,
                     "y":setY * _nKoeffY,
                     "time":0.5
                  });
               }
               break;
            case "ws":
               status = cashe.worm;
               i = status.length();
               while(i--)
               {
                  worm = getWorm(status[i].@wid);
                  if(worm)
                  {
                     worm.health = int(status[i].@st);
                     worm.x = int(status[i].@x) / 10;
                     worm.y = int(status[i].@y) / 10;
                  }
               }
               i = int(_aPlayerUnit.length);
               while(i--)
               {
                  worm = _aPlayerUnit[i].gameObject;
                  if(status.(@wid == worm.id).toXMLString().length == 0)
                  {
                     worm.health = 0;
                  }
               }
               i = int(_aEnemyUnit.length);
               while(i--)
               {
                  worm = _aEnemyUnit[i].gameObject;
                  if(status.(@wid == worm.id).toXMLString().length == 0)
                  {
                     worm.health = 0;
                  }
               }
               onUpdateUserBar();
               onNormalize();
               break;
            case "mv":
               _dKey[uint(cashe.@dir)] = int(cashe.@ac) == 0 ? true : false;
               type = GameSettings.uid == int(cashe.@uid) ? UserType.USER : UserType.ENEMY;
               worm = getWorm(cashe.@wid,type);
               _cPlayViewObject = worm;
               break;
            case "lv":
            case "go":
               if(int(cashe.@r) == 0)
               {
                  reasonTemp = "1";
               }
               else if(int(cashe.@r) == 1)
               {
                  reasonTemp = "0";
               }
               else
               {
                  reasonTemp = cashe.@r;
               }
               sendGameOver(reasonTemp);
         }
      }
      
      private function onGameInit(param1:Event = null) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,onGameInit);
         ConnectionManager.getInstance().addEventListener(GameEvent.MP_MESSAGE_RECIEVE,onAcceptPacket);
         _btHelp.addEventListener(MouseEvent.MOUSE_DOWN,onShowHelp,false,0,true);
         _sbtWaitingScreen.visible = Boolean(GameSettings.mode);
         if(GameSettings.mode != GameMode.SINGLE)
         {
            sendToServer(XML("<rp bid=\'" + GameSettings.bid + "\' />"));
         }
         addEventListener(Event.ENTER_FRAME,onWorldUpdate);
      }
      
      private function preCreateLevel(param1:ProjectEvent) : void
      {
         CLogger.trace("preCreateLevel " + preCreateLevel);
         _levelIsOver = true;
         _cMinimap.unloadAll();
         EventManager.getInstance().removeEventListener("START_NEW_LEVEL",preCreateLevel);
         if(_nCurrentLevel + 1 >= 2)
         {
            if(GameSettings.mode == GameMode.MULTI && _bUserTurn)
            {
               CTimeout.timeout(sendNewRound,2000,[0]);
               CTimeout.timeout(sendGameOver,2000);
            }
            else if(GameSettings.mode == GameMode.SINGLE)
            {
               CTimeout.timeout(sendGameOver,2000);
            }
            _bGameOver = true;
            return;
         }
         if(GameSettings.mode == GameMode.SINGLE)
         {
            CTimeout.timeout(createLevel,2000);
         }
         else if(_bUserTurn)
         {
            CTimeout.timeout(sendNewRound,2000,[1]);
         }
      }
      
      private function findPointForFire(param1:*, param2:Array = null) : Object
      {
         var _loc3_:Point = null;
         var _loc4_:MovieClip = null;
         var _loc10_:* = undefined;
         var _loc11_:MovieClip = null;
         var _loc12_:Bitmap = null;
         var _loc13_:Rectangle = null;
         if(!param2)
         {
            _loc3_ = new Point(_cPlayViewObject.x,_cPlayViewObject.y);
         }
         else
         {
            if(param2.length == 0)
            {
               trace("ARRAY IS EMPTY!");
               return {
                  "x":0,
                  "y":0
               };
            }
            _loc10_ = param2.shift();
            _loc3_ = new Point(_loc10_.x,_loc10_.y);
            _loc11_ = new testcircle();
            _loc11_.x = _loc3_.x;
            _loc11_.y = _loc3_.y;
            _loc11_.scaleX = _loc11_.scaleY = 2;
            _spViewScreen.addChild(_loc11_);
         }
         var _loc5_:Point = new Point(param1.x,param1.y);
         UtilsFly.calcTrajectory(_loc3_,_loc5_);
         var _loc6_:Array = new Array();
         _loc6_ = UtilsFly.aPoints;
         var _loc7_:int = int(_loc6_.length);
         var _loc8_:* = int(_loc7_ - 2);
         while(_loc8_ > 0)
         {
            _loc4_ = new testcircle();
            _loc4_.x = _loc6_[_loc8_].x;
            _loc4_.y = _loc6_[_loc8_].y;
            _spViewScreen.addChild(_loc4_);
            _loc4_.visible = false;
            if(_loc11_)
            {
               _loc11_.visible = false;
            }
            _loc12_ = drawScreenShot(_spViewScreen,100,100,_loc6_[_loc8_].x,_loc6_[_loc8_].y);
            _loc4_.visible = true;
            if(_loc11_)
            {
               _loc11_.visible = true;
            }
            _loc13_ = Collision.getCollision(_loc4_,_loc12_);
            _spViewScreen.removeChild(_loc12_);
            if(Boolean(_loc13_) && _loc13_.size.length > 0)
            {
               trace(_loc8_ + " TRUE");
               if(!param2)
               {
                  param2 = new Array();
                  param2 = findControlPoints();
               }
               findPointForFire(param1,param2);
               return {
                  "x":0,
                  "y":0
               };
            }
            trace(_loc8_ + " FALSE");
            _loc8_--;
         }
         trace("THIS POINT " + _loc10_.platformId);
         var _loc9_:Boolean = ifWormCanJump(_loc10_);
         trace("I CAN JUMP " + _loc9_);
         _loc4_ = new testcircle();
         _loc4_.x = _loc10_.x;
         _loc4_.y = _loc10_.y;
         _loc4_.scaleX = _loc4_.scaleY = 4;
         _spViewScreen.addChild(_loc4_);
         return {
            "x":_loc10_.x,
            "y":_loc10_.y
         };
      }
      
      private function sendToServer(param1:XML) : void
      {
         if(GameSettings.mode == GameMode.SINGLE)
         {
            return;
         }
         param1.@bid = GameSettings.bid;
         ConnectionManager.getInstance().dispatchEvent(new GameEvent(GameEvent.MP_MESSAGE_SEND,param1));
      }
      
      private function recievePause(param1:ProjectEvent) : void
      {
         CLogger.trace("GAME :: recievePause");
         pause(param1._oMessage);
      }
      
      private function findControlPoints() : Array
      {
         var _loc4_:int = 0;
         var _loc5_:* = undefined;
         var _loc1_:Array = new Array();
         var _loc2_:int = int(_aGround.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_aGround[_loc3_]["cp" + 1])
            {
               _loc4_ = 1;
               while(_loc4_ <= 3)
               {
                  _loc5_ = _aGround[_loc3_]["cp" + _loc4_];
                  _loc5_.x = _aGround[_loc3_].x + _loc5_.x;
                  _loc5_.y = _aGround[_loc3_].y + _loc5_.y;
                  _loc5_.dist = Math.round(GeomMath.getDistance(_loc5_,_cPlayViewObject));
                  _loc5_.edge = _loc4_ != 2 ? 1 : 0;
                  _loc5_.platformId = _loc3_;
                  _loc1_.push(_loc5_);
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         _loc1_.sortOn("dist",Array.NUMERIC);
         trace(_loc1_[0].dist,_loc1_[1].dist,_loc1_[2].dist,_loc1_[3].dist);
         return _loc1_;
      }
      
      private function updateEnemyGameObject() : void
      {
         var _loc2_:GameObjectContainer = null;
         var _loc3_:Bitmap = null;
         var _loc4_:BitmapData = null;
         var _loc5_:Bitmap = null;
         var _loc6_:Bitmap = null;
         var _loc7_:Rectangle = null;
         var _loc8_:* = undefined;
         var _loc9_:Player = null;
         var _loc1_:* = 0;
         while(_loc1_ < _aEnemyUnit.length)
         {
            _loc2_ = GameObjectContainer(_aEnemyUnit[_loc1_]);
            _loc2_.render();
            if(_loc2_.gameObject.y > _nWorldHeight + SCREEN_HEIGHT)
            {
               _cPlayViewObject = _loc2_.gameObject;
               return;
            }
            if(_loc2_.renderState)
            {
               GameEngineUtils.setVisibleToObjects(_aKits,false);
               GameEngineUtils.setVisibleToObjects(_aPlayerUnit,false);
               GameEngineUtils.setVisibleToObjects(_aEnemyUnit,false);
               _loc2_.gameObject.visible = false;
               _loc3_ = drawScreenShot(_spViewScreen,200,200,_loc2_.gameObject.x,_loc2_.gameObject.y);
               GameEngineUtils.setVisibleToObjects(_aKits,true);
               GameEngineUtils.setVisibleToObjects(_aPlayerUnit,true);
               GameEngineUtils.setVisibleToObjects(_aEnemyUnit,true);
               _loc2_.gameObject.visible = true;
               _loc4_ = new BitmapData(_loc2_.gameObject._smcWheels.width,_loc2_.gameObject._smcWheels.height / 2,false);
               _loc4_.draw(_loc2_.gameObject._smcWheels);
               _loc5_ = new Bitmap(_loc4_);
               _loc6_ = new Bitmap(_loc4_);
               _loc5_.x = _loc2_.gameObject.x - 45;
               _loc5_.y = _loc2_.gameObject.y + 8;
               _loc6_.x = _loc2_.gameObject.x - 45;
               _loc6_.y = _loc2_.gameObject.y + 8 + _loc2_.gameObject._smcWheels.height / 2;
               _spViewScreen.addChild(_loc5_);
               _spViewScreen.addChild(_loc6_);
               _loc7_ = Collision.getCollision(_loc5_,_loc3_);
               if((Boolean(_loc7_)) && _loc7_.size.length > 0)
               {
                  _loc2_.renderState = true;
                  _loc2_.gameObject.y -= 1.5 * (_loc2_.gameObject.y - _prevY);
                  _loc2_.gameObject.x -= 1.5 * (_loc2_.gameObject.x - _prevX);
                  _loc2_.reset();
                  _loc2_.render();
                  data = null;
               }
               else
               {
                  _prevX = _loc2_.gameObject.x;
                  _prevY = _loc2_.gameObject.y;
                  _loc7_ = Collision.getCollision(_loc6_,_loc3_);
                  if((Boolean(_loc7_)) && _loc7_.size.length > 0)
                  {
                     _loc2_.renderState = false;
                     _loc2_.gameObject.y -= _loc7_.height - 5;
                     _loc2_.reset();
                     if(_loc2_.gameObject.weaponType == WeaponType.JUMP)
                     {
                        _loc2_.gameObject.endFly();
                        _loc8_ = Math.random() > 0.5 ? -200 : 200;
                        _loc9_ = getWorm(_oTarget.id,UserType.USER);
                        CTimeout.timeout(AiShoot,1000,[_loc9_.x + int(_loc8_ / 2 * Math.random()),_loc9_.y,GameEngineUtils.getVacantWeapon(Player(_loc2_.gameObject)),Player(_loc2_.gameObject).id,Player(_loc2_.gameObject).type,levelNumberToCreate]);
                     }
                     data = null;
                  }
               }
               onUpdateViewPanel(_loc2_.gameObject);
               _spViewScreen.removeChild(_loc3_);
               _spViewScreen.removeChild(_loc6_);
               _spViewScreen.removeChild(_loc5_);
            }
            _loc1_++;
         }
      }
      
      private function sendNewRound(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:XML = <ro/>;
         _loc2_.@go = param1;
         _loc2_.@rn = _nCurrentLevel;
         if(param1 == 0)
         {
            _loc3_ = _cPlayerBar.score > _cEnemyBar.score ? "0" : "1";
            _loc2_.@gor = _loc3_;
         }
         else
         {
            _loc2_.@gor = 0;
         }
         sendToServer(_loc2_);
      }
      
      private function onOverScrollFrame(param1:PlayerEvent) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < _aPlayerUnit.length)
         {
            Player(_aPlayerUnit[_loc2_].gameObject).onStopDrawPathOutOfSreen(null);
            _loc2_++;
         }
      }
      
      private function removeEnemy(param1:int) : void
      {
         var _loc2_:Player = GameObjectContainer(_aEnemyUnit[param1]).gameObject;
         removeWorm(_loc2_);
         _aEnemyUnit[param1] = null;
         _aEnemyUnit.splice(param1,1);
      }
      
      private function onDownKey(param1:KeyboardEvent) : void
      {
         var _loc2_:XML = null;
         if(_bKeyPressed)
         {
            return;
         }
         _bKeyPressed = true;
         _dKey[param1.keyCode] = true;
         if(GameSettings.mode == GameMode.MULTI && Boolean(_cPlayViewObject))
         {
            _loc2_ = <mv/>;
            _loc2_.@wid = Player(_cPlayViewObject).id;
            _loc2_.@dir = param1.keyCode;
            _loc2_.@ac = 0;
            CLogger.trace("onDownKey " + _loc2_.toXMLString());
            sendToServer(_loc2_);
         }
      }
      
      private function getWorm(param1:int, param2:int = -1) : Player
      {
         var _loc4_:Player = null;
         var _loc3_:* = int(_aPlayerUnit.length);
         while(_loc3_--)
         {
            _loc4_ = GameObjectContainer(_aPlayerUnit[_loc3_]).gameObject;
            if(param1 == _loc4_.id)
            {
               return _loc4_;
            }
         }
         _loc3_ = int(_aEnemyUnit.length);
         while(_loc3_--)
         {
            _loc4_ = GameObjectContainer(_aEnemyUnit[_loc3_]).gameObject;
            if(param1 == _loc4_.id)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      private function updateKit() : void
      {
         var _loc1_:CBonus = null;
         var _loc2_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc6_:Bitmap = null;
         var _loc7_:Rectangle = null;
         var _loc3_:int = 0;
         while(_loc3_ < _aKits.length)
         {
            _loc1_ = _aKits[_loc3_];
            if(Boolean(_loc1_) && _spViewScreen.contains(_loc1_))
            {
               _loc4_ = 0;
               while(_loc4_ < _aPlayerUnit.length)
               {
                  if(GeomMath.getDistance(_loc1_,_aPlayerUnit[_loc4_].gameObject) <= 40)
                  {
                     if(_loc1_.type == CBonusType.MINE_WEAPON)
                     {
                        _loc5_ = new mineExplosion();
                        _loc5_.addEventListener(Event.ENTER_FRAME,check);
                        _loc5_.x = _loc1_.x;
                        _loc5_.y = _loc1_.y;
                        _spViewScreen.addChild(_loc5_);
                     }
                     GameEngineUtils.setBonus(_aPlayerUnit[_loc4_].gameObject,_loc1_);
                     removeKit(_loc1_);
                     onUpdateUserBar();
                     return;
                  }
                  _loc4_++;
               }
               _loc4_ = 0;
               while(_loc4_ < _aEnemyUnit.length)
               {
                  if(GeomMath.getDistance(_loc1_,_aEnemyUnit[_loc4_].gameObject) <= 40)
                  {
                     if(_loc1_.type == CBonusType.MINE_WEAPON)
                     {
                        _loc5_ = new mineExplosion();
                        _loc5_.addEventListener(Event.ENTER_FRAME,check);
                        _loc5_.x = _loc1_.x;
                        _loc5_.y = _loc1_.y;
                        _spViewScreen.addChild(_loc5_);
                     }
                     GameEngineUtils.setBonus(_aEnemyUnit[_loc4_].gameObject,_loc1_);
                     removeKit(_loc1_);
                     onUpdateUserBar();
                     return;
                  }
                  _loc4_++;
               }
               if(_bGroundChanged)
               {
                  GameEngineUtils.setVisibleToObjects(_aKits,false);
                  GameEngineUtils.setVisibleToObjects(_aPlayerUnit,false);
                  GameEngineUtils.setVisibleToObjects(_aEnemyUnit,false);
                  _loc6_ = drawScreenShot(_spViewScreen,200,200,_loc1_.x,_loc1_.y);
                  GameEngineUtils.setVisibleToObjects(_aKits,true);
                  GameEngineUtils.setVisibleToObjects(_aPlayerUnit,true);
                  GameEngineUtils.setVisibleToObjects(_aEnemyUnit,true);
                  _loc7_ = Collision.getCollision(_loc1_,_loc6_);
                  if((Boolean(_loc7_)) && _loc7_.size.length > 0)
                  {
                     _loc1_.render = false;
                  }
                  else
                  {
                     _loc1_.render = true;
                  }
                  _spViewScreen.removeChild(_loc6_);
                  if(_loc1_.render)
                  {
                     _loc1_.y += 5;
                  }
               }
            }
            _loc3_++;
         }
         _cMinimap.updateKits(_aKits);
      }
      
      private function sendGameOver(param1:String = null) : void
      {
         SoundManager.getInstance().playSound("end_game");
         _smcClockPlayer.removeEventListener("TIME_IS_OVER",nextTurn);
         _smcClockEnemy.removeEventListener("TIME_IS_OVER",nextTurn);
         var _loc2_:String = _cPlayerBar.score > _cEnemyBar.score ? "0" : "1";
         _loc2_ = param1 ? param1 : _loc2_;
         ConnectionManager.getInstance().dispatchEvent(new GameEvent(GameEvent.GAME_OVER,{
            "score":_cPlayerBar.score,
            "oppScore":_cEnemyBar.score,
            "result":_loc2_
         }));
      }
      
      protected function onUpdateUserBar() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Number = 0;
         var _loc3_:Number = 0;
         _loc1_ = 0;
         while(_loc1_ < _aEnemyUnit.length)
         {
            _loc3_ += GameObjectContainer(_aEnemyUnit[_loc1_]).gameObject.health;
            _loc1_++;
         }
         _cEnemyBar.health = _loc3_;
         _loc1_ = 0;
         while(_loc1_ < _aPlayerUnit.length)
         {
            _loc2_ += GameObjectContainer(_aPlayerUnit[_loc1_]).gameObject.health;
            _loc1_++;
         }
         _cPlayerBar.health = _loc2_;
         _cPlayerBar.score = Math.floor((_cEnemyBar.maxHealth - _loc3_) * GameEngineUtils.HEALTH_COST + _nPlayerLastScore);
         _cEnemyBar.score = Math.floor((_cPlayerBar.maxHealth - _loc2_) * GameEngineUtils.HEALTH_COST + _nEnemyLastScore);
      }
      
      private function onWorldUpdate(param1:Event) : void
      {
         var dx:Number = NaN;
         var cont:GameObjectContainer = null;
         var e:Event = param1;
         if(_bGameOver)
         {
            return;
         }
         if(!_cPlayViewObject && _bExplosionDone)
         {
            updateKit();
            updatePlayerGameObject(_aPlayerUnit);
            updatePlayerGameObject(_aEnemyUnit);
            waitingForTurnIsEnd();
            return;
         }
         if(_cPlayViewObject is Player)
         {
            dx = 0;
            if(_dKey[Keyboard.RIGHT])
            {
               dx = 5;
               Player(_cPlayViewObject).turretTurn(Player.DIRECTION_RIGHT);
            }
            if(_dKey[Keyboard.LEFT])
            {
               dx = -5;
               Player(_cPlayViewObject).turretTurn(Player.DIRECTION_LEFT);
            }
            cont = getGameObject(Player(_cPlayViewObject).id,UserType.USER);
            if(dx != 0 && (Boolean(!cont) || Boolean(cont && !cont.renderState)))
            {
               _cPlayViewObject.x += dx;
               if(cont)
               {
                  cont.reset();
                  cont.renderState = true;
               }
            }
            if(Boolean(data) && data.weapon == WeaponType.JUMP)
            {
               try
               {
                  getGameObject(Player(_cPlayViewObject).id,_bUserTurn ? UserType.USER : UserType.ENEMY).renderState = true;
                  _cMinimap.clearPath();
                  Player(_cPlayViewObject).update();
               }
               catch(e:*)
               {
                  CLogger.trace("MP ERROR WORM IS OUTSIDE THE SCREEN");
               }
            }
            updateKit();
            updatePlayerGameObject(_aPlayerUnit);
            updatePlayerGameObject(_aEnemyUnit);
            if(_cPlayViewObject.x < -SCREEN_WIDTH || _cPlayViewObject.x > _nWorldWidth + SCREEN_WIDTH || (_cPlayViewObject.y < -SCREEN_HEIGHT || _cPlayViewObject.y > _nWorldHeight + SCREEN_HEIGHT))
            {
               if(!_bIsOutOfSreen)
               {
                  Player(_cPlayViewObject).health = 0;
                  _iPlayerSelected = (_iPlayerSelected + 1) % _aPlayerUnit.length;
                  onUpdateUserBar();
                  changeViewObject();
                  _bIsOutOfSreen = true;
                  onNormalize();
                  _cPlayViewObject = null;
                  _bExplosionDone = true;
               }
            }
            else
            {
               _bIsOutOfSreen = false;
            }
         }
         if(Boolean(_cPlayViewObject) && _cPlayViewObject is Bullet)
         {
            updateBullet();
            if(_cBullet.visible)
            {
               onUpdateViewPanel(_cPlayViewObject);
            }
         }
         _cMinimap.renderEnemyUnits(_aEnemyUnit);
         _cMinimap.renderPlayerUnits(_aPlayerUnit);
      }
      
      private function removeLife(param1:ProjectEvent) : void
      {
         EventManager.getInstance().removeEventListener("REMOVE_LIFE",removeLife);
         if(_bUserTurn)
         {
            var _loc3_:Number = _nPlayerLives - 1;
            _nPlayerLives = _loc3_;
         }
         else
         {
            _loc3_ = _nEnemyLives - 1;
            _nEnemyLives = _loc3_;
         }
         if(_nPlayerLives < 3)
         {
            _cPlayerBar._smcLifeIndicator["_smcLife" + _nPlayerLives].gotoAndStop(2);
         }
         if(_nEnemyLives < 3)
         {
            _cEnemyBar._smcLifeIndicator["_smcLife" + _nEnemyLives].gotoAndStop(2);
         }
         if((_nPlayerLives <= 0 || _nEnemyLives <= 0) && _bUserTurn)
         {
            if(GameSettings.mode == GameMode.MULTI && _bUserTurn)
            {
               CTimeout.timeout(sendNewRound,2000,[0]);
               CTimeout.timeout(sendGameOver,2001);
            }
            else if(GameSettings.mode == GameMode.SINGLE)
            {
               CTimeout.clearTimeout();
               CTimeout.timeout(sendGameOver,2000);
            }
            _bGameOver = true;
         }
      }
      
      private function removeKit(param1:CBonus) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < _aKits.length)
         {
            if(_aKits[_loc2_].id == param1.id)
            {
               _aKits[_loc2_].render = false;
               _spViewScreen.removeChild(_aKits[_loc2_]);
               _aKits.splice(_loc2_,1);
               return;
            }
            _loc2_++;
         }
      }
      
      protected function onUpdateViewPanel(param1:DisplayObject) : void
      {
         var setX:Number = NaN;
         var setY:Number = NaN;
         var target:DisplayObject = param1;
         if(!target)
         {
            return;
         }
         setX = -target.x + stage.stageWidth / 2;
         setY = -target.y + stage.stageHeight / 2;
         Tweener.addTween(_spViewScreen,{
            "x":setX,
            "y":setY,
            "time":1,
            "onComplete":function():*
            {
               _cMinimap.update(setX,setY);
               onRenderWorld();
            }
         });
         Tweener.addTween(_cBackGround,{
            "x":setX * _nKoeffX,
            "y":setY * _nKoeffY,
            "time":1
         });
      }
      
      private function removeWorm(param1:Player) : void
      {
         param1._cMenuWeapon.destroy();
         param1.active = false;
         param1.removeEventListener(PlayerEvent.MENU_OPEN,onPlayerSelected);
         param1.removeEventListener(PlayerEvent.PRE_PUSH_BULLET,onInitBulletPush);
         param1.removeEventListener(PlayerEvent.PUSH_BULLET,onBulletPush);
         _spViewScreen.removeChild(param1);
      }
      
      protected function getGameObject(param1:int, param2:int) : GameObjectContainer
      {
         var _loc4_:GameObjectContainer = null;
         var _loc3_:* = int(_aPlayerUnit.length);
         while(_loc3_--)
         {
            _loc4_ = GameObjectContainer(_aPlayerUnit[_loc3_]);
            if(_loc4_.gameObject.id == param1)
            {
               return _loc4_;
            }
         }
         _loc3_ = int(_aEnemyUnit.length);
         while(_loc3_--)
         {
            _loc4_ = GameObjectContainer(_aEnemyUnit[_loc3_]);
            if(_loc4_.gameObject.id == param1)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      private function createLevel(param1:int = -1) : void
      {
         var i:int;
         var gameObject:Player = null;
         var levelGround:XMLList = null;
         var levelUnit:XMLList = null;
         var platform:WorldBaseItem = null;
         var flip:String = null;
         var container:GameObjectContainer = null;
         var unit:Player = null;
         var levNum:int = param1;
         _levelIsOver = false;
         EventManager.getInstance().addEventListener("START_NEW_LEVEL",preCreateLevel);
         if(GameSettings.mode == GameMode.SINGLE)
         {
            var _loc4_:int = int(_nCurrentLevel + 1);
            _nCurrentLevel = _loc4_;
            levNum = int(levelNumsTmp[_nCurrentLevel]);
         }
         CLogger.trace("createLevel " + _nCurrentLevel);
         _nPlayerLastScore = _cPlayerBar.score;
         _nEnemyLastScore = _cEnemyBar.score;
         _cMinimap.unloadAll();
         _cMinimap.removeEventListener(MapEvent.MINI_MAP_CHANGE,onChangeWolrdPosition);
         i = 0;
         i = _aPlayerUnit ? int(_aPlayerUnit.length) : 0;
         while(i--)
         {
            gameObject = GameObjectContainer(_aPlayerUnit[i]).gameObject;
            removeWorm(gameObject);
         }
         i = _aEnemyUnit ? int(_aEnemyUnit.length) : 0;
         while(i--)
         {
            gameObject = GameObjectContainer(_aEnemyUnit[i]).gameObject;
            removeWorm(gameObject);
         }
         i = _aGround ? int(_aGround.length) : 0;
         while(i--)
         {
            trace(_aGround[i]);
            _spViewScreen.removeChild(_aGround[i]);
         }
         if(_cViewPanelControl)
         {
            _cViewPanelControl.removeListeners();
            _cViewPanelControl.removeEventListener(MapEvent.MINI_MAP_CHANGE,onUpdateMiniMap);
            _cViewPanelControl.removeEventListener(PlayerEvent.STOP_DRAW_PATH,onOverScrollFrame);
            removeChild(_cViewPanelControl);
         }
         _cPlayViewObject = null;
         if(_cBullet)
         {
            _cBullet.destroy();
            _cBullet.clearMe();
            _spViewScreen.removeChild(_cBullet);
         }
         levelNumberToCreate = levNum == -1 ? _nCurrentLevel : levNum;
         _nWorldWidth = levelList.(@id == levelNumberToCreate).@width;
         _nWorldHeight = levelList.(@id == levelNumberToCreate).@height;
         levelGround = levelList.(@id == levelNumberToCreate).ground;
         _aGround = [];
         i = 0;
         while(i < levelGround.length())
         {
            platform = new WorldBaseItem();
            flip = String(levelGround[i].@flipH) != "" ? String(levelGround[i].@flipH) : "false";
            platform.setBodyBitmap(String(levelGround[i].@link),flip);
            platform.x = levelGround[i].@x;
            platform.y = levelGround[i].@y;
            _spViewScreen.addChild(platform);
            _aGround.push(platform);
            i++;
         }
         _cBullet = new Bullet();
         _cBullet.visible = false;
         _spViewScreen.addChild(_cBullet);
         levelUnit = levelList.(@id == levelNumberToCreate).worms.worm;
         _aPlayerUnit = [];
         _aEnemyUnit = [];
         _cPlayerBar.maxHealth = 0;
         _cEnemyBar.maxHealth = 0;
         i = 0;
         while(i < levelUnit.length())
         {
            container = new GameObjectContainer();
            unit = new Player();
            unit.id = levelUnit[i].@id;
            unit.bigRocketsAmmo = levelTmp.getWeaponsByType(levelNumberToCreate,WeaponType.BIG_ROCKET);
            unit.blackHoleAmmo = levelTmp.getWeaponsByType(levelNumberToCreate,WeaponType.BLACK_HOLE);
            unit.laserAmmo = levelTmp.getWeaponsByType(levelNumberToCreate,WeaponType.LASER);
            unit.minesAmmo = levelTmp.getWeaponsByType(levelNumberToCreate,WeaponType.MINE);
            unit.addEventListener(PlayerEvent.PRE_PUSH_BULLET,onInitBulletPush);
            unit.addEventListener(PlayerEvent.PUSH_BULLET,onBulletPush);
            _prevX = unit.x = levelUnit[i].@x;
            _prevY = unit.y = levelUnit[i].@y;
            _spViewScreen.addChild(unit);
            container.gameObject = unit;
            container.renderState = true;
            container.reset();
            unit.type = int(levelUnit[i].@type);
            if(_bCreator == "0")
            {
               unit.type = unit.type == 0 ? 1 : 0;
            }
            if(unit.type == UserType.USER)
            {
               unit.active = true;
               unit.addEventListener(PlayerEvent.MENU_OPEN,onPlayerSelected);
               _cPlayerBar.maxHealth += Number(unit.health);
               _aPlayerUnit.push(container);
            }
            else
            {
               unit.active = false;
               _cEnemyBar.maxHealth += Number(unit.health);
               _aEnemyUnit.push(container);
            }
            i++;
         }
         removeAllKits();
         addKit(levelNumberToCreate);
         onUpdateUserBar();
         _cMinimap.unloadAll();
         _cMinimap.map(_spViewScreen,_nWorldWidth,_nWorldHeight);
         _cMinimap.ground = _aGround;
         _cMinimap.render();
         _cMinimap.renderEnemyUnits(_aEnemyUnit);
         _cMinimap.renderPlayerUnits(_aPlayerUnit);
         _cMinimap.addEventListener(MapEvent.MINI_MAP_CHANGE,onChangeWolrdPosition);
         _nKoeffX = _nWorldWidth / _cBackGround.width;
         _nKoeffY = _nWorldHeight / _cBackGround.height;
         _cViewPanelControl = new ControlPanel(_spViewScreen,_nWorldWidth,_nWorldHeight);
         _cViewPanelControl.addEventListener(PlayerEvent.STOP_DRAW_PATH,onOverScrollFrame);
         _cViewPanelControl.borderWidth = 10;
         _cViewPanelControl.addEventListener(MapEvent.MINI_MAP_CHANGE,onUpdateMiniMap);
         addChild(_cViewPanelControl);
         onRenderWorld();
         _cPlayViewObject = _aPlayerUnit[_iPlayerSelected].gameObject;
         if(GameSettings.mode == GameMode.SINGLE)
         {
            sendToLocal(<tc t="1"/>);
         }
      }
      
      protected function onNormalize() : void
      {
         var _loc1_:Player = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _aPlayerUnit.length)
         {
            _loc1_ = GameObjectContainer(_aPlayerUnit[_loc2_]).gameObject;
            if(_loc1_.health <= 0)
            {
               removePlayer(_loc2_);
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < _aEnemyUnit.length)
         {
            _loc1_ = GameObjectContainer(_aEnemyUnit[_loc2_]).gameObject;
            if(_loc1_.health <= 0)
            {
               removeEnemy(_loc2_);
            }
            _loc2_++;
         }
      }
      
      private function pause(param1:Boolean, param2:Boolean = true) : void
      {
         if(GameSettings.mode == GameMode.MULTI)
         {
            return;
         }
         if(param1)
         {
            _smcClockEnemy.pause();
            _smcClockPlayer.pause();
            removeEventListener(Event.ENTER_FRAME,onWorldUpdate);
            if(messWindow)
            {
               messWindow.stop();
            }
         }
         else
         {
            _smcClockEnemy.resume();
            _smcClockPlayer.resume();
            addEventListener(Event.ENTER_FRAME,onWorldUpdate);
            if(messWindow)
            {
               messWindow.play();
            }
         }
         if(param2)
         {
            CTimeout.pause(param1);
         }
      }
      
      private function drawScreenShot(param1:*, param2:Number, param3:Number, param4:Number, param5:Number) : Bitmap
      {
         param4 -= param2 / 2;
         param5 -= param3 / 2;
         var _loc6_:Matrix = new Matrix();
         var _loc7_:BitmapData = new BitmapData(param2,param3,true,0);
         _loc6_.translate(-param4,-param5);
         _loc6_.scale(1,1);
         _loc7_.draw(param1,_loc6_,null,null,new Rectangle(0,0,param2,param3),true);
         var _loc8_:Bitmap = new Bitmap(_loc7_);
         _loc8_.x = param4;
         _loc8_.y = param5;
         param1.addChild(_loc8_);
         return _loc8_;
      }
   }
}

