class crib.layouts.CLayout2Wall extends crib.layouts.CLayout
{
   var _width;
   var coner_il_0_mc;
   var coner_ir_1_mc;
   var door_1_mc;
   var door_2_mc;
   var door_3_mc;
   var door_4_mc;
   var garage_arr;
   var getBytesLoaded;
   var getBytesTotal;
   var hitR_1_mc;
   var hitR_0_mc;
   var hitWallR_arr;
   var hitWall_1_mc;
   var hitWall_0_mc;
   var hitWall_arr;
   var onEnterFrame;
   var wall_1_arr;
   var wall_1_mc;
   var wall_0_arr;
   var wall_0_mc;
   var wall_arr;
   function CLayout2Wall(Void)
   {
      super();
      this.onEnterFrame = function()
      {
         if(this.getBytesTotal() == this.getBytesLoaded() && this._width > 0)
         {
            _global.setTimeout(this,"init",100);
            this.onEnterFrame = null;
         }
      };
   }
   function init(Void)
   {
      super.init();
      this.wall_0_mc.t = "w";
      this.wall_0_mc.w = 384;
      this.wall_1_mc.t = "w";
      this.wall_1_mc.w = 384;
      this.coner_il_0_mc.t = "c";
      this.coner_il_0_mc.w = 32;
      this.coner_il_0_mc.c = "_IL";
      this.coner_ir_1_mc.t = "c";
      this.coner_ir_1_mc.w = 32;
      this.coner_ir_1_mc.c = "_IR";
      this.wall_0_arr = new Array(this.wall_0_mc,this.coner_il_0_mc,this.door_1_mc,this.door_2_mc);
      this.wall_1_arr = new Array(this.wall_1_mc,this.coner_ir_1_mc,this.door_3_mc,this.door_4_mc);
      this.wall_arr = new Array(this.wall_0_arr,this.wall_1_arr);
      this.hitWall_arr = new Array(this.hitWall_0_mc,this.hitWall_1_mc);
      this.hitWallR_arr = new Array(this.hitR_0_mc,this.hitR_1_mc);
      this.garage_arr.push(this.hitWall_1_mc);
      this.createGarageLayout();
   }
}
