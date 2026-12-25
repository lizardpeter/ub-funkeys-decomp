package com.arkadium.worms.game.ui.minimap
{
   import com.arkadium.worms.common.ProjectEvent;
   import com.arkadium.worms.game.bonuses.CBonus;
   import com.arkadium.worms.game.manager.ConnectionManager;
   import com.arkadium.worms.game.player.GameObjectContainer;
   import com.arkadium.worms.game.ui.events.MapEvent;
   import com.arkadium.worms.game.utils.GameEngineUtils;
   import com.arkadium.worms.game.world.WorldBaseItem;
   import external.caurina.transitions.Tweener;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol254")]
   public class MiniMap extends MovieClip
   {
      
      private var _spMask:Sprite;
      
      protected var _aGround:Array = [];
      
      private var _aPlatforms:Array = [];
      
      private const WIDTH_WIN:Number = 204;
      
      private const HEIGHT_WIN:Number = 104;
      
      public var _mcMiniCursor:MovieClip;
      
      private var _cPath:Sprite;
      
      private var _nKoeffX:Number;
      
      private var _nKoeffY:Number;
      
      private var _aPlayerUnits:Array = [];
      
      private var _aEnemyUnits:Array = [];
      
      private var _nMapWidth:Number;
      
      private var _rBounce:Rectangle;
      
      private var _aKits:Array;
      
      private var _cKit:CBonus;
      
      private var _rMap:DisplayObject;
      
      private var _nMapHeight:Number;
      
      public function MiniMap()
      {
         super();
         _mcMiniCursor.buttonMode = true;
         _mcMiniCursor.addEventListener(MouseEvent.MOUSE_DOWN,onStartCursor,false,0,true);
         _rBounce = new Rectangle(_mcMiniCursor.width / 2,_mcMiniCursor.height / 2,WIDTH_WIN - _mcMiniCursor.width,HEIGHT_WIN - _mcMiniCursor.height);
         _cPath = new Sprite();
         addChild(_cPath);
         ConnectionManager.getInstance().addEventListener(ProjectEvent.DRAW_PATH,drawPathAtMiniMap,false,0,true);
      }
      
      public function get ground() : Array
      {
         return _aGround;
      }
      
      public function set ground(param1:Array) : void
      {
         var _loc5_:Bitmap = null;
         unloadAll();
         var _loc2_:Number = WIDTH_WIN;
         var _loc3_:Number = HEIGHT_WIN;
         _aGround = param1.slice();
         var _loc4_:* = int(_aGround.length);
         _aPlatforms = [];
         while(_loc4_--)
         {
            _loc5_ = WorldBaseItem(_aGround[_loc4_]).bitmap;
            _loc5_.x = WorldBaseItem(_aGround[_loc4_]).x / _nKoeffX;
            _loc5_.y = WorldBaseItem(_aGround[_loc4_]).y / _nKoeffY;
            _loc5_.scaleX = 1 / _nKoeffX;
            _loc5_.scaleY = 1 / _nKoeffY;
            addChild(_loc5_);
            _aPlatforms.push(_loc5_);
         }
         addChild(_mcMiniCursor);
         if(_spMask)
         {
            _spMask.graphics.clear();
         }
         else
         {
            _spMask = new Sprite();
         }
         _spMask.graphics.lineStyle(1);
         _spMask.graphics.beginFill(15597568,1);
         _spMask.graphics.drawRoundRect(0,0,_loc2_,_loc3_,10,10);
         _spMask.graphics.endFill();
         addChild(_spMask);
         mask = _spMask;
      }
      
      public function render() : void
      {
         var _loc1_:Graphics = _mcMiniCursor.graphics;
         var _loc2_:Number = 800 / _nKoeffX;
         var _loc3_:Number = 600 / _nKoeffY;
         while(_mcMiniCursor.numChildren != 0)
         {
            _mcMiniCursor.removeChildAt(0);
         }
         _loc1_.clear();
         _loc1_.lineStyle(1,16777215);
         _loc1_.beginFill(0,0);
         _loc1_.drawRect(-_loc2_ / 2,-_loc3_ / 2,_loc2_,_loc3_);
         _loc1_.endFill();
         _mcMiniCursor.filters = [GameEngineUtils.getGlowFilter()];
         _rBounce = new Rectangle(_mcMiniCursor.width / 2,_mcMiniCursor.height / 2,WIDTH_WIN - _mcMiniCursor.width,HEIGHT_WIN - _mcMiniCursor.height);
      }
      
      public function clearPath() : void
      {
         _cPath.graphics.clear();
      }
      
      protected function onCorrection() : void
      {
         _mcMiniCursor.x = Math.max(Math.min(_mcMiniCursor.x,_rBounce.x + _rBounce.width),_rBounce.x);
         _mcMiniCursor.y = Math.max(Math.min(_mcMiniCursor.y,_rBounce.y + _rBounce.height),_rBounce.y);
      }
      
      public function renderPlayerUnits(param1:Array) : void
      {
         var _loc3_:MovieClip = null;
         removeUnits(_aPlayerUnits);
         _aPlayerUnits = [];
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = new PlayerRect();
            _loc3_.x = GameObjectContainer(param1[_loc2_]).gameObject.x / _nKoeffX;
            _loc3_.y = GameObjectContainer(param1[_loc2_]).gameObject.y / _nKoeffY - 3;
            _aPlayerUnits.push(_loc3_);
            addChild(_loc3_);
            _loc2_++;
         }
      }
      
      public function unloadAll() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < _aPlatforms.length)
         {
            removeChild(_aPlatforms[_loc1_]);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _aEnemyUnits.length)
         {
            removeChild(_aEnemyUnits[_loc1_]);
            _loc1_++;
         }
         _loc1_ = 0;
         while(_loc1_ < _aPlayerUnits.length)
         {
            removeChild(_aPlayerUnits[_loc1_]);
            _loc1_++;
         }
         if(_aKits)
         {
            _loc1_ = 0;
            while(_loc1_ < _aKits.length)
            {
               removeChild(_aKits[_loc1_]);
               _loc1_++;
            }
         }
         _cPath.graphics.clear();
         _aKits = [];
         _aEnemyUnits = [];
         _aPlayerUnits = [];
         _aPlatforms = [];
      }
      
      private function onStopCursor(param1:MouseEvent = null) : void
      {
         _mcMiniCursor.stopDrag();
         _mcMiniCursor.removeEventListener(MouseEvent.MOUSE_UP,onStopCursor);
         stage.removeEventListener(MouseEvent.MOUSE_UP,onStopCursor);
         removeEventListener(MouseEvent.MOUSE_UP,onStopCursor);
         removeEventListener(MouseEvent.MOUSE_MOVE,onMapSelect);
         stage.removeEventListener(MouseEvent.MOUSE_MOVE,onMapSelect);
      }
      
      public function update(param1:Number, param2:Number) : void
      {
         Tweener.removeTweens(_mcMiniCursor);
         Tweener.addTween(_mcMiniCursor,{
            "x":-param1 / _nKoeffX + _mcMiniCursor.width / 2,
            "y":-param2 / _nKoeffY + _mcMiniCursor.height / 2,
            "time":0.5,
            "onUpdate":onCorrection
         });
      }
      
      private function removeUnits(param1:Array) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            if(Boolean(param1[_loc2_]) && contains(param1[_loc2_]))
            {
               removeChild(param1[_loc2_]);
            }
            _loc2_++;
         }
      }
      
      private function drawPathAtMiniMap(param1:ProjectEvent) : void
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc2_:Array = param1._oMessage.curvePoints;
         addChild(_cPath);
         _cPath.x = param1._oMessage.startX / _nKoeffX;
         _cPath.y = param1._oMessage.startY / _nKoeffY;
         var _loc3_:Graphics = _cPath.graphics;
         _loc3_.clear();
         _loc3_.lineStyle(2,16777215,0.5);
         _loc3_.moveTo(_loc2_[0].x / _nKoeffX,_loc2_[0].y / _nKoeffY);
         var _loc4_:Number = 1;
         while(_loc4_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc4_].x / _nKoeffX;
            _loc6_ = _loc2_[_loc4_].y / _nKoeffY;
            if(!(_cPath.x + _loc5_ < WIDTH_WIN && _cPath.x + _loc5_ > 0 && _cPath.y + _loc6_ < HEIGHT_WIN && _cPath.y + _loc6_ > 0))
            {
               break;
            }
            _loc3_.lineTo(_loc5_,_loc6_);
            _loc4_++;
         }
      }
      
      public function updateMapBitmaps(param1:Array) : *
      {
      }
      
      public function updateKits(param1:Array) : *
      {
         var _loc2_:CBonus = null;
         var _loc3_:int = 0;
         if(_aKits)
         {
            _loc3_ = 0;
            while(_loc3_ < _aKits.length)
            {
               removeChild(_aKits[_loc3_]);
               _aKits[_loc3_] = null;
               _loc3_++;
            }
         }
         _aKits = [];
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = new CBonus(param1[_loc3_].type);
            _loc2_.id = param1[_loc3_].id;
            addChild(_loc2_);
            _loc2_.scaleX = param1[_loc3_].scaleX / _nKoeffX;
            _loc2_.scaleY = param1[_loc3_].scaleY / _nKoeffY;
            _loc2_.x = param1[_loc3_].x / _nKoeffX;
            _loc2_.y = param1[_loc3_].y / _nKoeffY;
            _aKits.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function set lock(param1:Boolean) : void
      {
         if(param1)
         {
            _mcMiniCursor.removeEventListener(MouseEvent.MOUSE_DOWN,onStartCursor);
         }
         else
         {
            _mcMiniCursor.addEventListener(MouseEvent.MOUSE_DOWN,onStartCursor,false,0,true);
         }
      }
      
      public function map(param1:DisplayObject, param2:Number, param3:Number) : void
      {
         trace("mapWidth  ",param2,"mapHeight   ",param3);
         _rMap = param1;
         _nMapWidth = param2;
         _nMapHeight = param3;
         _nKoeffX = _nMapWidth / WIDTH_WIN;
         _nKoeffY = _nMapHeight / HEIGHT_WIN;
         if(stage)
         {
            render();
         }
      }
      
      private function onMapSelect(param1:MouseEvent) : void
      {
         var _loc2_:Number = (_mcMiniCursor.x - _mcMiniCursor.width / 2) * _nKoeffX;
         var _loc3_:Number = (_mcMiniCursor.y - _mcMiniCursor.height / 2) * _nKoeffY;
         dispatchEvent(new MapEvent(MapEvent.MINI_MAP_CHANGE,_loc2_,_loc3_));
         param1.updateAfterEvent();
      }
      
      private function onStartCursor(param1:MouseEvent) : void
      {
         _mcMiniCursor.startDrag(true,_rBounce);
         if(stage)
         {
            stage.addEventListener(MouseEvent.MOUSE_UP,onStopCursor,false,0,true);
            stage.addEventListener(MouseEvent.MOUSE_MOVE,onMapSelect,false,0,true);
         }
      }
      
      public function renderEnemyUnits(param1:Array) : void
      {
         var _loc3_:MovieClip = null;
         removeUnits(_aEnemyUnits);
         _aEnemyUnits = [];
         var _loc2_:int = 0;
         while(_loc2_ < param1.length)
         {
            _loc3_ = new EnemyRect();
            _loc3_.x = GameObjectContainer(param1[_loc2_]).gameObject.x / _nKoeffX;
            _loc3_.y = GameObjectContainer(param1[_loc2_]).gameObject.y / _nKoeffY - 3;
            _aEnemyUnits.push(_loc3_);
            addChild(_loc3_);
            _loc2_++;
         }
      }
   }
}

