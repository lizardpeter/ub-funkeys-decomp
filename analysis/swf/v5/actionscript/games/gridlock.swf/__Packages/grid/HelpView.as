class grid.HelpView extends MovieClip
{
   var btnHelp;
   function HelpView()
   {
      super();
      this.btnHelp.onRelease = mx.utils.Delegate.create(this,this.showHelp);
   }
   function initOnStart()
   {
   }
   function onInitialize()
   {
   }
   function initMcShowOnStart()
   {
   }
   function pressOnStartBtn()
   {
   }
   function showOnStart()
   {
   }
   function onStartOn()
   {
   }
   function onStartOff()
   {
   }
   function showHelp()
   {
      var _loc1_ = grid.Main.getInstance()._smcMyStage;
      _loc1_._parent.showHelp();
   }
   function closeHelp()
   {
   }
}
