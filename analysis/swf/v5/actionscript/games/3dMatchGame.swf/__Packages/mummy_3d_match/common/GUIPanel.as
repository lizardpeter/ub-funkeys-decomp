class mummy_3d_match.common.GUIPanel extends mummy_3d_match.common.ArkMc
{
   var _parent;
   var _sPanelName;
   function GUIPanel()
   {
      super();
      trace("I\'ma  panenl");
      this._sPanelName = null;
   }
   function registerPanel(cPanelInstance, sPanelName)
   {
      this._sPanelName = sPanelName;
      this._parent.registerPanel(cPanelInstance,sPanelName);
   }
   function showMe(bShow)
   {
      if(bShow)
      {
         this._parent.showPanel(this._sPanelName);
      }
      else
      {
         this._parent.hidePanel(this._sPanelName);
      }
   }
   function getPanelName()
   {
      return this._sPanelName;
   }
   function onInitialize()
   {
   }
   function showPanel(pParams)
   {
   }
   function hidePanel()
   {
   }
}
