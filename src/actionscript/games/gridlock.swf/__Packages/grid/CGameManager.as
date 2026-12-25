class grid.CGameManager
{
   function CGameManager()
   {
      this.xmlStorage = new grid.CXML();
      this.level = grid.CLevelManager.getInstance();
      this.onXMLLoad();
   }
   function onXMLLoad()
   {
      this.level.createLevel();
   }
}
