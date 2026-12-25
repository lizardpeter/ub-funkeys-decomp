package com.arkadium.dominoes
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import gs.TweenMax;
   
   public class MessagePanel extends Sprite
   {
      
      private var _sprMessage:mcMessageWindow;
      
      private var _sprStage:DisplayObjectContainer;
      
      private var _id:int;
      
      private var _tween:TweenMax;
      
      public function MessagePanel($sprStage:DisplayObjectContainer)
      {
         super();
         this._sprStage = $sprStage;
      }
      
      public function onDisappear() : void
      {
         if(this._sprMessage)
         {
            this._sprStage.removeChild(this._sprMessage);
         }
         this._sprMessage = null;
      }
      
      public function show($msg:String = "", $o:Object = null) : void
      {
         var delay:Number;
         if(this._sprMessage)
         {
            try
            {
               this._sprStage.removeChild(this._sprMessage);
               this._sprMessage = null;
            }
            catch(e:*)
            {
            }
            this._tween.clear();
            clearTimeout(this._id);
            this._id = setTimeout(this.show,300,$msg,$o);
            return;
         }
         this._sprMessage = new mcMessageWindow();
         this._sprStage.addChild(this._sprMessage);
         this._sprMessage.rotationX = -20;
         delay = 0.9;
         if(!$o)
         {
            this._sprMessage.x = 400;
            this._sprMessage.y = 300;
         }
         else
         {
            this._sprMessage.x = $o.x;
            this._sprMessage.y = $o.y;
            if($o.delay)
            {
               delay = Number($o.delay);
            }
         }
         this._sprMessage.tfMessage.text = $msg;
         this._tween = TweenMax.to(this._sprMessage,0.2,{
            "alpha":0,
            "z":-100,
            "rotationX":-100,
            "delay":delay,
            "onComplete":this.onDisappear
         });
      }
   }
}

