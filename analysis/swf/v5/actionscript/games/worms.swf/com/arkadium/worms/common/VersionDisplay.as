package com.arkadium.worms.common
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol372")]
   public class VersionDisplay extends Sprite
   {
      
      public static const H_KEY:int = 72;
      
      public var _sdtVersionHistory:TextField;
      
      public var _nComboLength:Number;
      
      public var _aCombos:Array;
      
      public var _sVersionText:String;
      
      public var _nKeyDown:Number;
      
      public var _aTriggerCombo:Array;
      
      public var _aKeyDown:Array;
      
      public function VersionDisplay()
      {
         super();
         _aKeyDown = new Array();
         _nKeyDown = 0;
         _sVersionText = "1.0";
         visible = false;
         if(stage)
         {
            init();
         }
         addEventListener(Event.ADDED_TO_STAGE,init);
      }
      
      internal function keyDownListener(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == VersionDisplay.H_KEY && param1.ctrlKey)
         {
            this.visible = true;
            _sdtVersionHistory.text = _sVersionText;
         }
      }
      
      private function init(param1:Event = null) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,init);
         stage.addEventListener(KeyboardEvent.KEY_DOWN,keyDownListener);
         stage.addEventListener(KeyboardEvent.KEY_UP,keyUpListener);
      }
      
      internal function keyUpListener(param1:KeyboardEvent) : void
      {
         this.visible = false;
      }
   }
}

