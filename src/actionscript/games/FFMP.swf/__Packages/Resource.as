class Resource
{
   function Resource()
   {
   }
   function Setup(owner) /*: 22 21 */
   {
      _global.echo("test");
      _global.echo("test", 1);
      this.CLogger = _root._parent.CLogger;
      this.m_owner = owner;
      this.m_loader = this.m_owner._parent.MC_Loader;
      this.m_monitor_mc = this.m_owner._parent.nav;
      this.m_navigation_mc = this.m_owner._parent.nav;
      this.m_sounds_mc = this.m_owner._parent.createEmptyMovieClip("sounds", 4000);
      this.m_global_sound = new Sound(this.m_owner._parent);
      this.m_sound_lev = 0;
      this.toggle_sound("on");
      this.m_menus_mc = this.m_owner._parent.mcMenus;
      this.m_menus_mc.thisPanel = this;
      this.m_menus_mc.GameWorld_inst = GameWorld.Instance;
      this.m_menus_mc.swapDepths(6);
      this.m_readyToPlay = false;
      this.m_char_names = new Array("F00000105", "F00000112", "F00000102", "F00000103", "F00000104", "F00000113", "god", "F00000106", "F0000010D", "F00000107", "F0000010E", "F00000108", "F0000010F", "F0000010C", "F00000110", "F00000119", "F0000011D", "F00000124", "F0000011A", "F0000011E", "F00000125");
      this.m_char_params = new Array({chType: "squatch", code: _global.CC_F00000105, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 8, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "kane", code: _global.CC_F00000112, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 8, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "cinder", code: _global.CC_F00000102, half_width: 50, move_speed: 8, run_speed: 18, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 8, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "raj", code: _global.CC_F00000103, half_width: 50, move_speed: 8, run_speed: 18, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 12, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "yang", code: _global.CC_F00000104, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 12, p_2: 0, s_1: 0, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "oni", code: _global.CC_F00000113, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 12, p_2: 12, s_1: 0, s_1f: 0, p_2f: 0, ext_punchf: 0}, {code: _global.CC_GOD, half_width: 50, move_speed: 8, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, p_1: 0, p_2: 0, s_1: 8, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "cinder", code: _global.CC_F00000106, half_width: 50, move_speed: 8, run_speed: 18, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "cinder", code: _global.CC_F0000010D, half_width: 50, move_speed: 8, run_speed: 18, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "raj", code: _global.CC_F00000107, half_width: 50, move_speed: 8, run_speed: 18, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "raj", code: _global.CC_F0000010E, half_width: 50, move_speed: 8, run_speed: 18, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 0, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "yang", code: _global.CC_F00000108, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 0, s_1: 0, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "yang", code: _global.CC_F0000010F, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 0, s_1: 0, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "squatch", code: _global.CC_F0000010C, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "squatch", code: _global.CC_F00000110, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "bee", code: _global.CC_F00000119, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "bee", code: _global.CC_F0000011D, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "bee", code: _global.CC_F00000124, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "ted", code: _global.CC_F0000011A, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "ted", code: _global.CC_F0000011E, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0}, {chType: "ted", code: _global.CC_F00000125, half_width: 50, move_speed: 6, run_speed: 16, jump_velocity: 28, gravity: 2, ext_punch: 12, headbuttRVR: 6, kickRVR: 6, punchRVR: 6, p_1: 12, p_2: 12, s_1: 12, s_1f: 0, p_2f: 0, ext_punchf: 0});
      this.MC_Char = new Array();
      this.MC_Effect = new Array();
      this.play_music("music_menu", 100, 10000);
   }
   function LoadGameClips(char1_code, char2_code, arena_code) /*: 7 5 4 6 */
   {
      this.m_char1_name = this.m_char_names[char1_code];
      this.m_char2_name = this.m_char_names[char2_code];
      this.m_arena_name = this.m_char_names[arena_code];
      this.MC_Char.push(this.m_owner.createEmptyMovieClip("MC_Char0", 4));
      this.MC_Char.push(this.m_owner.createEmptyMovieClip("MC_Char1", 5));
      this.m_back_mc = this.m_owner.createEmptyMovieClip("MC_Back", 1);
      this.MC_Char[0].loadMovie(_global.ASSETS_PATH.toString() + this.m_char1_name + ".swf");
      this.MC_Char[1].loadMovie(_global.ASSETS_PATH + this.m_char2_name + ".swf");
      this.m_back_mc.loadMovie(_global.ASSETS_PATH + "backG.swf");
      this.m_owner.createEmptyMovieClip("MC_Effect0", 10);
      this.m_owner.createEmptyMovieClip("MC_Effect1", 11);
      this.m_owner.MC_Effect0.loadMovie(_global.ASSETS_PATH + this.m_char1_name + "_effects.swf");
      this.m_owner.MC_Effect1.loadMovie(_global.ASSETS_PATH + this.m_char2_name + "_effects.swf");
      _global.echo("--->>LoadGameClips--- = " + _global.baseURL);
      _global.echo("--->>LoadGameClips--- = " + _root.strBaseURL);
      _global.echo("--->>LoadGameClips--- = " + _global.ASSETS_PATH);
      _global.echo("--->>LoadGameClips--- = " + this.m_char2_name);
      _global.echo("--->>CLogger--- = " + this.CLogger);
      this.m_menus_mc.gotoAndStop("loading_arcade");
      this.m_menus_mc.you_image.gotoAndStop(this.GetCharName(char1_code));
      this.m_menus_mc.cpu_image.gotoAndStop(this.GetCharName(char2_code));
      this.m_menus_mc.cpu_image.gotoAndStop(this.m_menus_mc.cpu_image._currentframe + 4);
      var thisInstance = this;
      var bytesTotal;
      var bytesLoaded;
      var percentLoaded;
      this.m_loader.onEnterFrame = function()
      {
         if(thisInstance.MC_Char[0].getBytesTotal() > 100)
         {
            bytesTotal = thisInstance.MC_Char[0].getBytesTotal() + thisInstance.MC_Char[1].getBytesTotal() + thisInstance.m_owner.MC_Effect0.getBytesTotal() + thisInstance.m_owner.MC_Effect1.getBytesTotal() + thisInstance.m_back_mc.getBytesTotal();
            bytesLoaded = thisInstance.MC_Char[0].getBytesLoaded() + thisInstance.MC_Char[1].getBytesLoaded() + thisInstance.m_owner.MC_Effect0.getBytesLoaded() + thisInstance.m_owner.MC_Effect1.getBytesLoaded() + thisInstance.m_back_mc.getBytesLoaded();
         }
         if(bytesLoaded <= bytesTotal)
         {
            _global.echo("--->>LoadGameClips--- = " + bytesLoaded);
            percentLoaded = Math.floor(bytesLoaded / bytesTotal * 100);
            thisInstance.m_menus_mc.loading.gotoAndStop(percentLoaded);
         }
         if(thisInstance.MC_Char[0].getBytesLoaded() == thisInstance.MC_Char[0].getBytesTotal() && thisInstance.MC_Char[0].getBytesTotal() > 100)
         {
            if(thisInstance.MC_Char[1].getBytesLoaded() == thisInstance.MC_Char[1].getBytesTotal() && thisInstance.MC_Char[1].getBytesTotal() > 100)
            {
               if(thisInstance.m_owner.MC_Effect0.getBytesLoaded() == thisInstance.m_owner.MC_Effect0.getBytesTotal() && thisInstance.m_owner.MC_Effect1.getBytesLoaded() == thisInstance.m_owner.MC_Effect1.getBytesTotal() && thisInstance.m_owner.MC_Effect0.getBytesTotal() >= 100 && thisInstance.m_owner.MC_Effect1.getBytesTotal() >= 100)
               {
                  if(thisInstance.m_back_mc.getBytesLoaded() == thisInstance.m_back_mc.getBytesTotal() && thisInstance.m_back_mc.getBytesTotal() > 100)
                  {
                     thisInstance.CreateGameWorld();
                     removeMovieClip(this);
                  }
               }
            }
         }
      };
   }
   function CreateGameWorld()
   {
      _global.echo("[CreateGameWorld]", 1);
      var _loc5_ = this.MC_Char[0].attachMovie(this.m_char1_name, this.MC_Char[0]._name, 5);
      var _loc4_ = this.MC_Char[1].attachMovie(this.m_char2_name, this.MC_Char[1]._name, 5);
      _loc5_.setGameWorld(this.m_owner);
      _loc4_.setGameWorld(this.m_owner);
      _global.echo("mcChar0.setOResource = " + _loc5_.setOResource, 1);
      _global.echo("mcChar1.setOResource = " + _loc4_.setOResource, 1);
      _loc5_.setOResource(this);
      _loc4_.setOResource(this);
      _loc5_.setMyName(this.m_char1_name);
      _loc4_.setMyName(this.m_char2_name);
      _loc5_.bDeathAmimation = false;
      _loc5_.bReadyForNextAnim = true;
      _loc4_.bDeathAmimation = false;
      _loc4_.bReadyForNextAnim = true;
      this.m_back_mc.attachMovie("back", "back", 5);
      this.m_back_mc.back.gotoAndStop(2);
      this.MC_Effect[0] = new Array();
      this.MC_Effect[1] = new Array();
      for(var _loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         this.MC_Effect[0].push(this.m_owner.MC_Effect0.attachMovie(this.m_char1_name + "_effects", this.m_char1_name + "_effects" + _loc3_, _loc3_));
         this.MC_Effect[1].push(this.m_owner.MC_Effect1.attachMovie(this.m_char2_name + "_effects", this.m_char2_name + "_effects" + _loc3_, _loc3_));
      }
      GameWorld.__get__Instance().SetupCharacters();
      this.m_menus_mc._visible = false;
      this.PlayWaitingAnimation();
   }
   function PlayWaitingAnimation()
   {
      _global.echo("[PlayWaitingAnimation]");
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc.messages.gotoAndPlay("waiting");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function get Char_Array()
   {
      return this.MC_Char;
   }
   function get Effect_Array()
   {
      return this.MC_Effect;
   }
   function get Monitor_MC()
   {
      return this.m_monitor_mc;
   }
   function CharParams(char_index)
   {
      return this.m_char_params[char_index];
   }
   function GetCharName(char_index)
   {
      return this.m_char_names[char_index];
   }
   function ApplyGlowFilter(movieToApply)
   {
      var _loc2_ = new flash.filters.GlowFilter(255, 0.8, 16, 16, 2, 3, false, false);
      var _loc1_ = new Array();
      _loc1_.push(_loc2_);
      movieToApply.filters = _loc1_;
   }
   function DisableGlowFilter(movieToDisable)
   {
      var _loc1_ = new Array();
      movieToDisable.filters = _loc1_;
   }
   function PlayDarkerBGAnimation()
   {
      var _loc2_ = _root.nav.sp_dark.attachMovie("special_dark", "special_dark", 2);
   }
   function PlayRoundStartAnimation(round_no)
   {
      this.m_menus_mc.gotoAndStop("messages");
      if(round_no < 3)
      {
         this.m_menus_mc.messages.gotoAndPlay("round" + round_no);
      }
      else
      {
         this.m_menus_mc.messages.gotoAndPlay("fight");
      }
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
      this.m_menus_mc.messages.onEnterFrame = mx.utils.Delegate.create(this, this.CheckIfReadyToPlay);
   }
   function PlayKOAnimation()
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc.messages.gotoAndPlay("ko");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function PlayTimeOutAnimation()
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc.messages.gotoAndPlay("out_of_time");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function PlayGameOverAnimationFirst(winner_name, looser_name)
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc.messages.gotoAndPlay("eve");
      this.m_menus_mc.messages.winnerName = winner_name;
      this.m_menus_mc.messages.looserName = looser_name;
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function PlayGameOverAnimation(winner_name, looser_name)
   {
      this.m_menus_mc.gotoAndStop("youWin");
      this.m_menus_mc.winLose.winChar.gotoAndStop(winner_name + "_f");
      this.m_menus_mc.winLose.winChar.txtWin.txt.text = winner_name;
      this.m_menus_mc.winLose.looseChar.gotoAndStop(looser_name + "_f");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function PlayLogOutAnimation()
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc.messages.gotoAndPlay("oppLeft");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function playVictoryAnimation()
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function playDefitAnimation()
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function PlayDisconnectedAnimation()
   {
      this.m_menus_mc.gotoAndStop("messages");
      this.m_menus_mc.messages.gotoAndPlay("oppDisconnect");
      this.m_menus_mc._visible = true;
      this.m_menus_mc.messages.readyToPlay = undefined;
      this.m_readyToPlay = false;
   }
   function DisableMessages()
   {
      this.m_menus_mc._visible = false;
   }
   function get IfReadyToPlay()
   {
      return this.m_readyToPlay;
   }
   function PlayTransform(owner, index, back_transform, char_code, x, y) /*: 7 0 0 0 0 6 5 */
   {
      this.MC_Char[index].attachMovie("transformation", "transformation", 100, {_x: x, _y: y - 91});
      if(back_transform)
      {
         this.MC_Char[index].transformation.goToAndPlay("return");
      }
      else
      {
         this.MC_Char[index].transformation.goToAndPlay(1);
      }
      this.MC_Char[index].transformation.index = index;
      this.MC_Char[index].transformation.char_code = char_code;
      this.MC_Char[index].transformation.owner = owner;
      this.MC_Char[index].transformation.back_transform = back_transform;
      this.MC_Char[index].transformation.TransformReady = function()
      {
         _global.echo("\t\tTransformReady");
         this.owner.TransformCharacter(this.index, this.char_code, this.back_transform);
      };
   }
   function ChangeEffectMovies(index, char_code)
   {
      for(var _loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         this.MC_Effect[index][_loc3_].removeMovieClip();
         delete this.MC_Effect[index][_loc3_];
      }
      this.MC_Effect[index].splice(0);
      for(_loc3_ = 0; _loc3_ < _global.GW_MAX_PROJECTILES; _loc3_++)
      {
         this.MC_Effect[index].push(this.m_owner["MC_Effect" + index].attachMovie(this.GetCharName(char_code) + "_effects", this.GetCharName(char_code) + "_effects" + _loc3_, _loc3_));
      }
      return this.MC_Effect;
   }
   function toggle_sound(sound_state)
   {
      _global.echo("[toggle_sound]::sound_state:" + sound_state);
      this.m_global_sound.setVolume(this.m_sounds_mc._parent._parent._parent.user_cls.getSoundFXVolume());
   }
   function play_sound(id, vol, loop) /*: 6 3 5 4 */
   {
      if(this.m_sound_lev == undefined)
      {
         this.m_sound_lev = 0;
      }
      this.m_sound_lev++;
      this.m_sound_lev %= 16;
      _global.echo("[play_sound]::id:" + id + " vol:" + vol, 1);
      this.m_sounds_mc.createEmptyMovieClip("fx_" + id, this.m_sound_lev);
      this["fx_" + id] = new Sound(this.m_sounds_mc["fx_" + id]);
      this["fx_" + id].attachSound(id);
      this["fx_" + id].setVolume(this.m_sounds_mc._parent._parent._parent.user_cls.getSoundFXVolume());
      this["fx_" + id].start(0, loop);
   }
   function play_music(id, vol)
   {
      if(this[id + "_state"] != "on")
      {
         if(this.m_sound_lev == undefined)
         {
            this.m_sound_lev = 0;
         }
         this.m_sound_lev++;
         this.m_sound_lev %= 16;
         this.m_sounds_mc.createEmptyMovieClip(id, 200 + this.m_sound_lev);
         this[id] = new Sound(this.m_sounds_mc[id]);
         this[id].attachSound(id);
         this[id].setVolume(this.m_sounds_mc._parent._parent._parent.user_cls.getSoundFXVolume());
         this[id].start(0, 1000000);
         this[id + "_state"] = "on";
      }
   }
   function stop_music(id)
   {
      this[id + "_state"] = "off";
      this[id].stop();
   }
   function move_sound(char, action)
   {
      switch(action)
      {
         case "start":
            this.m_sounds_mc.createEmptyMovieClip(char + "_move", 100 + char);
            this[char + "_move"] = new Sound(this.m_sounds_mc[char + "_move"]);
            this[char + "_move"].attachSound("move");
            this[char + "_move"].setVolume(this.m_sounds_mc._parent._parent._parent.user_cls.getSoundFXVolume());
            this[char + "_move"].start(0, 1000000);
            this[char + "_move_sound"] = true;
            break;
         case "stop":
            this[char + "_move"].stop();
            this[char + "_move_sound"] = false;
            break;
      }
   }
   function CheckIfReadyToPlay()
   {
      if(this.m_menus_mc.messages.readyToPlay != undefined)
      {
         this.m_readyToPlay = true;
         this.m_menus_mc.messages.onEnterFrame = null;
      }
      else
      {
         this.m_readyToPlay = false;
      }
   }
}
