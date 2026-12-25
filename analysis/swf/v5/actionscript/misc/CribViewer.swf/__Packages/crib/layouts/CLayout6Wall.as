class crib.layouts.CLayout6Wall extends crib.layouts.CLayout
{
   var _width;
   var coner_il_2_mc;
   var coner_il_4_mc;
   var coner_il_0_mc;
   var coner_ir_1_mc;
   var coner_ir_3_mc;
   var coner_ir_5_mc;
   var coner_ol_1_mc;
   var coner_ol_3_mc;
   var coner_or_2_mc;
   var coner_or_4_mc;
   var door_1_mc;
   var door_2_mc;
   var door_3_mc;
   var door_4_mc;
   var garage_arr;
   var getBytesLoaded;
   var getBytesTotal;
   var hitR_1_mc;
   var hitR_2_mc;
   var hitR_3_mc;
   var hitR_4_mc;
   var hitR_5_mc;
   var hitR_0_mc;
   var hitWallR_arr;
   var hitWall_1_mc;
   var hitWall_2_mc;
   var hitWall_3_mc;
   var hitWall_4_mc;
   var hitWall_5_mc;
   var hitWall_0_mc;
   var hitWall_arr;
   var onEnterFrame;
   var wall_1_arr;
   var wall_1_mc;
   var wall_2_arr;
   var wall_3_arr;
   var wall_3_mc;
   var wall_4_arr;
   var wall_5_arr;
   var wall_5_mc;
   var wall_0_arr;
   var wall_0_mc;
   var wall_arr;
   function CLayout6Wall(Void)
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
      this.wall_0_mc.w = 192;
      this.wall_1_mc.t = "w";
      this.wall_1_mc.w = 96;
      this.wall_3_mc.t = "w";
      this.wall_3_mc.w = 96;
      this.wall_5_mc.t = "w";
      this.wall_5_mc.w = 96;
      this.coner_il_0_mc.t = "c";
      this.coner_il_0_mc.w = 32;
      this.coner_il_0_mc.c = "_IL";
      this.coner_ir_1_mc.t = "c";
      this.coner_ir_1_mc.w = 32;
      this.coner_ir_1_mc.c = "_IR";
      this.coner_ol_1_mc.t = "c";
      this.coner_ol_1_mc.w = 32;
      this.coner_ol_1_mc.c = "_OL";
      this.coner_or_2_mc.t = "c";
      this.coner_or_2_mc.w = 32;
      this.coner_or_2_mc.c = "_OR";
      this.coner_il_2_mc.t = "c";
      this.coner_il_2_mc.w = 32;
      this.coner_il_2_mc.c = "_IL";
      this.coner_ir_3_mc.t = "c";
      this.coner_ir_3_mc.w = 32;
      this.coner_ir_3_mc.c = "_IR";
      this.coner_ol_3_mc.t = "c";
      this.coner_ol_3_mc.w = 32;
      this.coner_ol_3_mc.c = "_OL";
      this.coner_or_4_mc.t = "c";
      this.coner_or_4_mc.w = 32;
      this.coner_or_4_mc.c = "_OR";
      this.coner_il_4_mc.t = "c";
      this.coner_il_4_mc.w = 32;
      this.coner_il_4_mc.c = "_IL";
      this.coner_ir_5_mc.t = "c";
      this.coner_ir_5_mc.w = 32;
      this.coner_ir_5_mc.c = "_IR";
      this.wall_0_arr = new Array(this.wall_0_mc,this.coner_il_0_mc,this.door_4_mc);
      this.wall_1_arr = new Array(this.wall_1_mc,this.coner_ir_1_mc,this.coner_ol_1_mc,this.door_1_mc);
      this.wall_2_arr = new Array(this.coner_or_2_mc,this.coner_il_2_mc);
      this.wall_3_arr = new Array(this.wall_3_mc,this.coner_ir_3_mc,this.coner_ol_3_mc,this.door_2_mc);
      this.wall_4_arr = new Array(this.coner_or_4_mc,this.coner_il_4_mc);
      this.wall_5_arr = new Array(this.wall_5_mc,this.coner_ir_5_mc,this.door_3_mc);
      this.wall_arr = new Array(this.wall_0_arr,this.wall_1_arr,this.wall_2_arr,this.wall_3_arr,this.wall_4_arr,this.wall_5_arr);
      this.hitWall_arr = new Array(this.hitWall_0_mc,this.hitWall_1_mc,this.hitWall_2_mc,this.hitWall_3_mc,this.hitWall_4_mc,this.hitWall_5_mc);
      this.hitWallR_arr = new Array(this.hitR_0_mc,this.hitR_1_mc,this.hitR_2_mc,this.hitR_3_mc,this.hitR_4_mc,this.hitR_5_mc);
      this.garage_arr.push(this.hitWall_0_mc);
      this.createGarageLayout();
   }
}
