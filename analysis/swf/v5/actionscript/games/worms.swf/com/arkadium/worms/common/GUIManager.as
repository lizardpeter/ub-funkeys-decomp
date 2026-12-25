package com.arkadium.worms.common
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol368")]
   public class GUIManager extends MovieClip
   {
      
      public var _aGUIPanels:Array;
      
      public var _smcScrim:MovieClip;
      
      private var _aVisiblePanels:Array;
      
      public function GUIManager()
      {
         super();
         _smcScrim.useHandCursor = false;
         _smcScrim.addEventListener(MouseEvent.CLICK,scrimFunction);
         _aVisiblePanels = new Array();
      }
      
      public function registerPanel(param1:GUIPanel, param2:String) : Boolean
      {
         if(_aGUIPanels == null)
         {
            _aGUIPanels = new Array();
         }
         if(param2)
         {
            if(!getPanelInstance(param2))
            {
               trace("registering panel :" + param2);
               param1.visible = false;
               _aGUIPanels.push(param1);
               return true;
            }
            trace("GUIManager: registerPanel() - GUI Panel \"" + param2 + "\" already exists and was not registered.");
         }
         return false;
      }
      
      public function hidePanel(param1:String) : *
      {
         var _loc2_:GUIPanel = null;
         if(param1)
         {
            _loc2_ = removeVisiblePanel(param1);
            if(_loc2_)
            {
               reorderVisiblePanels();
               _loc2_.hidePanel();
               _loc2_.visible = false;
            }
            return;
         }
         return undefined;
      }
      
      public function getPanelInstance(param1:String) : GUIPanel
      {
         var _loc2_:uint = 0;
         while(_loc2_ < _aGUIPanels.length)
         {
            if(param1 == _aGUIPanels[_loc2_].getPanelName())
            {
               return _aGUIPanels[_loc2_];
            }
            _loc2_++;
         }
         return undefined;
      }
      
      public function scrimFunction(param1:MouseEvent) : void
      {
      }
      
      private function reorderVisiblePanels() : *
      {
         var _loc1_:Number = NaN;
         if(_aVisiblePanels.length > 0)
         {
            _loc1_ = 0;
            while(_loc1_ < _aVisiblePanels.length - 1)
            {
               addChild(_aVisiblePanels[_loc1_]);
               _loc1_++;
            }
            addChild(_smcScrim);
            addChild(_aVisiblePanels[_aVisiblePanels.length - 1]);
         }
      }
      
      public function showPanel(param1:String) : GUIPanel
      {
         var _loc2_:GUIPanel = null;
         if(_aVisiblePanels == null)
         {
            _aVisiblePanels = new Array();
         }
         if(param1)
         {
            _loc2_ = removeVisiblePanel(param1);
            if(!_loc2_)
            {
               _loc2_ = getPanelInstance(param1);
               if(!_loc2_)
               {
                  return undefined;
               }
            }
            _aVisiblePanels.push(_loc2_);
            reorderVisiblePanels();
            _loc2_.showPanel();
            _loc2_.visible = true;
            return _loc2_;
         }
         return undefined;
      }
      
      public function hideAllPanels() : *
      {
         var _loc1_:GUIPanel = null;
         while(_aVisiblePanels.length)
         {
            _loc1_ = GUIPanel(_aVisiblePanels.shift());
            _loc1_.hidePanel();
            _loc1_.visible = false;
         }
      }
      
      public function onInitialize() : *
      {
         var _loc1_:Number = 0;
         while(_loc1_ < _aGUIPanels.length)
         {
            _aGUIPanels[_loc1_].onInitialize();
            _loc1_++;
         }
      }
      
      private function removeVisiblePanel(param1:String) : GUIPanel
      {
         var _loc2_:Number = _aVisiblePanels.length - 1;
         while(_loc2_ >= 0)
         {
            if(param1 == _aVisiblePanels[_loc2_].getPanelName())
            {
               return _aVisiblePanels.splice(_loc2_,1)[0];
            }
            _loc2_--;
         }
         return null;
      }
   }
}

