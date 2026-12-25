package com.arkadium.worms.game.player
{
   public class GameObjectContainer
   {
      
      private var _nStartX:Number;
      
      private var _nStartY:Number;
      
      private var _nTimeStep:Number = 0.25;
      
      private var _nRenderTime:Number;
      
      private var _cGameObject:Player;
      
      private var _bRenderState:Boolean;
      
      private var _nGravity:Number = 10;
      
      public function GameObjectContainer()
      {
         super();
         _nRenderTime = 0;
         _bRenderState = true;
         _cGameObject = null;
      }
      
      public function get gameObject() : Player
      {
         return _cGameObject;
      }
      
      public function set gameObject(param1:Player) : void
      {
         _cGameObject = param1;
      }
      
      public function get time() : Number
      {
         return _nRenderTime;
      }
      
      public function reset() : void
      {
         _nRenderTime = 0;
         if(_cGameObject)
         {
            _nStartX = _cGameObject.x;
            _nStartY = _cGameObject.y;
            _cGameObject.angle = 0;
            _cGameObject.power = 0;
         }
      }
      
      public function render() : void
      {
         if(Boolean(_cGameObject) && _bRenderState)
         {
            _nRenderTime += _nTimeStep;
            _cGameObject.x = _nStartX + _cGameObject.power * _nRenderTime * Math.cos(_cGameObject.angle);
            _cGameObject.y = _nStartY + _cGameObject.power * _nRenderTime * Math.sin(_cGameObject.angle) + _nGravity * Math.pow(_nRenderTime,2) / 2;
         }
      }
      
      public function set time(param1:Number) : void
      {
         _nRenderTime = param1;
      }
      
      public function get renderState() : Boolean
      {
         return _bRenderState;
      }
      
      public function set renderState(param1:Boolean) : void
      {
         _bRenderState = param1;
      }
   }
}

