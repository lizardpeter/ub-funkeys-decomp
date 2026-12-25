class arkadium.Main
{
   var _mcStage;
   function Main()
   {
      this._mcStage = null;
   }
   function onInitialize(mcStage, bShowLink)
   {
      this._mcStage = mcStage;
      this._mcStage._quality = "BEST";
      MovieClip.prototype.tabEnabled = false;
      Button.prototype.tabEnabled = false;
      TextField.prototype.tabEnabled = false;
      System.security.allowDomain("http://freeplay.gamedek.com/");
      mcStage.stg_mcPBALogo._visible = bShowLink;
      var _loc2_ = new ContextMenu();
      _loc2_.hideBuiltInItems();
      var _loc3_ = new ContextMenuItem("Powered by Arkadium",this.visitArkadium,null,null,bShowLink);
      _loc2_.customItems.push(_loc3_);
      this._mcStage.menu = _loc2_;
   }
   function visitArkadium()
   {
      getURL("http://www.arkadium.com", "_blank");
   }
}
