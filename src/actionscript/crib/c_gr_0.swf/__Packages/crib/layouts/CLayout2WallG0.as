class crib.layouts.CLayout2WallG0 extends crib.layouts.CLayout
{
   function CLayout2WallG0()
   {
      super();
      CLogger.trace("THIS = " + this);
   }
   function init(Void)
   {
      CLogger.trace("THIS INIT = " + this);
      super.init();
      this.wallG_0_mc.t = "w";
      this.wallG_0_mc.w = 384;
      this.wallG_1_mc.t = "w";
      this.wallG_1_mc.w = 384;
      this.coner_il_0_mc.t = "c";
      this.coner_il_0_mc.w = 32;
      this.coner_il_0_mc.c = "_IL";
      this.coner_ir_1_mc.t = "c";
      this.coner_ir_1_mc.w = 32;
      this.coner_ir_1_mc.c = "_IR";
      this.wall_0_arr = new Array(this.wallG_0_mc, this.coner_il_0_mc, this.door_1_mc, this.door_2_mc);
      this.wall_1_arr = new Array(this.wallG_1_mc, this.coner_ir_1_mc, this.door_3_mc, this.door_4_mc);
      this.wall_arr = new Array(this.wall_0_arr, this.wall_1_arr);
      this.hitWall_arr = new Array(this.hitWall_0_mc, this.hitWall_1_mc);
      this.hitWallR_arr = new Array(this.hitR_0_mc, this.hitR_1_mc);
      this.onAllLoad();
   }
}
