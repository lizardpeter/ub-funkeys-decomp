class arkadium.GUIManager extends MovieClip
{
   var _aGUIPanels;
   var _aVisiblePanels;
   var _smcScrim;
   function GUIManager()
   {
      super();
      this._smcScrim.useHandCursor = false;
      this._smcScrim.onPress = function()
      {
      };
      this._smcScrim.onRelease = function()
      {
      };
      this._smcScrim.onReleaseOutside = function()
      {
      };
      this._smcScrim.onRollOver = function()
      {
      };
      this._smcScrim._width = Stage.width;
      this._smcScrim._height = Stage.height;
      this._aGUIPanels = new Array();
      this._aVisiblePanels = new Array();
   }
   function onInitialize()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aGUIPanels.length)
      {
         this._aGUIPanels[_loc2_].onInitialize();
         _loc2_ = _loc2_ + 1;
      }
   }
   function registerPanel(cPanelInstance, sPanelName)
   {
      if(sPanelName)
      {
         if(!this.getPanelInstance(sPanelName))
         {
            cPanelInstance._visible = false;
            this._aGUIPanels.push(cPanelInstance);
            trace("registerd panel " + sPanelName);
            return true;
         }
      }
      return false;
   }
   function getPanelInstance(sPanelName)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aGUIPanels.length)
      {
         if(sPanelName == this._aGUIPanels[_loc2_].getPanelName())
         {
            return this._aGUIPanels[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function showPanel(sPanelName, oParams)
   {
      if(sPanelName == null)
      {
      }
      var _loc2_ = this.removeVisiblePanel(sPanelName);
      if(!_loc2_)
      {
         _loc2_ = this.getPanelInstance(sPanelName);
         if(!_loc2_)
         {
            return null;
         }
      }
      this._aVisiblePanels.push(_loc2_);
      this.reorderVisiblePanels();
      _loc2_.showPanel();
      _loc2_._visible = true;
      return _loc2_;
   }
   function removeVisiblePanel(sPanelName)
   {
      var _loc2_ = this._aVisiblePanels.length - 1;
      while(_loc2_ >= 0)
      {
         if(sPanelName == this._aVisiblePanels[_loc2_].getPanelName())
         {
            return this._aVisiblePanels.splice(_loc2_,1)[0];
         }
         _loc2_ = _loc2_ - 1;
      }
      return null;
   }
   function reorderVisiblePanels()
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aVisiblePanels.length)
      {
         this._aVisiblePanels[_loc2_].swapDepths(_loc2_ * 2);
         _loc2_ = _loc2_ + 1;
      }
      this._smcScrim.swapDepths((this._aVisiblePanels.length - 1) * 2 - 1);
   }
   function hidePanel(sPanelName)
   {
      if(sPanelName == null)
      {
      }
      var _loc2_ = this.removeVisiblePanel(sPanelName);
      if(_loc2_)
      {
         this.reorderVisiblePanels();
         _loc2_.hidePanel();
         _loc2_._visible = false;
      }
   }
}
