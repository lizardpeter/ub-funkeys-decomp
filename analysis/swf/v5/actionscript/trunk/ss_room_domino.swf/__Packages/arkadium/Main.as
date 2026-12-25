class arkadium.Main
{
   var m_mcStage;
   function Main()
   {
      this.m_mcStage = null;
   }
   function onInitialize(mcStage, bShowLink)
   {
      this.m_mcStage = mcStage;
      mcStage.stg_mcPBALogo._visible = bShowLink;
      var _loc2_ = new ContextMenu();
      _loc2_.hideBuiltInItems();
      var _loc3_ = new ContextMenuItem("Powered by Arkadium",this.visitArkadium,null,null,bShowLink);
      _loc2_.customItems.push(_loc3_);
      this.m_mcStage.menu = _loc2_;
   }
   function visitArkadium()
   {
      getURL("http://www.arkadium.com", "_blank");
   }
}
