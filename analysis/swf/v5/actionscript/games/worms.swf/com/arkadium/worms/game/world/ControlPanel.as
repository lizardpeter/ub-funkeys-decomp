package com.arkadium.worms.game.world
{
   import com.arkadium.worms.game.player.events.PlayerEvent;
   import com.arkadium.worms.game.ui.events.MapEvent;
   import flash.display.Graphics;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class ControlPanel extends Sprite
   {
      
      protected var _nWorldWidth:Number;
      
      protected var _nWorldHeight:Number;
      
      private var _nBorderWidth:Number;
      
      private const MAX_OFFSET:Number = 10;
      
      private var _cViewPanel:Sprite;
      
      public function ControlPanel(param1:Sprite, param2:Number, param3:Number)
      {
         super();
         _cViewPanel = param1;
         _nWorldWidth = param2;
         _nWorldHeight = param3;
         borderWidth = 20;
         addEventListener(Event.ADDED_TO_STAGE,render);
      }
      
      public function removeListeners() : void
      {
         removeEventListener(Event.ENTER_FRAME,onChangeMapState);
         removeEventListener(MouseEvent.MOUSE_OUT,onStopMoveViewPanel);
         removeEventListener(MouseEvent.ROLL_OUT,onRollOut);
         removeEventListener(MouseEvent.MOUSE_OVER,onStartMoveViewPanel);
      }
      
      private function onChangeMapState(param1:Event) : void
      {
         if(mouseX > stage.stageWidth - _nBorderWidth)
         {
            _cViewPanel.x -= int((1 - (stage.stageWidth - mouseX) / _nBorderWidth) * MAX_OFFSET);
         }
         if(mouseX < _nBorderWidth)
         {
            _cViewPanel.x += int((1 - mouseX / _nBorderWidth) * MAX_OFFSET);
         }
         if(mouseY > stage.stageHeight - _nBorderWidth)
         {
            _cViewPanel.y -= int((1 - (stage.stageHeight - mouseY) / _nBorderWidth) * MAX_OFFSET);
         }
         if(mouseY < _nBorderWidth)
         {
            _cViewPanel.y += int((1 - mouseY / _nBorderWidth) * MAX_OFFSET);
         }
         dispatchEvent(new MapEvent(MapEvent.MINI_MAP_CHANGE,_cViewPanel.x,_cViewPanel.y));
      }
      
      public function render(param1:Event = null) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,render);
         var _loc2_:Graphics = graphics;
         var _loc3_:Number = stage.stageWidth;
         var _loc4_:Number = stage.stageHeight;
         var _loc5_:Number = _nBorderWidth;
         _loc2_.clear();
         _loc2_.beginFill(13421772,0);
         _loc2_.drawRect(0,0,_loc3_,_loc4_);
         _loc2_.drawRect(_loc5_,_loc5_,_loc3_ - 2 * _loc5_,_loc4_ - 2 * _loc5_);
         _loc2_.endFill();
         buttonMode = true;
         addEventListener(MouseEvent.MOUSE_OVER,onStartMoveViewPanel);
      }
      
      public function set borderWidth(param1:Number) : void
      {
         _nBorderWidth = param1;
         if(stage)
         {
            render();
         }
      }
      
      private function onStopMoveViewPanel(param1:MouseEvent) : void
      {
         removeEventListener(Event.ENTER_FRAME,onChangeMapState);
         removeEventListener(MouseEvent.MOUSE_OUT,onStopMoveViewPanel);
      }
      
      private function onStartMoveViewPanel(param1:MouseEvent) : void
      {
         dispatchEvent(new PlayerEvent(PlayerEvent.STOP_DRAW_PATH,null));
         addEventListener(Event.ENTER_FRAME,onChangeMapState,false,0,true);
         addEventListener(MouseEvent.MOUSE_OUT,onStopMoveViewPanel,false,0,true);
         addEventListener(MouseEvent.ROLL_OUT,onRollOut,false,0,true);
      }
      
      public function set lock(param1:Boolean) : void
      {
         if(param1)
         {
            removeEventListener(MouseEvent.MOUSE_OVER,onStartMoveViewPanel);
         }
         else
         {
            addEventListener(MouseEvent.MOUSE_OVER,onStartMoveViewPanel);
         }
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         removeEventListener(Event.ENTER_FRAME,onChangeMapState);
      }
      
      public function get borderWidth() : Number
      {
         return _nBorderWidth;
      }
   }
}

