package com.arkadium.worms.game.display
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class ExtMovieClip extends MovieClip
   {
      
      private var _aEventNameList:Dictionary;
      
      private var _bPlaying:Boolean;
      
      private var _sCurrentFrameLabel:String;
      
      private var _aEventList:Array;
      
      public function ExtMovieClip()
      {
         super();
      }
      
      override public function gotoAndStop(param1:Object, param2:String = null) : void
      {
         if(param1)
         {
            _bPlaying = false;
            removeEventListener(Event.ENTER_FRAME,onPlayFrame);
            super.gotoAndStop(param1);
         }
         else
         {
            stop();
         }
      }
      
      override public function prevFrame() : void
      {
         if(currentFrame == 1)
         {
            gotoAndStop(totalFrames);
         }
         else
         {
            super.prevFrame();
         }
      }
      
      override public function gotoAndPlay(param1:Object, param2:String = null) : void
      {
         if(param1)
         {
            _bPlaying = true;
            addEventListener(Event.ENTER_FRAME,onPlayFrame);
            super.gotoAndPlay(param1);
         }
         else
         {
            play();
         }
      }
      
      override public function stop() : void
      {
         _bPlaying = false;
         removeEventListener(Event.ENTER_FRAME,onPlayFrame);
         super.stop();
      }
      
      public function init(param1:Event = null) : void
      {
         stop();
         _aEventList = [];
         _aEventNameList = new Dictionary(true);
      }
      
      private function onRenderProgress(param1:Event) : void
      {
         if(_aEventNameList["frameEvent" + currentLabel] != null && _aEventNameList["frameEvent" + currentLabel] != undefined)
         {
            _aEventNameList["frameEvent" + currentLabel]();
         }
         if(_aEventList[currentFrame] != null && _aEventList[currentFrame] != undefined)
         {
            _aEventList[currentFrame]();
         }
      }
      
      private function onPlayFrame(param1:Event) : void
      {
         if(_aEventNameList["frameEvent" + currentLabel] != null && _aEventNameList["frameEvent" + currentLabel] != undefined)
         {
            _aEventNameList["frameEvent" + currentLabel]();
         }
         if(_aEventList[currentFrame] != null && _aEventList[currentFrame] != undefined)
         {
            _aEventList[currentFrame]();
         }
      }
      
      override public function play() : void
      {
         _bPlaying = true;
         addEventListener(Event.ENTER_FRAME,onPlayFrame);
         super.play();
      }
      
      public function addListenerByFrame(param1:Object, param2:Function) : void
      {
         _aEventNameList["frameEvent" + param1.toString()] = param2;
      }
      
      public function destroy() : void
      {
         try
         {
            removeEventListener(Event.ENTER_FRAME,onPlayFrame);
         }
         catch(e:Error)
         {
            trace(" destroy is not be ");
         }
         delete global[this];
      }
      
      override public function nextFrame() : void
      {
         if(currentFrame == totalFrames)
         {
            gotoAndStop(1);
         }
         else
         {
            super.nextFrame();
         }
      }
      
      public function removeListenerByFrame(param1:Object) : void
      {
         _aEventNameList["frameEvent" + param1.toString()] = null;
      }
   }
}

