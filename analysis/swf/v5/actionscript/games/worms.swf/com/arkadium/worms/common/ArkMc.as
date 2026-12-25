package com.arkadium.worms.common
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class ArkMc extends MovieClip
   {
      
      private var _aEventNameList:Array;
      
      public var _bPlaying:Boolean;
      
      private var _sCurrentFrameLabel:String;
      
      private var _aEventList:Array;
      
      private var _fExecuteNowFunction:Function;
      
      private var _fEndFunction:Function;
      
      private var _nTotalframes:Number;
      
      public function ArkMc()
      {
         super();
         onInitialize();
      }
      
      public function clearTriggerEventByNum(param1:Number) : *
      {
         _aEventList[param1] = undefined;
      }
      
      public function gotoAndStopAnimation(param1:*) : *
      {
         if(param1 != undefined)
         {
            this.gotoAndStop(param1);
         }
         else
         {
            this.stop();
         }
         _bPlaying = false;
         this.removeEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
         this.removeEventListener(Event.RENDER,trackProgress);
      }
      
      public function onInitialize() : *
      {
         this.stop();
         _bPlaying = false;
         _aEventList = new Array();
         _aEventNameList = new Array();
         _nTotalframes = this.totalFrames;
         _sCurrentFrameLabel = null;
         _fEndFunction = endFunction;
      }
      
      public function setEndFunction(param1:Function) : *
      {
         _fEndFunction = param1;
      }
      
      public function setTriggerEventByNum(param1:Number, param2:Function) : *
      {
         _aEventList[param1] = param2;
      }
      
      internal function endFunction() : *
      {
         stopAnimation();
      }
      
      private function executeStoppedRender(param1:Event) : void
      {
         if(_sCurrentFrameLabel != this.currentLabel)
         {
            _sCurrentFrameLabel = this.currentLabel;
            if(_aEventNameList["frameEvent" + _sCurrentFrameLabel] != null)
            {
               _aEventNameList["frameEvent" + _sCurrentFrameLabel]();
            }
         }
         else if(_aEventList[this.currentFrame] != null)
         {
            _aEventList[this.currentFrame]();
         }
         else if(this.currentFrame >= _nTotalframes)
         {
            _fEndFunction();
         }
         if(_fExecuteNowFunction != null)
         {
            _fExecuteNowFunction();
         }
         this.removeEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
         this.removeEventListener(Event.RENDER,executeStoppedRender);
      }
      
      public function gotoAndPlayAnimation(param1:*) : *
      {
         _nTotalframes = this.totalFrames;
         if(param1 != null)
         {
            this.gotoAndPlay(param1);
         }
         else
         {
            this.play();
         }
         _bPlaying = true;
         this.addEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
         this.addEventListener(Event.RENDER,trackProgress);
      }
      
      private function trackOnEnterFrame(param1:Event) : void
      {
         stage.invalidate();
      }
      
      public function stopAnimation() : *
      {
         this.stop();
         _bPlaying = false;
         this.removeEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
         this.removeEventListener(Event.RENDER,trackProgress);
      }
      
      public function setTriggerEventByName(param1:String, param2:Function) : *
      {
         _aEventNameList["frameEvent" + param1] = param2;
      }
      
      private function trackProgress(param1:Event) : void
      {
         if(_sCurrentFrameLabel != this.currentLabel)
         {
            _sCurrentFrameLabel = this.currentLabel;
            if(_aEventNameList["frameEvent" + _sCurrentFrameLabel] != null)
            {
               _aEventNameList["frameEvent" + _sCurrentFrameLabel]();
            }
         }
         else if(_aEventList[this.currentFrame] != null)
         {
            _aEventList[this.currentFrame]();
         }
         else if(this.currentFrame >= _nTotalframes)
         {
            _fEndFunction();
         }
      }
      
      public function clearTriggerEventByName(param1:String) : *
      {
         _aEventNameList["frameEvent" + param1] = null;
      }
      
      public function stopAnimationAndExecute(param1:*, param2:*) : *
      {
         _fExecuteNowFunction = param2;
         this.gotoAndStop(param1);
         _bPlaying = false;
         this.addEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
         this.addEventListener(Event.RENDER,executeStoppedRender);
      }
      
      public function playAnimation() : *
      {
         _nTotalframes = this.totalFrames;
         _bPlaying = true;
         this.addEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
         this.addEventListener(Event.RENDER,trackProgress);
         this.play();
      }
      
      public function removeMe() : *
      {
         try
         {
            this.removeEventListener(Event.ENTER_FRAME,trackOnEnterFrame);
            this.removeEventListener(Event.RENDER,trackProgress);
         }
         catch(e:Error)
         {
            trace("nullArray is null");
         }
         delete global[this];
      }
   }
}

