class arkadium.GUIManager extends MovieClip
{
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
      for(var _loc2_ = 0; _loc2_ < this._aGUIPanels.length; _loc2_++)
      {
         this._aGUIPanels[_loc2_].onInitialize();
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
         else
         {
         }
      }
      else
      {
      }
      return false;
   }
   function getPanelInstance(sPanelName)
   {
      for(var _loc2_ = 0; _loc2_ < this._aGUIPanels.length; _loc2_++)
      {
         if(sPanelName == this._aGUIPanels[_loc2_].getPanelName())
         {
            return this._aGUIPanels[_loc2_];
         }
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
      for(var _loc2_ = this._aVisiblePanels.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(sPanelName == this._aVisiblePanels[_loc2_].getPanelName())
         {
            return this._aVisiblePanels.splice(_loc2_, 1)[0];
         }
      }
      return null;
   }
   function reorderVisiblePanels()
   {
      for(var _loc2_ = 0; _loc2_ < this._aVisiblePanels.length; _loc2_++)
      {
         this._aVisiblePanels[_loc2_].swapDepths(_loc2_ * 2);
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
