class rooms.CSSFireworkRoom extends rooms.CSSRoom
{
   function CSSFireworkRoom()
   {
      super();
   }
   function loadLayout(Void) /*: 5 0 */
   {
      super.loadLayout();
      this.pd_mc = this.attachMovie("pd_mc", "pd_mc", 1000);
      this.grid_mc.moveToNode(this.pd_mc, {x: 12, y: 18});
   }
}
