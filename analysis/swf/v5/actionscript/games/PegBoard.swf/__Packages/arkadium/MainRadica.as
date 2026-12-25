class arkadium.MainRadica
{
   var _mcStage;
   function MainRadica()
   {
      this._mcStage = null;
   }
   function onInitialize(mcStage, bShowLink)
   {
      this._mcStage = mcStage;
      this._mcStage._quality = "BEST";
      System.security.allowDomain("http://freeplay.gamedek.com/");
      mcStage.stg_mcPBALogo._visible = bShowLink;
      var _loc2_ = new ContextMenu();
      _loc2_.hideBuiltInItems();
      this._mcStage.menu = _loc2_;
   }
   function visitArkadium()
   {
      getURL("http://www.arkadium.com", "_blank");
   }
}
