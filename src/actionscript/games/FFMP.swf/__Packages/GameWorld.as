class GameWorld
{
   static var AA_PUNCH = 0;
   static var AA_KICK = 1;
   static var AA_JUMP_KICK = 2;
   static var AA_EXT_PUNCH = 3;
   static var AC_IDLE = 0;
   static var AC_ALLOWANCE = 1;
   static var AC_BLOCK = 2;
   static var AC_UNBLOCK = 3;
   static var AC_SOFT = 4;
   static var AC_MOVE = 5;
   static var AC_STOP = 6;
   static var AC_JUMP = 7;
   static var AC_PUNCH = 8;
   static var AC_KICK = 9;
   static var AC_EXT_PUNCH = 10;
   static var AC_JUMP_KICK = 11;
   static var AC_SPECIAL = 12;
   static var AC_HIT = 13;
   static var AC_HEALTH_RED = 14;
   static var AC_EXT_PUNCH1 = 15;
   static var AC_HEADBUTT = 16;
   static var AC_HEADBUTT_RVR = 17;
   static var AC_KICK_RVR = 18;
   static var AC_PUNCH_RVR = 19;
   var m_round_time = 99;
   var m_keyPress_Debug = false;
   var previuosP = 0;
   var char1_Player = 0;
   var char2_Player = 0;
   var m_categoryID = 0;
   var m_flagExtendedPunch = false;
   var nPlayerScore = 0;
   var nOpponentScore = 0;
   function GameWorld()
   {
      _root.nav.debugMonitor._visible = false;
      GameWorld.m_instance = null;
      this.m_character = null;
      this.m_projectile = null;
      this.m_block = new Array(Boolean, Boolean);
      this.m_block[0] = false;
      this.m_block[1] = false;
      this.m_allowed = new Array(Boolean, Boolean, Boolean, Boolean);
      this.m_allowed[0] = false;
      this.m_allowed[1] = false;
      this.m_allowed[2] = false;
      this.m_allowed[3] = false;
      this.m_curr_action = new Array(Number, Number);
      this.m_curr_action[0] = GameWorld.AC_IDLE;
      this.m_curr_action[1] = GameWorld.AC_IDLE;
      this.m_attack_box = new Array(Number, Number, Number, Number);
      this.m_hit_box = new Array(Number, Number, Number, Number);
      this.m_key_manager = new KeyManager();
      this.m_xml_sender = new XMLSender();
      this.m_xml_parser = new XMLParser(this);
      this.m_resource = new Resource();
      this.m_camera = new CameraManager();
      this.m_proj_act = new Array(new Array(), new Array(), new Array());
      this.m_combo_data = new Array(Number, Number);
      this.m_src_pos = 0;
      this.m_act_queue = new Array(new Array(), new Array());
      this.m_attack_reged = new Array(Boolean, Boolean);
      this.m_attack_reged[0] = false;
      this.m_attack_reged[1] = false;
      this.m_transform_st = new Array(0, 0);
      this.m_char_mc = null;
      this.m_monitor_mc = null;
      this.m_net_layer = null;
      this.m_src_id = 0;
      this.m_aux_id = 0;
      this.m_handle = "";
      this.m_my_index = 0;
      this.m_opp_index = 0;
      this.m_ping_cntr = 0;
      this.m_ping_stamp = 0;
      this.m_rtt = 0;
      this.m_round_start = getTimer();
      this.m_curr_round = 0;
   }
   function setNamesPlayers(_pA, _pB) /*: 4 3 2 */
   {
      this.m_panel_mc.setupPlayeraName(_pA, _pB);
   }
   function RegisterHandler(index, handler_id, handler)
   {
      this.m_handler[index][handler_id] = handler;
   }
   static function get Instance()
   {
      if(GameWorld.m_instance == null)
      {
         GameWorld.m_instance = new GameWorld();
      }
      return GameWorld.m_instance;
   }
   function get RoundTripTime()
   {
      return this.m_rtt;
   }
   function Setup(net_layer, src_id, aux_id, handle, gameWorld_mc)
   {
      this.m_xml_sender.Initialize(net_layer, src_id, handle);
      this.m_net_layer = net_layer;
      this.m_src_id = src_id;
      this.m_aux_id = aux_id;
      this.m_handle = handle;
      this.m_gameWorld_mc = gameWorld_mc;
      this.m_gameWorld_mc.nPlayerScore = 0;
      this.m_gameWorld_mc.nOpponentScore = 0;
      this.m_gameWorld_mc.CGameWorld = this;
      this.m_panel_mc = gameWorld_mc._parent.nav;
      this.m_panel_mc._smcYourBar.mcBar.mcMeter.gotoAndStop(this.m_panel_mc._smcYourBar.mcBar.mcMeter._totalframes);
      this.m_panel_mc._smcOppBar.mcBar.mcMeter.gotoAndStop(this.m_panel_mc._smcOppBar.mcBar.mcMeter._totalframes);
      this.m_resource.Setup(this.m_gameWorld_mc);
      this.m_camera.Setup(this.m_gameWorld_mc);
      net_layer.SetMaskForModule(handle, 800, 600);
      this.m_ping_stamp = getTimer();
      this.m_xml_sender.SEND_Ping();
   }
   function ShutDown()
   {
      this.m_net_layer.CloseModule(null, null, this.m_handle);
   }
   function OnMessageReceived(msg)
   {
      this.m_xml_parser.ParseMessage(msg);
   }
   function OnEnterFrame()
   {
      if(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsReadyToSend == true)
      {
         this.m_xml_sender.SEND_Unblock();
         this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsReadyToSend = false;
      }
      this.CalculateFPSModifier();
      if(this.m_character == null)
      {
         _global.echo("[OnEnterFrame] m_character=null", 1);
         return;
      }
      if(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsIdle)
      {
         this.m_key_manager.setAnimationStart();
         this.m_curr_action[this.m_my_index] = GameWorld.AC_IDLE;
      }
      for(var _loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         if(this.m_projectile[this.m_my_index][_loc3_].IsPending)
         {
            this.m_curr_action[this.m_my_index] = GameWorld.AC_SPECIAL;
         }
      }
      this.CheckTransformBack(this.m_my_index);
      this.CheckTransformBack(this.m_opp_index);
      this.m_key_manager.SetPosition(this.m_character[this.m_my_index].FacialDirection == 1 ? _global.CCS_RIGHT : _global.CCS_LEFT);
      if(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsFall == false)
      {
         _loc4_ = this.m_key_manager.UpdateKeysState(this.m_resource.__get__IfReadyToPlay());
      }
      else
      {
         _loc4_ = this.m_key_manager.UpdateKeysState(false);
      }
      if(_loc4_ != _global.CCO_UNDEFINED)
      {
         _global.echo("combo_id = " + _loc4_);
         this.ParseCombo(_loc4_, this.m_combo_data);
         if(this.m_combo_data[0] != 0 && this.m_combo_data[1] != 0)
         {
            if(this.m_curr_action[this.m_my_index] != GameWorld.AC_SPECIAL && (this.m_character[this.m_my_index].State == _global.CS_IDLE || this.m_character[this.m_my_index].State == _global.CS_MOVE || this.m_character[this.m_my_index].State == _global.CS_RUN))
            {
               this.DoSpecialAction(this.m_my_index, this.GenerateSpecialID(), this.m_character[this.m_my_index].X, this.m_combo_data[0], this.m_combo_data[1]);
            }
         }
      }
      if(this.m_key_manager.IsKeyDownOnce(192))
      {
         if(!this.m_keyPress_Debug)
         {
         }
         else
         {
         }
         this.m_keyPress_Debug = !this.m_keyPress_Debug;
      }
      if(this.m_key_manager.IsKeyDownOnce(_global.KEY_Q))
      {
         if(this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_JUMP_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_SPECIAL || this.m_curr_action[this.m_my_index] == GameWorld.AC_HIT)
         {
         }
         else if(this.m_character[this.m_my_index].CharacterCode == _global.CC_MARY)
         {
            this.DoSpecialAction(this.m_my_index, this.GenerateSpecialID(), this.m_character[this.m_my_index].X, _global.CCI_TELEPORTATION, 1);
         }
         else if(this.m_character[this.m_my_index].CharacterCode == _global.CC_SATAN)
         {
            this.DoSpecialAction(this.m_my_index, this.GenerateSpecialID(), this.m_character[this.m_my_index].X, _global.CCI_PROJECTILE, 2);
         }
         else
         {
            this.DoSpecialAction(this.m_my_index, this.GenerateSpecialID(), this.m_character[this.m_my_index].X, _global.CCI_STATIC, 1);
         }
      }
      if(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].bHoneyCatch && this.m_character[this.m_my_index].MovementDirection == -1 || this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].bHoneyCatch && this.m_character[this.m_my_index].MovementDirection == 1)
      {
         this.m_character[this.m_my_index].StopMoving();
      }
      if(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsProj == true && !this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].bHoneyCatch)
      {
         if(this.m_key_manager.IsKeyDown(_global.KEY_L))
         {
            if(this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_my_index] == GameWorld.AC_JUMP_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_SPECIAL || this.m_curr_action[this.m_my_index] == GameWorld.AC_HIT || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH_RVR)
            {
            }
            else
            {
               _loc5_ = this.m_curr_action[this.m_my_index];
               this.m_curr_action[this.m_my_index] = GameWorld.AC_MOVE;
               _global.echo("MOVING LEFT");
               if(_loc5_ != GameWorld.AC_MOVE)
               {
                  this.m_character[this.m_my_index].StopMoving();
               }
               this.m_character[this.m_my_index].StartMoving(-1);
            }
         }
         if(this.m_key_manager.IsKeyDown(_global.KEY_R))
         {
            if(this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_my_index] == GameWorld.AC_JUMP_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_SPECIAL || this.m_curr_action[this.m_my_index] == GameWorld.AC_HIT || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH_RVR)
            {
            }
            else
            {
               _loc5_ = this.m_curr_action[this.m_my_index];
               this.m_curr_action[this.m_my_index] = GameWorld.AC_MOVE;
               if(_loc5_ != GameWorld.AC_MOVE)
               {
                  this.m_character[this.m_my_index].StopMoving();
               }
               this.m_character[this.m_my_index].StartMoving(1);
            }
         }
         if(this.m_key_manager.IsKeyDownOnce(_global.KEY_U))
         {
            this.previuosP = _global.KEY_U;
            if(this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_my_index] == GameWorld.AC_JUMP_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_SPECIAL || this.m_curr_action[this.m_my_index] == GameWorld.AC_HIT || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH_RVR)
            {
            }
            else
            {
               this.m_curr_action[this.m_my_index] = GameWorld.AC_JUMP;
               this.m_character[this.m_my_index].StartJumping();
            }
         }
         if(this.m_key_manager.IsKeyDownOnce(_global.KEY_X))
         {
            if(!this.m_character[this.m_my_index].DoJumpKick())
            {
               if((this.m_character[this.m_my_index].State == _global.CS_IDLE || this.m_character[this.m_my_index].State == _global.CS_MOVE || this.m_character[this.m_my_index].State == _global.CS_RUN) && (this.m_curr_action[this.m_my_index] != GameWorld.AC_EXT_PUNCH && this.m_curr_action[this.m_my_index] != GameWorld.AC_HEADBUTT_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_PUNCH_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_KICK_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_EXT_PUNCH1 && this.m_curr_action[this.m_my_index] != GameWorld.AC_SPECIAL))
               {
                  this.m_character[this.m_my_index].StopImmediately();
                  this.hitPosition = 1;
                  this.m_curr_action[this.m_my_index] = GameWorld.AC_KICK;
                  this.m_attack_reged[this.m_my_index] = false;
                  this.OnKick(this.m_my_index);
               }
            }
            else
            {
               this.m_curr_action[this.m_my_index] = GameWorld.AC_JUMP_KICK;
               this.m_attack_reged[this.m_my_index] = false;
            }
         }
         if(this.m_key_manager.IsKeyDownOnce(_global.KEY_Z))
         {
            if((this.m_character[this.m_my_index].State == _global.CS_IDLE || this.m_character[this.m_my_index].State == _global.CS_MOVE || this.m_character[this.m_my_index].State == _global.CS_RUN) && (this.m_curr_action[this.m_my_index] != GameWorld.AC_EXT_PUNCH && this.m_curr_action[this.m_my_index] != GameWorld.AC_HEADBUTT_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_PUNCH_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_KICK_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_EXT_PUNCH1 && this.m_curr_action[this.m_my_index] != GameWorld.AC_SPECIAL))
            {
               this.m_character[this.m_my_index].StopImmediately();
               this.hitPosition = 0;
               this.m_curr_action[this.m_my_index] = GameWorld.AC_PUNCH;
               this.m_attack_reged[this.m_my_index] = false;
               this.OnPunch(this.m_my_index);
            }
         }
         if(this.m_key_manager.IsKeyDownOnce(_global.KEY_C))
         {
            if((this.m_character[this.m_my_index].State == _global.CS_IDLE || this.m_character[this.m_my_index].State == _global.CS_MOVE || this.m_character[this.m_my_index].State == _global.CS_RUN) && (this.m_curr_action[this.m_my_index] != GameWorld.AC_EXT_PUNCH && this.m_curr_action[this.m_my_index] != GameWorld.AC_HEADBUTT_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_PUNCH_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_KICK_RVR && this.m_curr_action[this.m_my_index] != GameWorld.AC_EXT_PUNCH1 && this.m_curr_action[this.m_my_index] != GameWorld.AC_SPECIAL))
            {
               this.m_character[this.m_my_index].StopImmediately();
               this.hitPosition = 2;
               this.m_curr_action[this.m_my_index] = GameWorld.AC_HEADBUTT;
               this.m_attack_reged[this.m_my_index] = false;
               this.OnHeadButt(this.m_my_index);
            }
         }
         if(this.m_key_manager.IsKeyDownOnce(_global.KEY_D))
         {
            this.previuosP = _global.KEY_D;
            if(!this.m_block[this.m_my_index] && this.m_character[this.m_my_index].State == _global.CS_IDLE)
            {
               this.m_block[this.m_my_index] = true;
               if((this.m_categoryID != _global.CCI_TRANSFORM || this.m_transform_st[this.m_id] == 2) && this.m_curr_action[this.m_my_index] != GameWorld.AC_SPECIAL)
               {
                  this.m_xml_sender.SEND_Block();
               }
               this.m_curr_action[this.m_my_index] = GameWorld.AC_BLOCK;
               this.OnBlock(this.m_my_index);
            }
         }
         if(this.m_key_manager.IsKeyUpOnce(_global.KEY_D))
         {
            if(this.m_block[this.m_my_index])
            {
               if(this.previuosP != _global.KEY_U)
               {
                  this.m_block[this.m_my_index] = false;
                  this.m_xml_sender.SEND_Unblock();
                  this.m_curr_action[this.m_my_index] = GameWorld.AC_IDLE;
                  this.OnUnblock(this.m_my_index);
               }
               else
               {
                  this.previuosP = 0;
               }
            }
         }
      }
      if(this.m_key_manager.IsKeyUpOnce(_global.KEY_L) && this.m_character[this.m_my_index].MovementDirection == -1 || this.m_key_manager.IsKeyUpOnce(_global.KEY_R) && this.m_character[this.m_my_index].MovementDirection == 1)
      {
         this.m_character[this.m_my_index].StopMoving();
      }
      this.m_character[this.m_my_index].UpdatePosition(this.m_character[this.m_opp_index].X);
      this.m_character[this.m_opp_index].UpdatePosition(this.m_character[this.m_my_index].X);
      if(this.m_proj_act[this.m_my_index].length > 0 && this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsPSAnimationOver)
      {
         this.OnProjCreate(this.m_my_index);
      }
      if(this.m_proj_act[this.m_opp_index].length > 0 && this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].IsPSAnimationOver)
      {
         this.OnProjCreate(this.m_opp_index);
      }
      if(this.m_effect_mc[this.m_my_index][0].getBKeepWaiting())
      {
         this.m_projectile[this.m_my_index][0].changeDirection();
      }
      if(this.m_effect_mc[this.m_opp_index][0].getBKeepWaiting())
      {
         this.m_projectile[this.m_opp_index][0].changeDirection();
      }
      for(_loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         this.m_projectile[this.m_my_index][_loc3_].UpdatePosition();
         this.m_projectile[this.m_opp_index][_loc3_].UpdatePosition();
      }
      if(this.m_character[this.m_my_index].CharacterCode == _global.CC_MARY && this.m_character[this.m_my_index].AuxState == _global.CS_TELEPORTATION && this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].IsPSAnimationOver)
      {
         this.TeleportMary(this.m_my_index);
      }
      if(this.m_character[this.m_opp_index].CharacterCode == _global.CC_MARY && this.m_character[this.m_opp_index].AuxState == _global.CS_TELEPORTATION && this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].IsPSAnimationOver)
      {
         this.TeleportMary(this.m_opp_index);
      }
      this.DoDeferredAction(this.m_opp_index);
      this.CheckAttack();
      this.m_camera.moveCamera();
      this.UpdateMonitor();
      this.UpdateTimer();
   }
   function CheckTransformBack(index)
   {
      if(this.m_transform_st[index] == 3 && this.m_curr_action[index] == GameWorld.AC_IDLE)
      {
         this.m_transform_st[index] = 4;
         this.m_curr_action[index] = GameWorld.AC_SPECIAL;
         this.m_resource.PlayTransform(this, index, true, 6, this.m_character[index].X, this.m_character[index].Y);
      }
      if(this.m_transform_st[index] == 4)
      {
         this.m_curr_action[index] = GameWorld.AC_SPECIAL;
      }
   }
   function ResetWorld()
   {
      this.m_character[0].Reset();
      this.m_character[1].Reset();
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].setIsFall();
      this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].setIsFall();
      this.m_block[0] = false;
      this.m_block[1] = false;
      this.m_allowed[0] = false;
      this.m_allowed[1] = false;
      this.m_allowed[2] = false;
      this.m_allowed[3] = false;
      this.m_curr_action[0] = GameWorld.AC_IDLE;
      this.m_curr_action[1] = GameWorld.AC_IDLE;
      this.m_src_pos = 0;
      this.m_act_queue[0].splice(0);
      this.m_act_queue[1].splice(0);
      this.m_act_queue = new Array(new Array(), new Array());
      this.m_proj_act[0].splice(0);
      this.m_proj_act[1].splice(0);
      this.m_proj_act[2].splice(0);
      this.m_attack_reged[0] = false;
      this.m_attack_reged[1] = false;
      this.m_transform_st[0] = 0;
      this.m_transform_st[1] = 0;
      this.m_round_start = getTimer();
      this.m_char_mc[0][this.m_char_mc[0]._name].bDeathAmimation = false;
      this.m_char_mc[0][this.m_char_mc[0]._name].bOpponent = false;
      this.m_char_mc[0][this.m_char_mc[0]._name].bReadyForNextAnim = true;
      this.m_char_mc[1][this.m_char_mc[1]._name].bDeathAmimation = false;
      this.m_char_mc[1][this.m_char_mc[1]._name].bOpponent = false;
      this.m_char_mc[1][this.m_char_mc[1]._name].bReadyForNextAnim = true;
      this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].bOpponent = true;
      this.m_character[0].X = _global.GW_LEFT_POS;
      this.m_character[0].Y = _global.GW_GROUND_LEVEL;
      this.m_character[1].X = _global.GW_RIGHT_POS;
      this.m_character[1].Y = _global.GW_GROUND_LEVEL;
      this.m_char_mc[0][this.m_char_mc[0]._name].setIsProj();
      this.m_char_mc[1][this.m_char_mc[1]._name].setIsProj();
      this.m_char_mc[0][this.m_char_mc[0]._name].PlayUnblock();
      this.m_char_mc[1][this.m_char_mc[1]._name].PlayUnblock();
      this.m_panel_mc.UpdateHealthBar(0, _global.GW_HEALTH_MAX);
      this.m_panel_mc.UpdateHealthBar(1, _global.GW_HEALTH_MAX);
      this.m_resource.play_music("music_fight1", 50);
   }
   function PlayAgain()
   {
      this.ResetWorld();
      this.m_gameWorld_mc.nPlayerScore = 0;
      this.m_gameWorld_mc.nOpponentScore = 0;
      this.setScore(0);
      this.EndRound();
      this.m_panel_mc.Reset();
      this.m_resource.DisableMessages();
      this.m_resource.PlayWaitingAnimation();
      this.m_curr_round = 0;
   }
   function GetCharacter(index)
   {
      return this.m_character[index];
   }
   function UpdateTimer()
   {
      if(this.m_resource.__get__IfReadyToPlay() && this.m_old_timer == undefined)
      {
         this.m_time_left_to_play = this.m_round_time;
         this.m_panel_mc.UpdateTimer(this.m_time_left_to_play);
         this.m_old_timer = getTimer() / 1000;
      }
      if(this.m_old_timer == undefined)
      {
         return;
      }
      var _loc2_ = getTimer() / 1000;
      this.m_time_left_to_play -= _loc2_ - this.m_old_timer;
      this.m_panel_mc.UpdateTimer(Math.floor(this.m_time_left_to_play));
      this.m_old_timer = _loc2_;
   }
   function UpdateMonitor()
   {
      this.m_monitor_mc.debugMonitor.mon_x0.text = "x: " + String(this.m_character[0].X);
      this.m_monitor_mc.debugMonitor.mon_y0.text = "y: " + String(this.m_character[0].Y);
      this.m_monitor_mc.debugMonitor.mon_safety0.text = "sa: [" + String(this.m_character[0].X - 70) + ", " + String(this.m_character[0].X + 70) + "]";
      this.m_monitor_mc.debugMonitor.mon_health0.text = "hlth: " + String(this.m_character[0].Health);
      this.m_monitor_mc.debugMonitor.mon_rac0.text = "rac: " + String(this.m_character[0].RAC);
      this.m_monitor_mc.debugMonitor.mon_x1.text = "x: " + String(this.m_character[1].X);
      this.m_monitor_mc.debugMonitor.mon_y1.text = "y: " + String(this.m_character[1].Y);
      this.m_monitor_mc.debugMonitor.mon_safety1.text = "sa: [" + String(this.m_character[1].X - 70) + ", " + String(this.m_character[1].X + 70) + "]";
      this.m_monitor_mc.debugMonitor.mon_health1.text = "hlth: " + String(this.m_character[1].Health);
      this.m_monitor_mc.debugMonitor.mon_rac1.text = "rac: " + String(this.m_character[1].RAC);
      this.m_monitor_mc.debugMonitor.mon_rtt.text = "rtt: " + String(this.m_rtt);
      this.m_monitor_mc.debugMonitor.mon_fps_modifier.text = "fm: " + String(_global.GV_FPS_MODIFIER);
      this.m_monitor_mc.debugMonitor.mon_my_index.text = "mi: " + String(this.m_my_index) + ", oi: " + String(this.m_opp_index);
   }
   function CalculateFPSModifier()
   {
      this.m_frame_counter++;
      var _loc3_ = getTimer();
      if(this.m_frame_counter == 10)
      {
         _loc5_ = (_loc3_ - this.m_time_stamp) / 1000;
         _loc4_ = int(this.m_frame_counter / _loc5_);
         _global.GV_FPS_MODIFIER = 30 / _loc4_;
         this.m_time_stamp = _loc3_;
         this.m_frame_counter = 0;
      }
   }
   function CheckAttack()
   {
      if(!this.m_attack_reged[this.m_opp_index] && (this.m_curr_action[this.m_opp_index] == GameWorld.AC_PUNCH || this.m_curr_action[this.m_opp_index] == GameWorld.AC_HEADBUTT || this.m_curr_action[this.m_opp_index] == GameWorld.AC_KICK || this.m_curr_action[this.m_opp_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_opp_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_opp_index] == GameWorld.AC_JUMP_KICK || this.m_curr_action[this.m_opp_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_opp_index] == GameWorld.AC_KICK_RVR || this.m_curr_action[this.m_opp_index] == GameWorld.AC_PUNCH_RVR))
      {
         this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].GetAttackBox(this.m_attack_box);
         this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].GetHitBox(this.m_hit_box);
         if(this.m_attack_box[2] != 0 && this.m_hit_box[2] != 0)
         {
            if(Math.abs(this.m_attack_box[0] - this.m_hit_box[0]) <= this.m_attack_box[2] + this.m_hit_box[2] >> 1)
            {
               this.m_attack_reged[this.m_opp_index] = true;
               _loc3_ = undefined;
               _loc4_ = undefined;
               _loc5_ = 0;
               if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_opp_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_opp_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_opp_index] == GameWorld.AC_PUNCH_RVR || this.m_curr_action[this.m_opp_index] == GameWorld.AC_KICK_RVR)
               {
                  if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_HEADBUTT_RVR)
                  {
                     _loc4_ = "headbuttRVR";
                  }
                  else if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_PUNCH_RVR)
                  {
                     _loc4_ = "punchRVR";
                  }
                  else if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_KICK_RVR)
                  {
                     _loc4_ = "kickRVR";
                  }
                  else
                  {
                     _loc4_ = "ext_punch";
                  }
                  _loc3_ = this.m_resource.CharParams(this.m_character[this.m_opp_index].CharacterCode)[_loc4_];
                  _loc5_ = this.m_resource.CharParams(this.m_character[this.m_opp_index].CharacterCode)[_loc4_ + "f"];
               }
               else
               {
                  _loc3_ = _global.GW_BASIC_DAMAGE;
               }
               if(this.m_curr_action[this.m_my_index] == GameWorld.AC_BLOCK)
               {
                  _loc3_ /= 2;
                  this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].BlockHit();
               }
               this.m_character[this.m_my_index].ReduceHealth(_loc3_);
               if(this.m_character[this.m_my_index].Health <= 0 || _global.GW_CHANGE_HEALTH <= 0)
               {
                  return;
               }
               if(this.m_curr_action[this.m_my_index] != GameWorld.AC_BLOCK)
               {
                  this.m_character[this.m_my_index].SetHitBack(10);
               }
               this.m_character[this.m_my_index].IncreaseRAC();
            }
         }
      }
      if(!this.m_attack_reged[this.m_my_index] && (this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_my_index] == GameWorld.AC_JUMP_KICK || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH_RVR))
      {
         this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].GetAttackBox(this.m_attack_box);
         this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].GetHitBox(this.m_hit_box);
         if(this.m_attack_box[2] != 0 && this.m_hit_box[2] != 0)
         {
            if(Math.abs(this.m_attack_box[0] - this.m_hit_box[0]) <= this.m_attack_box[2] + this.m_hit_box[2] >> 1 && Math.abs(this.m_attack_box[1] - this.m_hit_box[1]) <= this.m_attack_box[3] + this.m_hit_box[3] >> 1)
            {
               this.m_attack_reged[this.m_my_index] = true;
               _loc5_ = 0;
               _loc3_ = _global.GW_BASIC_DAMAGE;
               if(this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT)
               {
                  this.m_xml_sender.SEND_HeadButt(this.m_character[this.m_my_index].X, this.m_character[this.m_opp_index].X - this.m_character[this.m_my_index].X);
                  this.m_gameWorld_mc.nPlayerScore += _global.N_BASIC_SCORE;
                  this.setScore(this.m_gameWorld_mc.nPlayerScore);
                  this.m_xml_sender.SEND_Score(this.m_gameWorld_mc.nPlayerScore);
                  if(this.m_curr_action[this.m_opp_index] != GameWorld.AC_BLOCK)
                  {
                  }
                  else
                  {
                     this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].BlockHit();
                  }
               }
               else if(this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH)
               {
                  this.m_xml_sender.SEND_Punch(this.m_character[this.m_my_index].X, this.m_character[this.m_opp_index].X - this.m_character[this.m_my_index].X);
                  this.m_gameWorld_mc.nPlayerScore += _global.N_BASIC_SCORE;
                  this.setScore(this.m_gameWorld_mc.nPlayerScore);
                  this.m_xml_sender.SEND_Score(this.m_gameWorld_mc.nPlayerScore);
                  if(this.m_curr_action[this.m_opp_index] != GameWorld.AC_BLOCK)
                  {
                  }
                  else
                  {
                     this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].BlockHit();
                  }
               }
               else if(this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK)
               {
                  this.m_xml_sender.SEND_Kick(this.m_character[this.m_my_index].X, this.m_character[this.m_opp_index].X - this.m_character[this.m_my_index].X);
                  this.m_gameWorld_mc.nPlayerScore += _global.N_BASIC_SCORE;
                  this.setScore(this.m_gameWorld_mc.nPlayerScore);
                  this.m_xml_sender.SEND_Score(this.m_gameWorld_mc.nPlayerScore);
                  _global.echo("m_gameWorld_mc.nPlayerScore = " + this.m_gameWorld_mc.nPlayerScore, 1);
                  _global.echo(" _global.N_BASIC_SCORE = " + _global.N_BASIC_SCORE, 1);
                  if(this.m_curr_action[this.m_opp_index] != GameWorld.AC_BLOCK)
                  {
                  }
                  else
                  {
                     this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].BlockHit();
                  }
               }
               else if(this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK_RVR)
               {
                  if(this.m_flagExtendedPunch == true)
                  {
                     this.m_xml_sender.SEND_ExtendedPunch(this.m_character[this.m_my_index].X, this.m_character[this.m_opp_index].X - this.m_character[this.m_my_index].X, this.m_curr_action[this.m_my_index]);
                     this.m_flagExtendedPunch = false;
                  }
                  this.m_gameWorld_mc.nPlayerScore += _global.N_SPESIAL_SCORE;
                  this.setScore(this.m_gameWorld_mc.nPlayerScore);
                  this.m_xml_sender.SEND_Score(this.m_gameWorld_mc.nPlayerScore);
                  if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_HEADBUTT_RVR)
                  {
                     _loc4_ = "headbuttRVR";
                  }
                  else if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_PUNCH_RVR)
                  {
                     _loc4_ = "punchRVR";
                  }
                  else if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_KICK_RVR)
                  {
                     _loc4_ = "kickRVR";
                  }
                  else
                  {
                     _loc4_ = "ext_punch";
                  }
                  _loc5_ = this.m_resource.CharParams(this.m_character[this.m_my_index].CharacterCode)[_loc4_ + "f"];
                  _loc3_ = this.m_resource.CharParams(this.m_character[this.m_my_index].CharacterCode)[_loc4_];
                  if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_BLOCK)
                  {
                     _loc3_ /= 2;
                  }
               }
               else if(this.m_curr_action[this.m_my_index] == GameWorld.AC_JUMP_KICK)
               {
                  this.m_xml_sender.SEND_JumpKick(this.m_character[this.m_my_index].X, this.m_character[this.m_opp_index].X - this.m_character[this.m_my_index].X);
               }
               if(this.m_curr_action[this.m_opp_index] == GameWorld.AC_BLOCK)
               {
                  if(this.m_character[this.m_opp_index].Health < _loc3_)
                  {
                     return;
                  }
               }
               if(this.m_curr_action[this.m_opp_index] != GameWorld.AC_BLOCK)
               {
                  if(this.m_character[this.m_opp_index].Health <= _loc3_)
                  {
                     return;
                  }
               }
               if(this.m_curr_action[this.m_opp_index] != GameWorld.AC_BLOCK)
               {
                  this.m_character[this.m_opp_index].SetHitBack(10);
               }
               this.m_character[this.m_opp_index].IncreaseRAC();
            }
            else if((this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH || this.m_curr_action[this.m_my_index] == GameWorld.AC_EXT_PUNCH1 || this.m_curr_action[this.m_my_index] == GameWorld.AC_HEADBUTT_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_PUNCH_RVR || this.m_curr_action[this.m_my_index] == GameWorld.AC_KICK_RVR) && this.m_flagExtendedPunch == true)
            {
               this.m_xml_sender.SEND_ExtendedPunch(this.m_character[this.m_my_index].X, this.m_character[this.m_opp_index].X - this.m_character[this.m_my_index].X, this.m_curr_action[this.m_my_index]);
               this.m_flagExtendedPunch = false;
            }
         }
      }
   }
   function ProcessStatic(attacker_index, proj_index, this_static)
   {
      var _loc3_ = (attacker_index + 1) % 2;
      if(this_static.m_do_static_hit)
      {
         this.m_char_mc[_loc3_][this.m_char_mc[_loc3_]._name].GetHitBox(this.m_hit_box);
         this.m_effect_mc[attacker_index][proj_index].GetAttackBox(this.m_attack_box);
         if(this.m_attack_box[2] != 0 && this.m_hit_box[2] != 0)
         {
            if(Math.abs(this.m_attack_box[0] - this.m_hit_box[0]) <= this.m_attack_box[2] + this.m_hit_box[2] >> 1 && Math.abs(this.m_attack_box[1] - this.m_hit_box[1]) <= this.m_attack_box[3] + this.m_hit_box[3] >> 1)
            {
               this_static.m_do_static_hit = false;
               _loc6_ = "s_1";
               if(attacker_index == this.m_opp_index)
               {
                  _loc5_ = this.m_resource.CharParams(this.m_character[attacker_index].CharacterCode)[_loc6_];
                  if(this.m_curr_action[_loc3_] == GameWorld.AC_BLOCK)
                  {
                     _loc5_ /= 2;
                  }
                  this.m_character[_loc3_].ReduceHealth(_loc5_);
               }
               if(this.m_character[_loc3_].Health <= 0)
               {
                  return;
               }
               this.m_gameWorld_mc.nPlayerScore += _global.N_SPESIAL_SCORE;
               this.setScore(this.m_gameWorld_mc.nPlayerScore);
               this.m_xml_sender.SEND_Score(this.m_gameWorld_mc.nPlayerScore);
               _loc9_ = this.m_resource.CharParams(this.m_character[attacker_index].CharacterCode)[_loc6_ + "f"];
               if(this.m_curr_action[_loc3_] != GameWorld.AC_BLOCK)
               {
                  this.m_character[_loc3_].SetHitBack(10);
               }
            }
         }
      }
      if(!this.m_effect_mc[attacker_index][proj_index].IsActive)
      {
         this_static.Deactivate();
      }
   }
   function RunTowards(x)
   {
   }
   function ParseCombo(combo_id, id_array) /*: 7 6 5 */
   {
      id_array[0] = 0;
      id_array[1] = 0;
      var _loc4_ = this.m_character[this.m_my_index].CharacterCode;
      if(this.m_transform_st[this.m_my_index] == 2)
      {
         if(combo_id > _global.CCO_GOD_SLAP)
         {
            return;
         }
         combo_id = combo_id - _global.CCO_GOD_LIGHTNING + _loc4_ * 3 + 1;
      }
      for(var _loc3_ = 0; _loc3_ < 8; _loc3_++)
      {
         if(_global.CCO_COMBO[_loc4_][_loc3_].id != combo_id)
         {
         }
         else
         {
            id_array[0] = _global.CCO_COMBO[_loc4_][_loc3_].category_id;
            id_array[1] = _global.CCO_COMBO[_loc4_][_loc3_].action_id;
            return;
         }
      }
   }
   function DoSpecialAction(index, id, x, category_id, action_id)
   {
      _global.echo("[DoSpecialAction]::index:" + index + " category_id:" + category_id);
      _global.echo("_global.CCI_EXTENDED_RVR = " + _global.CCI_EXTENDED_RVR);
      _global.echo("_global.CCI_P_RVR = " + _global.CCI_P_RVR);
      if(index == this.m_my_index)
      {
         if(category_id >= _global.CCI_EXTENDED_RVR && category_id <= _global.CCI_P_RVR)
         {
         }
         else if(this.m_panel_mc.getExtBarState(index))
         {
         }
         else
         {
            return;
         }
      }
      else if(category_id >= _global.CCI_EXTENDED_RVR && category_id <= _global.CCI_P_RVR)
      {
      }
      else
      {
         this.m_panel_mc.getExtBarState(index);
      }
      this.hitPosition = 1;
      this.m_id = index;
      this.m_categoryID = category_id;
      this.m_character[index].StopImmediately();
      this.m_curr_action[index] = GameWorld.AC_SPECIAL;
      this.m_flagExtendedPunch = true;
      if(this.m_transform_st[index] == 2)
      {
         if(category_id == _global.CCI_TRANSFORM)
         {
            return;
         }
         this.m_transform_st[index] = 3;
      }
      var _loc5_ = undefined;
      if(this.m_my_index == index && !this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].bReadyForNextAnim)
      {
         return;
      }
      switch(category_id)
      {
         case _global.CCI_PROJECTILE:
            if(this.m_character[index].CharacterCode != 5)
            {
            }
            this.m_character[index].X = x;
            _root.nav.debugMonitor.test.text = this.m_character[index].CharacterCode;
            if(this.m_character[index].CharacterCode == _global.CC_F00000103 || this.m_character[index].CharacterCode == _global.CC_F00000107 || this.m_character[index].CharacterCode == _global.CC_F0000010E)
            {
               this.LaunchProjectile(index, id, action_id, _global.CCI_PROJECTILE, 1);
            }
            if(this.m_character[index].CharacterCode == _global.CC_F00000108 || this.m_character[index].CharacterCode == _global.CC_F00000104 || this.m_character[index].CharacterCode == _global.CC_F0000010F)
            {
               this.LaunchProjectile(index, id, action_id, _global.CCI_PROJECTILE);
               this.LaunchProjectile(index, id, action_id, _global.CCI_PROJECTILE, 2);
               this.LaunchProjectile(index, id, action_id, _global.CCI_PROJECTILE, 3);
            }
            _global.echo("m_character[" + index + "].CharacterCode = " + this.m_character[index].CharacterCode);
            if(this.m_character[index].CharacterCode == _global.CC_F0000011A || this.m_character[index].CharacterCode == _global.CC_F0000011E || this.m_character[index].CharacterCode == _global.CC_F00000125)
            {
               this.LaunchProjectile(index, id, action_id, _global.CCI_PROJECTILE, 0, true, false);
            }
            if(this.m_character[index].CharacterCode == _global.CC_F00000119 || this.m_character[index].CharacterCode == _global.CC_F0000011D || this.m_character[index].CharacterCode == _global.CC_F00000124)
            {
               this.LaunchProjectile(index, id, action_id, _global.CCI_PROJECTILE, 0, false, true);
            }
            _loc5_ = "p_" + action_id;
            break;
         case _global.CCI_STATIC:
            this.m_character[index].X = x;
            this.LaunchProjectile(index, id, action_id, _global.CCI_STATIC);
            _loc5_ = "s_" + action_id;
            break;
         case _global.CCI_EXTENDED_PUNCH:
            this.m_curr_action[index] = GameWorld.AC_EXT_PUNCH;
            this.m_attack_reged[index] = false;
            this.OnExtendedPunch(index);
            _loc5_ = "ext_punch";
            _loc10_ = this.m_resource.CharParams(this.m_character[index].CharacterCode)[_loc5_ + "f"];
            if(_loc10_ == 1)
            {
               this.m_resource.PlayDarkerBGAnimation();
            }
            break;
         case _global.CCI_EXTENDED_RVR:
            this.m_curr_action[index] = GameWorld.AC_HEADBUTT_RVR;
            this.m_attack_reged[index] = false;
            this.OnAcHeadButtRvr(index);
            _loc5_ = "headbuttRVR";
            _loc10_ = this.m_resource.CharParams(this.m_character[index].CharacterCode)[_loc5_ + "f"];
            if(_loc10_ == 1)
            {
               this.m_resource.PlayDarkerBGAnimation();
            }
            break;
         case _global.CCI_EXTENDED_PUNCH1:
            this.m_curr_action[index] = GameWorld.AC_EXT_PUNCH1;
            this.m_attack_reged[index] = false;
            this.OnExtendedPunch1(index);
            _loc5_ = "ext_punch1";
            _loc10_ = this.m_resource.CharParams(this.m_character[index].CharacterCode)[_loc5_ + "f"];
            if(_loc10_ == 1)
            {
               this.m_resource.PlayDarkerBGAnimation();
            }
            break;
         case _global.CCI_EXTENDED_K:
            this.m_curr_action[index] = GameWorld.AC_KICK_RVR;
            this.m_attack_reged[index] = false;
            this.OnKickRvr(index);
            _loc5_ = "kickRVR";
            _loc10_ = this.m_resource.CharParams(this.m_character[index].CharacterCode)[_loc5_ + "f"];
            if(_loc10_ == 1)
            {
               this.m_resource.PlayDarkerBGAnimation();
            }
            break;
         case _global.CCI_P_RVR:
            this.m_curr_action[index] = GameWorld.AC_PUNCH_RVR;
            this.m_attack_reged[index] = false;
            this.OnPunchRvr(index);
            _loc5_ = "punchRVR";
            _loc10_ = this.m_resource.CharParams(this.m_character[index].CharacterCode)[_loc5_ + "f"];
            if(_loc10_ == 1)
            {
               this.m_resource.PlayDarkerBGAnimation();
            }
            break;
         case _global.CCI_TRANSFORM:
            this.m_character[index].X = x;
            if(this.m_transform_st[index] != 0)
            {
               return;
            }
            this.m_resource.PlayTransform(this, index, false, action_id - 1, this.m_character[index].X, this.m_character[index].Y);
            this.m_transform_st[index] = 1;
            _loc5_ = "ext_punch";
            break;
         case _global.CCI_TELEPORTATION:
            _loc11_ = (index + 1) % 2;
            if(index == this.m_my_index)
            {
               x = this.m_character[_loc11_].X - _global.GW_TELEPORT_OFFSET * this.m_character[index].FacialDirection;
               x = Math.max(x, _global.GW_LEFT_BOUNDARY + this.m_resource.CharParams(this.m_character[index].CharacterCode).half_width);
               x = Math.min(x, _global.GW_RIGHT_BOUNDARY - this.m_resource.CharParams(this.m_character[index].CharacterCode).half_width);
            }
            this.m_char_mc[index][this.m_char_mc[index]._name].PlayTeleportation();
            this.m_character[index].AuxState = _global.CS_TELEPORTATION;
            this.m_character[index].AuxX = x;
            if(this.m_character[index].AuxX < 0)
            {
               this.m_character[index].AuxX = 0;
            }
            if(this.m_character[index].AuxX > 600)
            {
               this.m_character[index].AuxX = 600;
            }
            _loc5_ = "ext_punch";
            break;
      }
      if(index == this.m_my_index)
      {
         this.m_xml_sender.SEND_Unblock();
         this.m_xml_sender.SEND_SpecialAction(id, x, category_id, action_id);
      }
      _loc10_ = this.m_resource.CharParams(this.m_character[index].CharacterCode)[_loc5_ + "f"];
      if(_loc10_ == 1)
      {
         this.m_resource.PlayDarkerBGAnimation();
      }
   }
   function LaunchProjectile(index, id, action_id, category_id, second_proj, bKeep, bHoney) /*: 11 4 8 5 10 9 6 7 */
   {
      _global.echo("[LaunchProjectile]::bKeep:" + bKeep + " bHoney:" + bHoney);
      for(var _loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         if(this.m_projectile[index][_loc3_].IsActive)
         {
         }
         else
         {
            this.m_proj_act[index].push(_loc3_);
            this.m_projectile[index][_loc3_].Initialize(id, _global.PP_DATA[this.m_character[index].CharacterCode][action_id - 1], index == this.m_opp_index, category_id, action_id, second_proj, bKeep, bHoney);
            break;
         }
      }
   }
   function TeleportMary(index)
   {
      this.m_xml_sender.SEND_Unblock();
      this.m_character[index].AuxState = _global.CS_IDLE;
      this.m_char_mc[index][this.m_char_mc[index]._name].ChangeState(_global.CS_JUMP);
      this.m_character[index].setMaryTeleport();
      this.m_character[index].Drop(this.m_character[index].AuxX, 0);
   }
   function TransformCharacter(index, char_code, back_transform) /*: 9 3 4 8 */
   {
      _global.echo("[TransformCharacter]");
      var _loc5_ = this.m_char_mc[index][this.m_char_mc[index]._name].getDepth();
      this.m_char_mc[index][this.m_char_mc[index]._name].removeMovieClip();
      if(back_transform)
      {
         char_code = _global.CC_GOD;
         this.m_transform_st[index] = 0;
      }
      else
      {
         this.m_transform_st[index] = 2;
         this.m_xml_sender.SEND_Unblock();
      }
      this.m_char_mc[index].attachMovie(this.m_resource.GetCharName(char_code), this.m_char_mc[index]._name, _loc5_, {_x: this.m_character[index].X, _y: this.m_character[index].Y});
      this.m_character[index].SetCharacter(char_code, this.m_resource);
      this.m_char_mc[index][this.m_char_mc[index]._name].ChangeState(_global.CS_IDLE);
      this.m_char_mc[index][this.m_char_mc[index]._name].ChangeOrientation(this.m_character[index].FacialVector);
      this.m_effect_mc = this.m_resource.ChangeEffectMovies(index, char_code);
      if(this.m_character[0].CharacterCode == this.m_character[1].CharacterCode)
      {
         this.m_resource.ApplyGlowFilter(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name]);
      }
      else
      {
         this.m_resource.DisableGlowFilter(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name]);
         this.m_resource.DisableGlowFilter(this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name]);
      }
   }
   function GenerateSpecialID()
   {
      var _loc2_ = getTimer();
      _loc2_ -= this.m_round_start;
      return int(_loc2_ / 100);
   }
   function SetupCharacters()
   {
      this.m_start_time = getTimer();
      this.m_time_stamp = this.m_start_time;
      this.m_frame_counter = 0;
      this.m_char_mc = this.m_resource.Char_Array;
      this.m_monitor_mc = this.m_resource.Monitor_MC;
      this.m_effect_mc = this.m_resource.Effect_Array;
      this.m_char_mc[0][this.m_char_mc[0]._name].nMyIndex = 0;
      this.m_char_mc[1][this.m_char_mc[1]._name].nMyIndex = 1;
      this.m_char_mc[0][this.m_char_mc[0]._name].ChangePosition(this.m_character[0].X, this.m_character[0].Y);
      this.m_char_mc[1][this.m_char_mc[1]._name].ChangePosition(this.m_character[1].X, this.m_character[1].Y);
      this.m_panel_mc.Setup(this.m_resource.GetCharName(this.m_character[0].CharacterCode), this.m_resource.GetCharName(this.m_character[1].CharacterCode), this.m_resource.GetCharName(this.m_character[this.m_my_index].CharacterCode), this.m_resource);
      if(this.m_character[0].CharacterCode == this.m_character[1].CharacterCode)
      {
         this.m_resource.ApplyGlowFilter(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name]);
      }
      this.m_xml_sender.SEND_RTT(1);
      var thisGameWorld = this;
      this.m_gameWorld_mc.onEnterFrame = function()
      {
         thisGameWorld.OnEnterFrame();
      };
   }
   function StartRound(round_number)
   {
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].bDeathAmimation = false;
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].bReadyForNextAnim = true;
      this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].bDeathAmimation = false;
      this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].bReadyForNextAnim = true;
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].setIsProj();
      if(this.char1_Player == 6)
      {
         this.TransformCharacter(0, 6, false);
      }
      if(this.char2_Player == 6)
      {
         this.TransformCharacter(1, 6, false);
      }
      if(this.m_character[0].CharacterCode == this.m_character[1].CharacterCode)
      {
         this.m_resource.ApplyGlowFilter(this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name]);
      }
      this.ResetWorld();
      if(round_number == 1)
      {
         this.m_resource.stop_music("music_menu");
      }
      this.m_resource.play_music("music_fight1", 50);
      this.m_resource.PlayRoundStartAnimation(round_number);
      this.m_panel_mc.UpdateTimer(this.m_round_time);
      this.m_old_timer = undefined;
      this.m_gameWorld_mc._parent._parent._parent.gameStart(true);
   }
   function EndRound()
   {
      this.m_xml_sender.SEND_RTT(1);
   }
   function DoDeferredAction(index)
   {
      if(this.m_character[index].Locked && this.m_char_mc[index][this.m_char_mc[index]._name].IsIdle)
      {
         _global.echo("DoDeferredAction if #1 locked:" + this.m_character[index].Locked + " isIdle:" + this.m_char_mc[index][this.m_char_mc[index]._name].IsIdle, 1);
         this.m_character[index].Locked = false;
      }
      if(this.m_char_mc[index][this.m_char_mc[index]._name]._currentframe == 1)
      {
         this.m_character[index].Locked = false;
      }
      if(this.m_char_mc[index][this.m_char_mc[index]._name].IsIdle)
      {
         this.m_curr_action[index] = GameWorld.AC_IDLE;
         this.m_attack_reged[index] = false;
      }
      if(this.m_act_queue[index].length == 0)
      {
         return;
      }
      var _loc4_ = this.m_act_queue[index][0];
      if(typeof _loc4_ != "object")
      {
         _global.echos("!!!!", 1);
         for(var _loc5_ in _loc4_)
         {
            _global.echos(_loc5_ + " = " + _loc4_[_loc5_], 1);
         }
      }
      switch(_loc4_.act_code)
      {
         case GameWorld.AC_BLOCK:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_Block(index);
            break;
         case GameWorld.AC_UNBLOCK:
            this.m_act_queue[index].shift();
            this.DO_Unblock(index);
            break;
         case GameWorld.AC_SOFT:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_SoftReconciliation(index, _loc4_.x, _loc4_.y);
            break;
         case GameWorld.AC_MOVE:
            if(this.m_character[index].Locked && this.m_curr_action[index] != GameWorld.AC_JUMP && this.m_curr_action[index] != GameWorld.AC_JUMP_KICK)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_Move(index, _loc4_.x, _loc4_.direction);
            break;
         case GameWorld.AC_STOP:
            if(this.m_character[index].Locked && this.m_curr_action[index] != GameWorld.AC_JUMP && this.m_curr_action[index] != GameWorld.AC_JUMP_KICK)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_Stop(index, _loc4_.x);
            break;
         case GameWorld.AC_JUMP:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_Jump(index, _loc4_.x);
            break;
         case GameWorld.AC_PUNCH:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_Punch(index, _loc4_.dx);
            break;
         case GameWorld.AC_HEADBUTT:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_HeadButt(index, _loc4_.dx);
            break;
         case GameWorld.AC_KICK:
            _global.echo("DO ACTION !!! AC_KICK", 1);
            _global.echo("m_character[index].Locked = " + this.m_character[index].Locked);
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_Kick(index, _loc4_.dx);
            break;
         case GameWorld.AC_EXT_PUNCH:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_ExtendedPunch(index, _loc4_.dx);
            return;
         case GameWorld.AC_EXT_PUNCH1:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_ExtendedPunch1(index, _loc4_.dx);
            return;
         case GameWorld.AC_KICK_RVR:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_KickRvr(index, _loc4_.dx);
            return;
         case GameWorld.AC_PUNCH_RVR:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_PunchRvr(index, _loc4_.dx);
            return;
         case GameWorld.AC_HEADBUTT_RVR:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_AcHeadButtRvr(index, _loc4_.dx);
            return;
         case GameWorld.AC_JUMP_KICK:
            if(this.m_character[index].Locked)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_JumpKick(index, _loc4_.dx);
            break;
         case GameWorld.AC_SPECIAL:
            if(this.m_character[index].Locked || this.m_curr_action[index] != GameWorld.AC_IDLE)
            {
               return;
            }
            this.m_act_queue[index].shift();
            this.DO_SpecialAction(index, _loc4_.id, _loc4_.x, _loc4_.category_id, _loc4_.action_id);
            break;
         case GameWorld.AC_HIT:
            if(this.DO_Hit(index, _loc4_.id))
            {
               this.m_act_queue[index].shift();
            }
            break;
         case GameWorld.AC_HEALTH_RED:
            this.m_act_queue[index].shift();
            this.DO_HealthReduction(index, _loc4_.reduction);
            break;
         default:
            _global.echos("!default!", 1);
            _global.echos("m_act_queue[index][0] = " + this.m_act_queue[index][0], 1);
            for(var _loc5_ in this.m_act_queue[index][0])
            {
               _global.echos(_loc5_ + " = " + this.m_act_queue[index][0], 1);
            }
            this.m_act_queue[index].shift();
      }
   }
   function CheckActionAllowance(action_code)
   {
      switch(action_code)
      {
         case GameWorld.AC_PUNCH:
            return this.m_allowed[GameWorld.AA_PUNCH];
         case GameWorld.AC_HEADBUTT:
            return this.m_allowed[GameWorld.AA_PUNCH];
         case GameWorld.AC_KICK:
            return this.m_allowed[GameWorld.AA_KICK];
         case GameWorld.AC_JUMP_KICK:
            return this.m_allowed[GameWorld.AA_JUMP_KICK];
         case GameWorld.AC_EXT_PUNCH:
            return this.m_allowed[GameWorld.AA_EXT_PUNCH];
         case GameWorld.AC_EXT_PUNCH1:
            return this.m_allowed[GameWorld.AA_EXT_PUNCH];
      }
      return false;
   }
   function MSGHND_ReadyToPlay(round_duration)
   {
      this.m_round_time = round_duration;
      this.m_time_left_to_play = this.m_round_time;
      this.m_round_start = getTimer();
      this.m_old_timer = undefined;
      this.StartRound(++this.m_curr_round);
   }
   function MSGHND_Ping()
   {
      this.m_rtt += getTimer() - this.m_ping_stamp;
      this.m_ping_cntr++;
      if(this.m_ping_cntr < 3)
      {
         this.m_ping_stamp = getTimer();
         this.m_xml_sender.SEND_Ping();
      }
      else
      {
         this.m_rtt /= this.m_ping_cntr;
      }
   }
   function MSGHND_Join(board_id, my_index, char1_code, char2_code, arena_code, nUserID) /*: 10 6 7 5 4 9 8 */
   {
      _global.echo("[MSGHND_Join]::char1_code:" + char1_code + " char2_code:" + char2_code);
      char1_code = this.setCharacterNumber(char1_code.toString());
      char2_code = this.setCharacterNumber(char2_code.toString());
      this.char1_Player = char1_code;
      this.char2_Player = char2_code;
      if(my_index == 0)
      {
         this.m_panel_mc.setUpPunchesPl(char1_code);
         this.m_panel_mc._smcComboBack.gotoAndStop(1);
      }
      if(my_index == 1)
      {
         this.m_panel_mc.setUpPunchesPl(char2_code);
         this.m_panel_mc._smcComboBack.gotoAndStop(2);
      }
      if(this.m_aux_id == 0)
      {
         this.m_net_layer.RenameModuleID(this.m_src_id, this.m_aux_id, this.m_src_id, board_id, "FF");
         this.m_aux_id = board_id;
         this.m_handle = "module_h" + this.m_src_id + "_" + this.m_aux_id;
         this.m_xml_sender.Initialize(this.m_net_layer, this.m_src_id, this.m_handle);
      }
      else
      {
         this.m_net_layer.RenameModule(this.m_src_id, this.m_aux_id, "FunkeyFight");
      }
      this.m_net_layer.SetXMLForModule(this.m_handle, "<lv b=\"" + String(board_id) + "\"/>");
      this.m_xml_sender.SetBoardID(board_id);
      this.m_my_index = my_index;
      this.m_opp_index = (my_index + 1) % 2;
      this.m_character = new Array();
      this.m_character[this.m_my_index] = new Character(this, this.m_my_index);
      this.m_character[this.m_opp_index] = new Character(this, this.m_opp_index);
      this.m_character[0].SetCharacter(char1_code, this.m_resource);
      this.m_character[1].SetCharacter(char2_code, this.m_resource);
      this.m_character[0].X = _global.GW_LEFT_POS;
      this.m_character[0].Y = _global.GW_GROUND_LEVEL;
      this.m_character[1].X = _global.GW_RIGHT_POS;
      this.m_character[1].Y = _global.GW_GROUND_LEVEL;
      this.m_camera.InitObjectives(this.m_character[this.m_my_index], this.m_character[this.m_opp_index]);
      this.m_key_manager.SetCharacter(this.m_character[this.m_my_index].CharacterCode);
      this.m_projectile = new Array(new Array(), new Array());
      for(var _loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         this.m_projectile[this.m_my_index][_loc3_] = new Projectile(this, this.m_character[this.m_my_index], this.m_character[this.m_opp_index], _loc3_);
         this.m_projectile[this.m_opp_index][_loc3_] = new Projectile(this, this.m_character[this.m_opp_index], this.m_character[this.m_my_index], _loc3_);
      }
      this.m_resource.LoadGameClips(char1_code, char2_code, arena_code);
      this.m_camera.Shake();
      this.m_gameWorld_mc._parent.__test__panel._stfMID.text = nUserID;
      this.m_gameWorld_mc._parent.__test__panel._stfBID.text = board_id;
   }
   function setCharacterNumber(n)
   {
      _global.echo("[setCharacterNumber]::n:" + n);
      switch(n)
      {
         case "00000102":
            return 2;
         case "00000103":
            return 3;
         case "00000104":
            return 4;
         case "00000105":
            return 0;
         case "00000106":
            return 7;
         case "00000107":
            return 9;
         case "00000108":
            return 11;
         case "0000010C":
            return 13;
         case "0000010D":
            return 8;
         case "0000010E":
            return 10;
         case "0000010F":
            return 12;
         case "00000110":
            return 14;
         case "00000119":
            return 15;
         case "0000011D":
            return 16;
         case "00000124":
            return 17;
         case "0000011A":
            return 18;
         case "0000011E":
            return 19;
         case "00000125":
            return 20;
      }
      return 3;
   }
   function MSGHND_ActionAllowance(code, flag) /*: 4 3 2 */
   {
      this.m_allowed[code] = flag;
   }
   function DO_ActionAllowance(code, flag) /*: 4 3 2 */
   {
      this.m_allowed[code] = flag;
   }
   function MSGHND_Block()
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_BLOCK;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_BLOCK", 1);
      }
   }
   function DO_Block(index)
   {
      this.m_curr_action[index] = GameWorld.AC_BLOCK;
      this.m_character[index].Locked = false;
      this.m_character[index].StopImmediately();
      this.m_block[index] = true;
      this.OnBlock(index);
   }
   function MSGHND_Unblock()
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_UNBLOCK;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_UNBLOCK", 1);
      }
   }
   function DO_Unblock(index)
   {
      this.m_curr_action[index] = GameWorld.AC_UNBLOCK;
      this.m_character[index].Locked = false;
      this.m_character[index].StopImmediately();
      this.m_block[index] = false;
      this.OnUnblock(index);
   }
   function MSGHND_SoftReconciliation(x, y) /*: 6 5 4 */
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_SOFT;
      _loc3_.x = x;
      _loc3_.y = y;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_SOFT", 1);
      }
   }
   function DO_SoftReconciliation(index, x, y) /*: 5 2 4 3 */
   {
      this.m_curr_action[index] = GameWorld.AC_SOFT;
      this.m_character[index].Locked = false;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = x;
      this.m_character[index].Y = y;
   }
   function MSGHND_Move(x, direction)
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_MOVE;
      _loc3_.x = x;
      _loc3_.direction = direction;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_UNAC_MOVELOCK", 1);
      }
   }
   function DO_Move(index, x, direction)
   {
      this.m_curr_action[index] = GameWorld.AC_MOVE;
      this.m_character[index].Locked = false;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = x;
      this.m_character[index].StartMoving(direction);
   }
   function MSGHND_Stop(x)
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_STOP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_STOP", 1);
      }
   }
   function DO_Stop(index, x)
   {
      this.m_curr_action[index] = GameWorld.AC_STOP;
      this.m_character[index].Locked = false;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = x;
   }
   function MSGHND_Jump(x)
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_JUMP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_JUMP", 1);
      }
   }
   function DO_Jump(index, x)
   {
      this.m_curr_action[index] = GameWorld.AC_JUMP;
      this.m_character[index].Locked = true;
      this.m_character[index].X = x;
      this.m_character[index].StartJumping();
      this.m_resource.play_sound("jump1", 100, 1);
   }
   function MSGHND_Punch(x, dx) /*: 6 5 4 */
   {
      var _loc3_ = new Object();
      this.hitPosition = 0;
      _loc3_.act_code = GameWorld.AC_PUNCH;
      _loc3_.dx = dx;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_PUNCH", 1);
      }
      _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_STOP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_STOP", 1);
      }
   }
   function MSGHND_HeadButt(x, dx) /*: 6 5 4 */
   {
      var _loc3_ = new Object();
      this.hitPosition = 2;
      _loc3_.act_code = GameWorld.AC_HEADBUTT;
      _loc3_.dx = dx;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_HEADBUTT", 1);
      }
      _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_STOP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echo("CATCH AC_STOP");
      }
   }
   function DO_Punch(index, dx)
   {
      this.m_curr_action[index] = GameWorld.AC_PUNCH;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = this.m_character[(index + 1) % 2].X - dx;
      this.OnPunch(index);
   }
   function DO_HeadButt(index, dx)
   {
      this.m_curr_action[index] = GameWorld.AC_HEADBUTT;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = this.m_character[(index + 1) % 2].X - dx;
      this.OnHeadButt(index);
   }
   function MSGHND_Kick(x, dx) /*: 6 5 4 */
   {
      _global.echos("[MSGHND_Kick]");
      var _loc3_ = new Object();
      this.hitPosition = 1;
      _loc3_.act_code = GameWorld.AC_KICK;
      _loc3_.dx = dx;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_KICK", 1);
      }
      _global.echos("m_act_queue = " + this.m_act_queue[this.m_opp_index]);
      _global.echo("m_act_queue[m_opp_index][0] = '" + this.m_act_queue[this.m_opp_index][0] + "'");
      _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_STOP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_STOP", 1);
      }
   }
   function DO_Kick(index, dx)
   {
      _global.echo("[DO_Kick]");
      this.m_curr_action[index] = GameWorld.AC_KICK;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = this.m_character[(index + 1) % 2].X - dx;
      this.OnKick(index);
   }
   function MSGHND_ExtendedPunch(x, dx, extP) /*: 7 5 4 6 */
   {
      var _loc3_ = new Object();
      _loc3_.act_code = extP;
      _loc3_.dx = dx;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH extP", 1);
      }
      _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_STOP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_STOP", 1);
      }
      if(this.m_character[this.m_opp_index].CharacterCode == 3)
      {
         this.m_resource.PlayDarkerBGAnimation();
      }
   }
   function DO_ExtendedPunch(index, dx)
   {
      if(this.m_transform_st[index] == 2)
      {
         this.m_transform_st[index] = 3;
      }
      this.m_curr_action[index] = GameWorld.AC_EXT_PUNCH;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = this.m_character[(index + 1) % 2].X - dx;
   }
   function DO_ExtendedPunch1(index, dx)
   {
      if(this.m_transform_st[index] == 2)
      {
         this.m_transform_st[index] = 3;
      }
      this.m_curr_action[index] = GameWorld.AC_EXT_PUNCH1;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
   }
   function DO_KickRvr(index, dx)
   {
      if(this.m_transform_st[index] == 2)
      {
         this.m_transform_st[index] = 3;
      }
      this.m_curr_action[index] = GameWorld.AC_KICK_RVR;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
   }
   function DO_PunchRvr(index, dx)
   {
      if(this.m_transform_st[index] == 2)
      {
         this.m_transform_st[index] = 3;
      }
      this.m_curr_action[index] = GameWorld.AC_PUNCH_RVR;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
   }
   function DO_AcHeadButtRvr(index, dx)
   {
      if(this.m_transform_st[index] == 2)
      {
         this.m_transform_st[index] = 3;
      }
      this.m_curr_action[index] = GameWorld.AC_HEADBUTT_RVR;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
   }
   function MSGHND_JumpKick(x, dx) /*: 6 5 4 */
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_JUMP_KICK;
      _loc3_.dx = dx;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_JUMP_KICK", 1);
      }
      _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_STOP;
      _loc3_.x = x;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_STOP", 1);
      }
   }
   function DO_JumpKick(index, dx)
   {
      this.m_curr_action[index] = GameWorld.AC_JUMP_KICK;
      this.m_character[index].Locked = true;
      this.m_character[index].StopImmediately();
      this.m_character[index].X = this.m_character[(index + 1) % 2].X - dx;
      this.m_character[index].StartJumping();
      this.m_character[index].DoJumpKick();
   }
   function MSGHND_SpecialAction(id, x, category_id, action_id) /*: 8 4 6 5 7 */
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_SPECIAL;
      _loc3_.id = id;
      _loc3_.x = x;
      _loc3_.category_id = category_id;
      _loc3_.action_id = action_id;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_SPECIAL", 1);
      }
   }
   function DO_SpecialAction(index, id, x, category_id, action_id) /*: 7 2 3 5 4 6 */
   {
      this.m_character[index].Locked = true;
      this.DoSpecialAction(index, id, x, category_id, action_id);
   }
   function MSGHND_Hit(id)
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_HIT;
      _loc3_.id = id;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_HIT", 1);
      }
   }
   function DO_Hit(index, id)
   {
      _global.echo("[DO_Hit]");
      var _loc3_ = (index + 1) % 2;
      var _loc4_ = undefined;
      for(_loc4_ = 0; _loc4_ < _global.GW_MAX_PROJECTILES; _loc4_++)
      {
         if(id == this.m_projectile[_loc3_][_loc4_].GetId())
         {
            if(this.m_projectile[_loc3_][_loc4_].IsActive)
            {
               if(this.m_projectile[_loc3_][_loc4_].IsHitableProjectile(id))
               {
                  _loc7_ = "p_" + this.m_projectile[_loc3_][_loc4_].ActionID;
                  this.m_effect_mc[(index + 1) % 2][_loc4_].ActivateHit();
                  this.m_character[index].StopImmediately();
                  this.m_gameWorld_mc.nPlayerScore += _global.N_SPESIAL_SCORE;
                  this.setScore(this.m_gameWorld_mc.nPlayerScore);
                  this.m_xml_sender.SEND_Score(this.m_gameWorld_mc.nPlayerScore);
                  _loc8_ = this.m_resource.CharParams(this.m_character[_loc3_].CharacterCode)[_loc7_ + "f"];
                  _loc6_ = this.m_resource.CharParams(this.m_character[_loc3_].CharacterCode)[_loc7_];
                  if(this.m_curr_action[index] == GameWorld.AC_BLOCK)
                  {
                     _loc6_ /= 2;
                  }
                  if(this.m_character[index].Health <= _loc6_)
                  {
                     return true;
                  }
                  if(this.m_curr_action[index] != GameWorld.AC_BLOCK)
                  {
                     if(this.m_character[_loc3_].CharacterCode == 3 || this.m_character[_loc3_].CharacterCode == 9 || this.m_character[_loc3_].CharacterCode == 10)
                     {
                        this.hitPosition = 4;
                     }
                     this.m_character[index].SetHitBack(10);
                  }
                  this.m_character[index].IncreaseRAC();
                  return true;
               }
               else
               {
                  return false;
               }
            }
            else
            {
               return true;
            }
         }
      }
      return true;
   }
   function MSGHND_HealthReduction(reduction)
   {
      var _loc3_ = new Object();
      _loc3_.act_code = GameWorld.AC_HEALTH_RED;
      _loc3_.reduction = reduction;
      this.m_act_queue[this.m_opp_index].push(_loc3_);
      if(typeof _loc3_ != "object")
      {
         _global.echos("CATCH AC_HEALTH_RED", 1);
      }
   }
   function DO_HealthReduction(index, reduction) /*: 4 3 2 */
   {
      this.m_character[index].ReduceHealth(reduction);
   }
   function MSGHND_Win()
   {
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].PlayWin();
   }
   function MSGHND_Death()
   {
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].PlayDeath();
   }
   function MSGHND_Disconect()
   {
      this.m_resource.PlayDisconnectedAnimation();
   }
   function MSGHND_LeftTheGame()
   {
      this.m_resource.PlayLogOutAnimation();
   }
   function MSGHND_GameOver(winner, reason)
   {
      _global.IS_PLAY_PROJ = false;
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].setIsFall();
      this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].setIsFall();
      this.m_old_timer = undefined;
      switch(winner)
      {
         case 0:
            this.m_resource.play_sound("round_win", 100, 1);
            this.m_resource.playVictoryAnimation();
            this.m_panel_mc.UpdateWinHearts(this.m_my_index);
            this.m_panel_mc.UpdateHealthBar(this.m_opp_index, 0);
            this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].PlayDeath();
            break;
         case 1:
            this.m_resource.play_sound("round_lose", 100, 1);
            this.m_resource.playDefitAnimation();
            this.m_panel_mc.UpdateWinHearts(this.m_opp_index);
            this.m_panel_mc.UpdateHealthBar(this.m_my_index, 0);
            this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].PlayDeath();
            break;
      }
      this.m_curr_round = 0;
   }
   function MSGHND_RoundOver(winner, reason)
   {
      this.m_panel_mc.UpdateWinHearts(winner);
      this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].setIsFall();
      this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].setIsFall();
      this.m_resource.stop_music("music_fight1");
      if(winner == this.m_my_index)
      {
         this.m_resource.play_sound("round_win", 100, 1);
         this.m_char_mc[this.m_opp_index][this.m_char_mc[this.m_opp_index]._name].PlayDeath();
         this.m_panel_mc.UpdateHealthBar(this.m_opp_index, 0);
      }
      else
      {
         this.m_resource.play_sound("round_lose", 100, 1);
         this.m_char_mc[this.m_my_index][this.m_char_mc[this.m_my_index]._name].PlayDeath();
         this.m_panel_mc.UpdateHealthBar(this.m_my_index, 0);
      }
      this.m_old_timer = undefined;
      switch(reason)
      {
         case _global.ROR_NORMAL:
            this.m_resource.PlayKOAnimation();
            break;
         case _global.ROR_TIMEOUT:
            this.m_resource.PlayTimeOutAnimation();
            break;
      }
   }
   function OnHealthChange(index, previous, current) /*: 5 3 4 2 */
   {
      this.m_panel_mc.UpdateHealthBar(index, current);
      if(index == this.m_opp_index)
      {
         return;
      }
      this.m_xml_sender.SEND_HealthReduction(previous - current);
   }
   function OnLifeChange(index, life_cntr)
   {
   }
   function OnCharacterStateChange(index, previous, current)
   {
      if(previous == current)
      {
         return;
      }
      if(this.m_character[index].Health > 0)
      {
         if(current == _global.CS_RUN)
         {
            this.m_resource.move_sound(index, "start");
         }
         if(previous == _global.CS_RUN)
         {
            this.m_resource.move_sound(index, "stop");
         }
         if(current == _global.CS_JUMP)
         {
            this.m_resource.play_sound("jump1", 100, 1);
         }
         if(previous == _global.CS_JUMP)
         {
            this.m_resource.play_sound("jump_land", 100, 1);
         }
         this.m_char_mc[index][this.m_char_mc[index]._name].ChangeState(current);
         if(previous == _global.CS_JUMP)
         {
         }
         if(index == this.m_opp_index)
         {
            return;
         }
         if(current == _global.CS_JUMP)
         {
            this.m_xml_sender.SEND_Jump(this.m_character[this.m_my_index].X);
         }
      }
   }
   function OnCharacterSubStateChange(index, previous, current)
   {
      if(this.m_character[this.m_my_index].Health > 0)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].ChangeSubState(current, this.hitPosition);
      }
   }
   function OnCharacterPositionChange(index, x, y)
   {
      this.makeAlphaTeleport(index, this.m_char_mc[index][this.m_char_mc[index]._name]._x, x);
      this.m_char_mc[index][this.m_char_mc[index]._name].ChangePosition(x, y);
   }
   function CharacterPositionChangeAfterNW(index, x)
   {
      _global.echo("[CharacterPositionChangeAfterNW]");
      _global.echo("x = " + x);
      this.m_character[index].XAfterNW = x;
   }
   function onCharacterPositionChangeAfterNW(index, x, y)
   {
      _global.echo("[onCharacterPositionChangeAfterNW]");
      _global.echo("x = " + x);
      this.m_char_mc[index][this.m_char_mc[index]._name].ChangePosition(x, y);
   }
   function makeAlphaTeleport(index, nMcX, nXmlX)
   {
      if(this.m_my_index == index)
      {
         return;
      }
      _global.echos("[makeAlphaTeleport]::nMcX:" + nMcX + " nXmlX:" + nXmlX);
      var _loc4_ = Math.round(Math.abs(nMcX - nXmlX) / 100);
      _loc4_ = _loc4_ > 7 ? 7 : _loc4_;
      if(_loc4_ < 2 || this.m_char_mc[index][this.m_char_mc[index]._name]._y != _global.GW_GROUND_LEVEL)
      {
         return;
      }
      if(nMcX - nXmlX > 0)
      {
         if(this.m_char_mc[index][this.m_char_mc[index]._name]._xscale > 0)
         {
            _loc5_ = this.m_char_mc[index][this.m_char_mc[index]._name].attachMovie("teleport", "mcTeleport", 999, {more0: true});
            _global.echos("[makeAlphaTeleport]::gotoAndStop" + _loc4_);
            _loc5_.gotoAndStop("f_" + _loc4_);
         }
         else
         {
            _loc5_ = this.m_char_mc[index][this.m_char_mc[index]._name].attachMovie("teleport", "mcTeleport", 999, {more0: true});
            _global.echos("[makeAlphaTeleport]::gotoAndStop" + _loc4_);
            _loc5_._xscale = -100;
            _loc5_.gotoAndStop("f_" + _loc4_);
         }
      }
      else if(this.m_char_mc[index][this.m_char_mc[index]._name]._xscale > 0)
      {
         _loc5_ = this.m_char_mc[index][this.m_char_mc[index]._name].attachMovie("teleport", "mcTeleport", 999, {more0: false});
         _global.echos("[makeAlphaTeleport]::gotoAndStop" + _loc4_);
         _loc5_._xscale = -100;
         _loc5_.gotoAndStop("f_" + _loc4_);
      }
      else
      {
         _loc5_ = this.m_char_mc[index][this.m_char_mc[index]._name].attachMovie("teleport", "mcTeleport", 999, {more0: false});
         _global.echos("[makeAlphaTeleport]::gotoAndStop" + _loc4_);
         _loc5_.gotoAndStop("f_" + _loc4_);
      }
      _loc5_.onEnterFrame = function()
      {
         if(this.more0)
         {
            if(this._parent._xscale > 0)
            {
               this._xscale = 100;
            }
            else
            {
               this._xscale = -100;
            }
         }
         else if(this._parent._xscale > 0)
         {
            this._xscale = -100;
         }
         else
         {
            this._xscale = 100;
         }
      };
   }
   function OnCharacterFaceDirectionChange(index, face_dir)
   {
      this.m_char_mc[index][this.m_char_mc[index]._name].ChangeOrientation(face_dir);
      this.m_char_mc[index][this.m_char_mc[index]._name].mcTeleport._xscale *= -1;
   }
   function OnCharacterMove(index, x, direction)
   {
      if(index == this.m_opp_index)
      {
         return;
      }
      if(direction != 0)
      {
         this.m_xml_sender.SEND_Move(x, direction);
      }
      else
      {
         this.m_xml_sender.SEND_Stop(x);
      }
   }
   function OnProjInitialize(char_index, proj_index, category_id, action_id, bKeep, bHoney) /*: 10 3 9 5 8 6 7 */
   {
      _global.echo("[OnProjInitialize]::bKeep:" + bKeep + " bHoney:" + bHoney);
      this.m_char_mc[char_index][this.m_char_mc[char_index]._name].PlayProjectileStart(category_id, action_id);
      if(char_index == 0)
      {
         _loc4_ = this.m_char_mc[1][this.m_char_mc[1]._name];
      }
      else
      {
         _loc4_ = this.m_char_mc[0][this.m_char_mc[0]._name];
      }
      this.m_effect_mc[char_index][proj_index].Initialize(category_id, action_id, bKeep, bHoney, _loc4_);
   }
   function OnProjCreate(char_index, category_id, action_id)
   {
      _global.echo("GameWorld::OnProjCreate+++++++++++++++++++++++++++++++++++++++++++++++ : called, " + this.m_effect_mc[char_index][this.m_proj_act[char_index][0]] + "  " + char_index + "  " + this.m_proj_act[char_index][0]);
      this.m_projectile[char_index][this.m_proj_act[char_index][0]].StartMoving(this.m_character[char_index].FacialDirection);
      this.m_effect_mc[char_index][this.m_proj_act[char_index][0]].Activate(this.m_character[char_index].FacialDirection);
      this.m_proj_act[char_index].shift();
      if((this.m_character[char_index].CharacterCode == _global.CC_F00000105 || this.m_character[char_index].CharacterCode == _global.CC_F0000010C) && category_id == _global.CCI_PROJECTILE && action_id == 2)
      {
         this.m_camera.Shake(2);
      }
      if(this.m_character[char_index].CharacterCode == _global.CC_SATAN && category_id == _global.CCI_PROJECTILE && action_id == 2)
      {
         this.m_camera.Shake(2);
      }
      if((this.m_character[char_index].CharacterCode == _global.CC_F00000102 || this.m_character[char_index].CharacterCode == _global.CC_F00000106 || this.m_character[char_index].CharacterCode == _global.CC_F0000010D) && category_id == _global.CCI_STATIC && action_id == 1)
      {
         this.m_camera.Shake(1);
      }
   }
   function OnProjPrediction(id)
   {
      _global.echo("GameWorld::OnProjPrediction : called, id " + id);
      this.m_character[this.m_my_index].IncreaseRAC();
      this.m_xml_sender.SEND_Hit(id);
   }
   function OnProjHit(char_index, proj_index, action_id)
   {
      _global.echo("GameWorld::OnProjHit : called, " + this.m_effect_mc[char_index][proj_index] + "  " + char_index + "  " + proj_index);
      this.m_effect_mc[char_index][proj_index].ActivateHit();
      var _loc4_ = (char_index + 1) % 2;
      this.m_character[_loc4_].StopImmediately();
      var _loc6_ = "p_" + action_id;
      var _loc5_ = this.m_resource.CharParams(this.m_character[char_index].CharacterCode)[_loc6_];
      if(this.m_curr_action[_loc4_] == GameWorld.AC_BLOCK)
      {
         _loc5_ /= 2;
      }
      this.m_character[_loc4_].ReduceHealth(_loc5_);
      if(this.m_character[_loc4_].Health <= 0)
      {
         return;
      }
      var _loc8_ = this.m_resource.CharParams(this.m_character[char_index].CharacterCode)[_loc6_ + "f"];
      if(this.m_curr_action[_loc4_] != GameWorld.AC_BLOCK)
      {
         if(this.m_character[char_index].CharacterCode == 3 || this.m_character[char_index].CharacterCode == 9 || this.m_character[char_index].CharacterCode == 10)
         {
            this.hitPosition = 4;
         }
         this.m_character[_loc4_].SetHitBack(10);
      }
   }
   function OnProjMiss(char_index, proj_index)
   {
   }
   function OnProjDestroy(char_index, proj_index) /*: 4 3 2 */
   {
      this.m_effect_mc[char_index][proj_index].Deactivate();
   }
   function OnPunch(index)
   {
      this.m_resource.play_sound("punch", 100, 1);
      this.m_char_mc[index][this.m_char_mc[index]._name].PlayPunch();
   }
   function OnHeadButt(index)
   {
      this.m_char_mc[index][this.m_char_mc[index]._name].PlayHeadButt();
   }
   function OnExtendedPunch(index)
   {
      this.m_char_mc[index][this.m_char_mc[index]._name].PlayExtendedPunch();
   }
   function OnExtendedPunch1(index)
   {
      if(this.m_character[this.m_my_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayExtendedPunch1(this.m_character[this.m_opp_index].CharacterCode);
      }
      else if(this.m_character[this.m_opp_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayExtendedPunch1(this.m_character[this.m_my_index].CharacterCode);
      }
      else
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayExtendedPunch1();
      }
   }
   function OnKickRvr(index)
   {
      if(this.m_character[this.m_my_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayKickRVR(this.m_character[this.m_opp_index].CharacterCode);
      }
      else if(this.m_character[this.m_opp_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayKickRVR(this.m_character[this.m_my_index].CharacterCode);
      }
      else
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayKickRVR();
      }
   }
   function OnPunchRvr(index)
   {
      if(this.m_character[this.m_my_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayPunchRVR(this.m_character[this.m_opp_index].CharacterCode);
      }
      else if(this.m_character[this.m_opp_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayPunchRVR(this.m_character[this.m_my_index].CharacterCode);
      }
      else
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayPunchRVR();
      }
   }
   function OnAcHeadButtRvr(index)
   {
      if(this.m_character[this.m_my_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayAcHeadButtRvr(this.m_character[this.m_opp_index].CharacterCode);
      }
      else if(this.m_character[this.m_opp_index].CharacterCode == 1)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayAcHeadButtRvr(this.m_character[this.m_my_index].CharacterCode);
      }
      else
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayAcHeadButtRvr();
      }
   }
   function OnKick(index)
   {
      _global.echo("[OnKick]");
      this.m_resource.play_sound("kick", 100, 1);
      this.m_char_mc[index][this.m_char_mc[index]._name].PlayKick();
   }
   function OnBlock(index)
   {
      this.m_char_mc[index][this.m_char_mc[index]._name].PlayBlock();
   }
   function OnUnblock(index)
   {
      if(this.m_character[index].Y > 355)
      {
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayUnblock();
      }
   }
   function OnFall(index)
   {
      if(this.m_character[this.m_my_index].Health > 0)
      {
         this.m_resource.play_sound("fall", 100, 1);
         this.m_char_mc[index][this.m_char_mc[index]._name].PlayFall();
      }
   }
   function OnProjPositionChange(char_index, proj_index, x, y) /*: 6 3 2 5 4 */
   {
      this.m_effect_mc[char_index][proj_index].ChangePosition(x, y);
   }
   function OnProjRemove(index)
   {
   }
   function getCharX()
   {
      return this.m_character[this.m_my_index].X;
   }
   function setScore(nScore)
   {
      this.m_panel_mc.mScoreText.text = nScore.toString();
   }
   function playTed(char_index, lastFrame)
   {
      _global.echo("[playTed]char_index:" + char_index + " lastFrame:" + lastFrame);
      if(!lastFrame)
      {
         _global.echo("play:currFrame = " + this.m_char_mc[char_index][this.m_char_mc[char_index]._name].body._currentframe);
         this.m_char_mc[char_index][this.m_char_mc[char_index]._name].body.gotoAndPlay(36);
      }
      else
      {
         _global.echo("gotoAndPlay:currFrame = " + this.m_char_mc[char_index][this.m_char_mc[char_index]._name].body._currentframe);
         this.m_char_mc[char_index][this.m_char_mc[char_index]._name].body.gotoAndPlay(this.m_char_mc[char_index][this.m_char_mc[char_index]._name].body._totalframes - 1);
      }
   }
}
