class rooms.CSSSmashRoom extends rooms.CSSRoom
{
   var _parent;
   var _xmouse;
   var _ymouse;
   var addSFXSound;
   var attachMovie;
   var getNextHighestDepth;
   var grid_mc;
   var message_cl;
   var msg_mc;
   var obj1_mc;
   var obj2_mc;
   var obj3_mc;
   var obj4_mc;
   var obj5_mc;
   var obj6_mc;
   var obj7_mc;
   var obj8_mc;
   var obj9_mc;
   var obj10_mc;
   var obj11_mc;
   var obj12_mc;
   var obj13_mc;
   var obj14_mc;
   var obj15_mc;
   var obj16_mc;
   var obj17_mc;
   var obj18_mc;
   var obj19_mc;
   var obj20_mc;
   var obj21_mc;
   var obj22_mc;
   var obj23_mc;
   var obj24_mc;
   var obj25_mc;
   var obj26_mc;
   var obj27_mc;
   var obj28_mc;
   var obj29_mc;
   var obj30_mc;
   var obj31_mc;
   var obj32_mc;
   var obj33_mc;
   var obj34_mc;
   var obj35_mc;
   var obj36_mc;
   var obj37_mc;
   var obj38_mc;
   var obj39_mc;
   var obj40_mc;
   var obj41_mc;
   var obj42_mc;
   var obj43_mc;
   var obj44_mc;
   var obj45_mc;
   var obj46_mc;
   var obj47_mc;
   var obj48_mc;
   var obj49_mc;
   var obj50_mc;
   var obj0_mc;
   var onEnterFrame;
   var onMouseMove;
   var onMouseUp;
   var root;
   var screen;
   var soundfx5_mc;
   var soundfx6_mc;
   var soundfx7_mc;
   var soundfx8_mc;
   var soundfx9_mc;
   var user_cls;
   var clickCnt_num = 0;
   function CSSSmashRoom()
   {
      super();
   }
   function loadLayout(Void)
   {
      super.loadLayout();
      this.createSnd();
      this.obj0_mc = this.attachMovie("cursor_mc","cursor_mc",90000);
      this.obj0_mc._x = 370;
      this.obj0_mc._y = 180;
      this.obj1_mc = this.attachMovie("masterLox_mc","masterLox_mc",1000);
      this.grid_mc.moveToNode(this.obj1_mc,{x:14,y:15});
      this.obj2_mc = this.attachMovie("watermelon_mc","watermelon_mc",1001);
      this.grid_mc.moveToNode(this.obj2_mc,{x:15,y:25});
      this.obj3_mc = this.attachMovie("pumpkin_mc","pumpkin_mc",1002);
      this.grid_mc.moveToNode(this.obj3_mc,{x:25,y:15});
      this.obj4_mc = this.attachMovie("horsy_mc","horsy_mc",1003);
      this.grid_mc.moveToNode(this.obj4_mc,{x:2,y:14});
      this.obj5_mc = this.attachMovie("vase1_mc","vase1_mc",1006);
      this.grid_mc.moveToNode(this.obj5_mc,{x:11,y:26});
      this.obj6_mc = this.attachMovie("vase2_mc","vase2_mc",1005);
      this.grid_mc.moveToNode(this.obj6_mc,{x:12,y:26});
      this.obj7_mc = this.attachMovie("vase3_mc","vase3_mc",1004);
      this.grid_mc.moveToNode(this.obj7_mc,{x:13,y:26});
      this.obj8_mc = this.attachMovie("vase4_mc","vase4_mc",1007);
      this.grid_mc.moveToNode(this.obj8_mc,{x:16,y:4});
      this.obj9_mc = this.attachMovie("vase5_mc","vase5_mc",1008);
      this.grid_mc.moveToNode(this.obj9_mc,{x:17,y:4});
      this.obj10_mc = this.attachMovie("platter1_mc","platter1_mc",1009);
      this.grid_mc.moveToNode(this.obj10_mc,{x:6,y:9});
      this.obj11_mc = this.attachMovie("platter2_mc","platter2_mc",1010);
      this.grid_mc.moveToNode(this.obj11_mc,{x:4,y:11});
      this.obj12_mc = this.attachMovie("teapot_mc","teapot_mc",1011);
      this.grid_mc.moveToNode(this.obj12_mc,{x:15,y:4});
      this.obj13_mc = this.attachMovie("mirror_mc","mirror_mc",1013);
      this.grid_mc.moveToNode(this.obj13_mc,{x:21,y:10});
      this.obj14_mc = this.attachMovie("watermelon_mc","watermelon1_mc",1014);
      this.obj14_mc._height = 73;
      this.obj14_mc._width = 119;
      this.grid_mc.moveToNode(this.obj14_mc,{x:7,y:10});
      this.obj15_mc = this.attachMovie("watermelon_mc","watermelon2_mc",1015);
      this.grid_mc.moveToNode(this.obj15_mc,{x:16,y:22});
      this.obj16_mc = this.attachMovie("watermelon2_mc","watermelon3_mc",1016);
      this.grid_mc.moveToNode(this.obj16_mc,{x:13,y:20});
      this.obj17_mc = this.attachMovie("watermelon_mc","watermelon4_mc",1017);
      this.grid_mc.moveToNode(this.obj17_mc,{x:10,y:20});
      this.obj18_mc = this.attachMovie("watermelon_mc","watermelon5_mc",1018);
      this.obj18_mc._height = 73;
      this.obj18_mc._width = 119;
      this.grid_mc.moveToNode(this.obj18_mc,{x:12,y:5});
      this.obj19_mc = this.attachMovie("figurine_mc","figurine1_mc",1019);
      this.grid_mc.moveToNode(this.obj19_mc,{x:12,y:5});
      this.obj20_mc = this.attachMovie("figurine2_mc","figurine2_mc",1020);
      this.grid_mc.moveToNode(this.obj20_mc,{x:12,y:5});
      this.obj21_mc = this.attachMovie("figurine3_mc","figurine3_mc",1021);
      this.grid_mc.moveToNode(this.obj21_mc,{x:12,y:5});
      this.obj22_mc = this.attachMovie("teacup_mc","teacup_mc",1022);
      this.obj22_mc._x = 388;
      this.obj22_mc._y = 191;
      this.obj23_mc = this.attachMovie("teacup_mc","teacup2_mc",1023);
      this.obj23_mc._x = 415;
      this.obj23_mc._y = 191;
      this.obj24_mc = this.attachMovie("teacup_mc","teacup3_mc",1024);
      this.obj24_mc._x = 439;
      this.obj24_mc._y = 191;
      this.obj25_mc = this.attachMovie("teacup_mc","teacup4_mc",1025);
      this.obj25_mc._x = 462;
      this.obj25_mc._y = 191;
      this.obj26_mc = this.attachMovie("teacup_mc","teacup5_mc",1026);
      this.obj26_mc._x = 628;
      this.obj26_mc._y = 128;
      this.obj27_mc = this.attachMovie("teacup_mc","teacup6_mc",1027);
      this.obj27_mc._x = 649;
      this.obj27_mc._y = 133;
      this.obj28_mc = this.attachMovie("teacup_mc","teacup7_mc",1028);
      this.obj28_mc._x = 669;
      this.obj28_mc._y = 139;
      this.obj29_mc = this.attachMovie("teacup_mc","teacup8_mc",1029);
      this.obj29_mc._x = 731;
      this.obj29_mc._y = 160;
      this.obj30_mc = this.attachMovie("teacup_mc","teacup9_mc",1030);
      this.obj30_mc._x = 750;
      this.obj30_mc._y = 167;
      this.obj31_mc = this.attachMovie("teacup_mc","teacup10_mc",1031);
      this.obj31_mc._x = 770;
      this.obj31_mc._y = 176;
      this.obj32_mc = this.attachMovie("brain_mc","brain_mc",1032);
      this.obj32_mc._x = 51;
      this.obj32_mc._y = 186;
      this.obj33_mc = this.attachMovie("pumpkin_mc","pumpkin2_mc",1033);
      this.obj33_mc._height = 70;
      this.obj33_mc._width = 106;
      this.obj33_mc._x = 495;
      this.obj33_mc._y = 251;
      this.obj34_mc = this.attachMovie("pumpkin_mc","pumpkin3_mc",1034);
      this.grid_mc.moveToNode(this.obj34_mc,{x:23,y:14});
      this.obj35_mc = this.attachMovie("pumpkin_mc","pumpkin4_mc",1035);
      this.grid_mc.moveToNode(this.obj35_mc,{x:20,y:15});
      this.obj36_mc = this.attachMovie("pumpkin_mc","pumpkin5_mc",1036);
      this.grid_mc.moveToNode(this.obj36_mc,{x:22,y:18});
      this.obj37_mc = this.attachMovie("tv_mc","tv_mc",1037);
      this.obj37_mc._x = 722;
      this.obj37_mc._y = 187;
      this.obj38_mc = this.attachMovie("plate_mc","plate1_mc",1038);
      this.obj38_mc._x = 447;
      this.obj38_mc._y = 104;
      this.obj39_mc = this.attachMovie("plate_mc","plate2_mc",1039);
      this.obj39_mc._x = 500;
      this.obj39_mc._y = 105;
      this.obj40_mc = this.attachMovie("plate3_mc","plate3_mc",1040);
      this.obj40_mc._x = 299;
      this.obj40_mc._y = 199;
      this.obj41_mc = this.attachMovie("plate4_mc","plate4_mc",1041);
      this.obj41_mc._x = 351;
      this.obj41_mc._y = 193;
      this.obj42_mc = this.attachMovie("plate5_mc","plate5_mc",1042);
      this.obj42_mc._x = 504;
      this.obj42_mc._y = 197;
      this.obj43_mc = this.attachMovie("plate6_mc","plate6_mc",1043);
      this.obj43_mc._x = 555;
      this.obj43_mc._y = 204;
      this.obj44_mc = this.attachMovie("plate7_mc","plate7_mc",1044);
      this.obj44_mc._x = 646;
      this.obj44_mc._y = 221;
      this.obj45_mc = this.attachMovie("plate8_mc","plate8_mc",1045);
      this.obj45_mc._x = 696;
      this.obj45_mc._y = 237;
      this.obj46_mc = this.attachMovie("plate2_mc","plate9_mc",1046);
      this.obj46_mc._x = 31;
      this.obj46_mc._y = 297;
      this.obj47_mc = this.attachMovie("teacup_mc","teacup11_mc",1047);
      this.obj47_mc._x = 57;
      this.obj47_mc._y = 280;
      this.obj48_mc = this.attachMovie("plates_mc","plates1_mc",1048);
      this.obj48_mc._x = 255;
      this.obj48_mc._y = 211;
      this.obj49_mc = this.attachMovie("plates_mc","plates2_mc",1049);
      this.obj49_mc._x = 604;
      this.obj49_mc._y = 215;
      this.obj50_mc = this.attachMovie("eggs_mc","eggs_mc",1050);
      this.grid_mc.moveToNode(this.obj50_mc,{x:6,y:19});
      this.changeCursor();
      this.onMouseUp = this.checkHitTest;
   }
   function createSnd()
   {
      var _loc2_ = 1;
      while(_loc2_ < 5)
      {
         this.attachMovie("soundfx_mc","soundfx" + _loc2_ + "_mc",this.getNextHighestDepth());
         this["soundfx" + _loc2_ + "_mc"].init("glass_break_" + _loc2_,false);
         this.addSFXSound(this["soundfx" + _loc2_ + "_mc"]);
         _loc2_ = _loc2_ + 1;
      }
      this.attachMovie("soundfx_mc","soundfx5_mc",this.getNextHighestDepth());
      this.soundfx5_mc.init("glass_break_huge",false);
      this.addSFXSound(this.soundfx5_mc);
      this.attachMovie("soundfx_mc","soundfx6_mc",this.getNextHighestDepth());
      this.soundfx6_mc.init("squash_1",false);
      this.addSFXSound(this.soundfx6_mc);
      this.attachMovie("soundfx_mc","soundfx7_mc",this.getNextHighestDepth());
      this.soundfx7_mc.init("squash_2",false);
      this.addSFXSound(this.soundfx7_mc);
      this.attachMovie("soundfx_mc","soundfx8_mc",this.getNextHighestDepth());
      this.soundfx8_mc.init("TV_Smash_1",false);
      this.addSFXSound(this.soundfx8_mc);
      this.attachMovie("soundfx_mc","soundfx9_mc",this.getNextHighestDepth());
      this.soundfx9_mc.init("TV_Smash_2",false);
      this.addSFXSound(this.soundfx9_mc);
   }
   function checkHitTest()
   {
      this.obj0_mc.anim.play();
      var _loc2_ = 1;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < 51)
      {
         _loc4_ = this["obj" + _loc2_ + "_mc"].area;
         _loc3_ = this["obj" + _loc2_ + "_mc"].anim;
         if(_loc4_.hitTest(this._xmouse,this._ymouse,true))
         {
            if(_loc2_ == 1 || _loc2_ == 13)
            {
               this.soundfx5_mc.playSound(1);
            }
            else if(_loc2_ == 37)
            {
               this.soundfx8_mc.playSound(1);
            }
            else if(_loc2_ == 50 || _loc2_ == 2 || _loc2_ == 3 || _loc2_ > 13 && _loc2_ < 19 || _loc2_ > 32 && _loc2_ < 37)
            {
               this["soundfx" + (random(2) + 6) + "_mc"].playSound(1);
            }
            else
            {
               this["soundfx" + (random(4) + 1) + "_mc"].playSound(1);
            }
            this.clickCnt_num++;
            if(this.clickCnt_num == 15)
            {
               this.user_cls.changeBalance(10,"coins");
               this.showMessage(this.message_cl.getMsgById("ss_room_smash_bonus"));
               this.clickCnt_num = 0;
            }
            _loc3_.play();
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function changeCursor()
   {
      this.root.cursor_mc.setActive(false);
      Mouse.hide();
      this.obj0_mc = this.attachMovie("cursor_mc","cursor_mc",90000);
      this.gameTimer();
      this.onMouseMove = function()
      {
         this.obj0_mc._x = this._xmouse;
         this.obj0_mc._y = this._ymouse;
      };
   }
   function gameTimer()
   {
      var tt = getTimer();
      this.obj0_mc.onEnterFrame = function()
      {
         if(getTimer() - tt >= 60000)
         {
            this._parent.exitRoom();
            delete this.onEnterFrame;
         }
      };
   }
   function exitRoom(Void)
   {
      var tt = getTimer();
      this.onMouseMove = null;
      this.onMouseUp = null;
      this.msg_mc = this.attachMovie("msg_mc","msg_mc",this.getNextHighestDepth());
      this.msg_mc._x = 400;
      this.msg_mc._y = 300;
      this.msg_mc.onEnterFrame = function()
      {
         if(getTimer() - tt >= 2000)
         {
            this._parent.closeRoom();
            delete this.onEnterFrame;
         }
      };
   }
   function closeRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function onCloseScreen()
   {
      super.onCloseScreen();
      this.root.cursor_mc.setActive(true);
      this.root.cursor_mc.setCursor("passive");
   }
}
