class PoolGameClasses.CMainApp
{
   function CMainApp(mcRoot)
   {
      this._mcRoot = mcRoot;
      this.init();
   }
   function init(Void)
   {
      this._oGameManager = new PoolGameClasses.CGameManager(this);
      this._oConnector = this._mcRoot.cGamePlugin;
   }
   function getRoot(Void)
   {
      return this._mcRoot;
   }
}
