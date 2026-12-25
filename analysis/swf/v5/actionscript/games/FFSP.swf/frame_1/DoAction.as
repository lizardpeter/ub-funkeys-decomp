function numbers_to_assets(n_len, n_id, n_amount, n_path, include_zeros)
{
   switch(include_zeros)
   {
      case true:
         n_broken = n_amount.toString();
         temp_zero = "";
         a = n_len;
         while(a > n_broken.length)
         {
            temp_zero += "0";
            a--;
         }
         n_broken = temp_zero + n_broken;
         a = 0;
         while(a < n_len)
         {
            n_path[n_id + (a + 1)].gotoAndStop(Number(n_broken.substr(a,1)) + 1);
            a++;
         }
         n_path.d1;
         break;
      case false:
         a = 1;
         while(a <= n_len)
         {
            n_path[n_id + a]._visible = a > n_len - Number(n_amount).toString().length;
            a++;
         }
         n_broken = n_amount.toString();
         temp_zero = "";
         a = n_len;
         while(a > n_broken.length)
         {
            temp_zero += "0";
            a--;
         }
         n_broken = temp_zero + n_broken;
         a = 0;
         while(a < n_len)
         {
            n_path[n_id + (a + 1)].gotoAndStop(Number(n_broken.substr(a,1)) + 1);
            a++;
         }
         n_path.d1;
      default:
         return;
   }
}
function numbers_to_text(n_len, n_amount, n_path, n_var)
{
   n_broken = n_amount.toString();
   temp_zero = "";
   a = n_len;
   while(a > n_broken.length)
   {
      temp_zero += "0";
      a--;
   }
   n_broken = temp_zero + n_broken;
   n_path[n_var] = n_broken;
   n_path.d1;
}
function toggle_sound(ss)
{
   sound_state = ss;
   myGlobal_sound.setVolume(100 * (sound_state == "on"));
}
function play_sound(id, vol, loop)
{
   if(sound_lev == undefined)
   {
      sound_lev = 0;
   }
   sound_lev++;
   sound_lev %= 16;
   sounds.createEmptyMovieClip("fx_" + id,sound_lev);
   root["fx_" + id] = new Sound(sounds["fx_" + id]);
   root["fx_" + id].attachSound(id);
   root["fx_" + id].setVolume(this._parent._parent.user_cls.getSoundFXVolume());
   root["fx_" + id].start(0,loop);
}
function check_fx_on()
{
   for(cf in sounds)
   {
      temp_label = cf.toString();
   }
}
function play_music(id, vol)
{
   if(root[id + "_state"] != "on")
   {
      if(music_lev == undefined)
      {
         music_lev = 0;
      }
      music_lev++;
      music_lev %= 16;
      sounds.createEmptyMovieClip(id,200 + music_lev);
      root[id] = new Sound(sounds[id]);
      root[id].attachSound(id);
      root[id].setVolume(this._parent._parent.user_cls.getSoundFXVolume());
      root[id].start(0,1000000);
      root[id + "_state"] = "on";
   }
}
function stop_music(id)
{
   root[id + "_state"] = "off";
   root[id].stop();
}
function move_sound(char, action)
{
   switch(action)
   {
      case "start":
         sounds.createEmptyMovieClip(char + "_move",100 + (char == "you"));
         root[char + "_move"] = new Sound(sounds[char + "_move"]);
         root[char + "_move"].attachSound("move");
         root[char + "_move"].setVolume(this._parent._parent.user_cls.getSoundFXVolume());
         root[char + "_move"].start(0,1000000);
         root[char + "_move_sound"] = true;
         break;
      case "stop":
         root[char + "_move"].stop();
         root[char + "_move_sound"] = false;
      default:
         return;
   }
}
function start_key_combo()
{
   combo_timer = combo_duration - 1;
   key_object = createEmptyMovieClip(you,1010);
   key_object.onEnterFrame = function()
   {
      if(you.stuck)
      {
         return undefined;
      }
      key_up = Key.isDown(38);
      key_down = Key.isDown(40);
      key_left = Key.isDown(37);
      key_right = Key.isDown(39);
      key_z = Key.isDown(90);
      key_x = Key.isDown(88);
      key_c = Key.isDown(67);
      key_space = Key.isDown(32);
      if(key_up && !key_up_pressed || key_down && !key_down_pressed || key_left && !key_left_pressed || key_right && !key_right_pressed || key_z && !key_z_pressed || key_x && !key_x_pressed || key_c && !key_c_pressed || key_space && !key_space_pressed || key_a && !key_a_pressed || key_s && !key_s_pressed || key_d && !key_d_pressed)
      {
         if(you._xscale == -100)
         {
            switch(the_key_on)
            {
               case "right":
                  the_key = "right";
                  break;
               case "left":
                  the_key = "left";
                  break;
               default:
                  the_key = the_key_on;
            }
         }
         else
         {
            switch(the_key_on)
            {
               case "right":
                  the_key = "right";
                  break;
               case "left":
                  the_key = "left";
                  break;
               default:
                  the_key = the_key_on;
            }
         }
         for(sc in key_combo[you.character])
         {
            ideal_key = key_combo[you.character][sc].combo[key_log];
            if(ideal_key == the_key && combo_possibles[sc] != "bad")
            {
               if(key_log + 1 == key_combo[you.character][sc].combo.length)
               {
                  combo = true;
                  combo_check(you,key_combo[you.character][sc]);
               }
            }
            if(ideal_key != the_key)
            {
               combo = false;
               combo_possibles[sc] = "bad";
            }
         }
         key_press = true;
         combo_timer = 0;
         key_log++;
         combo_bads = 0;
         for(cb in combo_possibles)
         {
            combo_bads += combo_possibles[cb] == "bad";
         }
         if(combo_bads == combo_possibles.length)
         {
            reset_combo_keys();
         }
         if(key_right)
         {
            key_right_pressed = true;
         }
         if(key_left)
         {
            key_left_pressed = true;
         }
         root["key_" + the_key_on + "_pressed"] = true;
      }
      combo_timer++;
      if(combo_timer == combo_duration)
      {
         reset_combo_keys();
      }
      if(!combo)
      {
         if(key_z && !key_z_press)
         {
            key_z_press = true;
            basic_move("punch",you);
         }
         if(key_a && !key_a_press)
         {
            key_a_press = true;
         }
         if(key_x && !key_x_press)
         {
            key_x_press = true;
            basic_move("kick",you);
         }
         if(key_s && !key_s_press)
         {
            key_s_press = true;
         }
         if(key_c && !key_c_press)
         {
            key_c_press = true;
            basic_move("headbutt",you);
         }
         if(key_d && !key_d_press)
         {
            key_d_press = true;
         }
         if(key_space && !key_space_press)
         {
            key_space_press = true;
         }
         if(key_down && !key_down_press)
         {
            key_down_press = true;
            basic_move("block",you);
         }
         if(key_up && !key_up_press)
         {
            key_up_press = true;
            basic_move("jump",you);
         }
         if(!key_down && key_down_press)
         {
            key_down_press = false;
            if(you.animation == "block")
            {
               release_block(you);
            }
         }
         if(!key_z && key_z_press)
         {
            key_z_press = false;
         }
         if(!key_a && key_a_press)
         {
            key_a_press = false;
         }
         if(!key_x && key_x_press)
         {
            key_x_press = false;
         }
         if(!key_s && key_s_press)
         {
            key_s_press = false;
         }
         if(!key_c && key_c_press)
         {
            key_c_press = false;
         }
         if(!key_d && key_d_press)
         {
            key_d_press = false;
         }
         if(!key_space && key_space_press)
         {
            key_space_press = false;
         }
         if(!key_up && key_up_press)
         {
            key_up_press = false;
         }
      }
   };
   key_listener = new Object();
   key_listener.onKeyDown = function()
   {
      switch(Key.getCode())
      {
         case 37:
            the_key_on = "left";
            break;
         case 38:
            the_key_on = "up";
            break;
         case 39:
            the_key_on = "right";
            break;
         case 40:
            the_key_on = "down";
            break;
         case 88:
            the_key_on = "x";
            break;
         case 90:
            the_key_on = "z";
            break;
         case 67:
            the_key_on = "c";
            break;
         case 83:
            the_key_on = "s";
            break;
         case 68:
            the_key_on = "d";
            break;
         case 32:
            the_key_on = "space";
            break;
         case 65:
            the_key_on = "a";
         default:
            return;
      }
   };
   key_listener.onKeyUp = function()
   {
      key_left_pressed = false;
      key_right_pressed = false;
      key_up_pressed = false;
      key_down_pressed = false;
      key_z_pressed = false;
      key_x_pressed = false;
      key_c_pressed = false;
      key_d_pressed = false;
      key_a_pressed = false;
      key_space_pressed = false;
      key_s_pressed = false;
   };
   Key.addListener(key_listener);
}
function stop_key_combo()
{
   _global.echo("[stop_key_combo]");
   key_object.removeMovieClip();
   Key.removeListener(key_listener);
   key_up = false;
   key_down = false;
   key_left = false;
   key_right = false;
   key_z = false;
   key_a = false;
   key_x = false;
   key_c = false;
   key_d = false;
   key_space = false;
   key_s = false;
   reset_combo_keys();
}
function reset_combo_keys()
{
   combo = false;
   key_log = 0;
   combo_possibles = new Array(key_combo[you.character].length);
}
function reset_combo_wait(type_of, trg_name)
{
   root[type_of + "_" + trg_name] = false;
}
function combo_check(trg, obj)
{
   no_combo = false;
   if(obj.my_class != "damageC")
   {
      if(trg == you)
      {
         if(nav.mcYourBar.mcBar.mcMeter._currentframe != nav.mcYourBar.mcBar.mcMeter._totalframes)
         {
            trace("_YOUcharacter return");
            return undefined;
         }
         nav.mcYourBar.mcBar.mcMeter.gotoAndPlay(1);
      }
      else
      {
         if(nav.mcOppBar.mcBar.mcMeter._currentframe != nav.mcOppBar.mcBar.mcMeter._totalframes)
         {
            trace("_CPUcharacter return");
            return undefined;
         }
         nav.mcOppBar.mcBar.mcMeter.gotoAndPlay(1);
      }
   }
   if(!no_combo)
   {
      switch(trg.animation)
      {
         case "ready":
         case "move":
         case "run":
         case "block":
         case "kick":
         case "punch":
            trg.animation = obj.type;
            check_animation(trg);
            body_cycle(trg);
            trg.comboSoundId = trg.finkeyType + "_" + obj.type;
            play_sound(trg.finkeyType + "_" + obj.type,100,0);
            if(trg.data.transform_state == "transformed")
            {
               trg.data.transform_state = "waiting";
            }
            echo(obj.type);
            switch(obj.type)
            {
               case "muddy_uppercut":
               case "stampede":
               case "frog_rain":
               case "immaculate_deception":
               case "headed_dog":
               case "cross_smash":
               case "fish_loaves":
               case "god_slap":
               case "lightning_strike":
                  special_dark(trg._name);
            }
            switch(obj.my_class)
            {
               case "exception_01":
                  trg.body.land_x = trg.enemy.ix;
                  beam_me_up(trg);
                  break;
               case "projectile":
               case "static":
                  trg.body.launch_x = trg.enemy.ix;
                  wait_for_trigger(trg,obj);
                  break;
               case "normal":
                  setup_detection(trg,"combo",obj);
                  break;
               case "damageC":
                  setup_detection(trg,"RVR",obj);
                  break;
               case "transform":
                  trg.animation = "transform";
                  check_animation(trg);
                  body_cycle(trg);
                  wait_for_transform(trg,obj);
            }
         default:
            return;
      }
   }
}
function make_camera()
{
   camera = all.createEmptyMovieClip("camera",1000);
   camera_limit = (back_max - stage_w) * 0.5;
   camera_slide = 0.05;
   camera_target = you;
   all._x = 0;
   camera.onEnterFrame = move_camera;
}
function move_camera()
{
   root_coord_x = camera_target._x + back._x;
   this.adjust_x = ((camera_target._xscale == 100) - (camera_target._xscale == -100)) * 100;
   this.pot_x = - root_coord_x + stage_w * 0.5 + this.adjust_x;
   this.pot_x = Math.min(Math.max(this.pot_x,- camera_limit),camera_limit);
   this.movement = (this.pot_x - all._x) * camera_slide;
   all._x += this.movement;
   behind._x = - all._x;
}
function shake()
{
   all.count = 0;
   all.wave = 20;
   all.onEnterFrame = function()
   {
      this.count += 1;
      this.shake = Math.sin(this.count) * this.wave;
      this.wave *= 0.9;
      this._y = int(this.shake);
      if(this.wave < 1)
      {
         delete this.onEnterFrame;
         this._y = 0;
      }
   };
}
function wait_for_trigger(trg, obj)
{
   trigger = trg.body.createEmptyMovieClip("trigger",1040);
   trigger.obj = obj;
   trigger.onEnterFrame = function()
   {
      if(this._parent.projectile != undefined)
      {
         place_projectile(this._parent._parent,this.obj,this._parent.projectile._x);
         if(this._parent.projectile._x == undefined)
         {
            this.removeMovieClip();
         }
      }
   };
}
function wait_for_transform(trg, obj)
{
   trigger = trg.body.createEmptyMovieClip("trigger",1040);
   trigger.obj = obj;
   trigger.onEnterFrame = function()
   {
      if(this._parent.transform_ready)
      {
         transform_god(this._parent._parent,this.obj);
         this.removeMovieClip();
      }
   };
}
function beam_me_up(trg)
{
   trigger = trg.body.createEmptyMovieClip("trigger",1040);
   trigger.onEnterFrame = function()
   {
      if(this._parent.projectile != undefined)
      {
         beam_me_down(this._parent._parent,this._parent.land_x);
         this.removeMovieClip();
      }
   };
}
function beam_me_down(trg, land_x)
{
   trg.gotoAndStop("jump");
   trg.body.gotoAndStop("down");
   trg.x = land_x + 100 * ((trg.ix < land_x) - (trg.ix > land_x));
   trg._y = -20;
   trg.y = trg._y;
   trg.max_speed = 0;
   trg.acceleration = 0;
   trg.shadow_start_y = trg.body.shadow._y;
   jumper = trg.createEmptyMovieClip("jumper",1050);
   jumper.jump_vel = 0;
   jumper.me = trg;
   jumper.onEnterFrame = jump_logic;
}
function special_dark(trg_name)
{
   behind.attachMovie("special_dark","special_dark",200);
   behind.special_dark.parent = trg_name;
}
function make_smoke(trg, type_of)
{
   pro_lev++;
   pro_lev %= 50;
   smoke = effects.attachMovie(type_of + "_smoke",type_of + "_smoke" + pro_lev,pro_lev + 200);
   smoke._xscale = trg._xscale;
   smoke._x = trg.ix;
   smoke._y = ground;
   smoke.onEnterFrame = projectile_hit_logic;
}
function place_projectile_hit(type_name, x, y)
{
   pro_lev++;
   pro_lev %= 50;
   projectile_hit = effects.attachMovie("kick" + random(1) + "_hit",type_name + "_hit" + pro_lev,pro_lev + 300);
   projectile_hit._x = x;
   projectile_hit._y = y;
   projectile_hit.onEnterFrame = projectile_hit_logic;
}
function projectile_hit_logic()
{
   if(this._currentframe == this._totalframes)
   {
      this.removeMovieClip();
   }
}
function place_projectile(trg, obj, launch_x)
{
   pro_lev++;
   pro_lev %= 50;
   trg.speed = 0;
   trg.acceleration = 0;
   if(trg == you)
   {
      if(_YOUcharacter == "F00000104" || _YOUcharacter == "F00000108" || _YOUcharacter == "F0000010F")
      {
         projectile = effects.attachMovie("halo_toss",trg.animation + pro_lev,pro_lev + 300);
      }
      else
      {
         projectile = effects.attachMovie(trg.animation,trg.animation + pro_lev,pro_lev + 300);
      }
   }
   else if(_CPUcharacter == "F00000104" || _CPUcharacter == "F00000108" || _CPUcharacter == "F0000010F")
   {
      projectile = effects.attachMovie("halo_toss",trg.animation + pro_lev,pro_lev + 300);
   }
   else
   {
      projectile = effects.attachMovie(trg.animation,trg.animation + pro_lev,pro_lev + 300);
   }
   if(trg.body.projectile._x == undefined)
   {
      projectile_coord_x = trg.body.launch_x;
      projectile_coord_y = ground;
   }
   else
   {
      projectile_coord_x = (trg.body._x + trg.body.projectile._x) * (trg._xscale * 0.01) + trg.ix;
      projectile_coord_y = trg.body._y + trg.body.projectile._y + trg.iy;
   }
   projectile._xscale = trg._xscale;
   projectile._x = projectile_coord_x;
   projectile._y = projectile_coord_y;
   projectile.character = "projectile";
   if(trg._name == "you")
   {
      projectile.speed = config[trg._name][trg.character][trg.animation + "_speed"] * (projectile._xscale * 0.01);
      projectile.damage = config[trg._name][trg.character][trg.animation + "_damage"];
      projectile.wave = config[trg._name][trg.character][trg.animation + "_distance"];
   }
   else
   {
      projectile.speed = config[trg._name][game_mode][trg.character][trg.animation + "_speed"] * (projectile._xscale * 0.01);
      projectile.damage = config[trg._name][game_mode][trg.character][trg.animation + "_damage"];
      projectile.wave = config[trg._name][game_mode][trg.character][trg.animation + "_distance"];
   }
   projectile.parent = trg;
   projectile.coord = {};
   projectile.obj = obj;
   switch(obj.my_class)
   {
      case "projectile":
      case "static":
         projectile.onEnterFrame = projectile_logic;
   }
   projectile_detect(projectile);
}
function projectile_logic()
{
   this._x -= this.speed;
   if(this._x - this.attack._x - this._width * 0.5 > back_max && this.speed < 0 || this._x - this.attack._x + this._width * 0.5 < back_min && this.speed > 0 || this._currentframe == this._totalframes)
   {
      trace("this.removeMovieClip();");
      if(this.obj.type == "p_start3")
      {
         this.parent.body.gotoAndPlay(this.parent.body._totalframes - 1);
      }
      this.removeMovieClip();
   }
   get_projectile_coords(this);
}
function exception_01_logic()
{
   this.y -= this.jump_vel;
   this.jump_vel -= gravity;
   this.y = Math.min(this.y,ground);
   this.iy = int(this.y);
   this._y = this.iy;
   if(this.iy == ground)
   {
      this.gotoAndPlay("miss_land");
      delete this.onEnterFrame;
      set_interval("return_setup",0.3,[this]);
      this.detect.removeMovieClip();
   }
   get_projectile_coords(this);
}
function get_projectile_coords(trg)
{
   coord_x = all._x + trg._x + characters._x;
   attack_coord_x = trg.attack._x * (trg._xscale * 0.01);
   coord_y = all._y + trg._y + characters._y;
   attack_coord_y = trg.attack._y;
   trg.coord.attack = {x:coord_x + attack_coord_x,y:coord_y + attack_coord_y};
}
function projectile_detect(trg)
{
   detect = trg.createEmptyMovieClip("detect",1020);
   detect.resulting = trg.obj.resulting;
   detect.enemy = trg.parent.enemy;
   detect.onEnterFrame = function()
   {
      this.attack_width = this._parent.attack._width;
      this.attack_height = this._parent.attack._height;
      this.attack_x = this._parent.coord.attack.x;
      this.attack_y = this._parent.coord.attack.y;
      this.enemy_width = this._parent.parent.enemy.body.hit._width;
      this.enemy_height = this._parent.parent.enemy.body.hit._height;
      this.enemy_x = this._parent.parent.enemy.coord.hit.x;
      this.enemy_y = this._parent.parent.enemy.coord.hit.y;
      this.hit_x = Math.abs(this.attack_x - this.enemy_x) - (this.attack_width + this.enemy_width) * 0.5;
      this.hit_y = Math.abs(this.attack_y - this.enemy_y) - (this.attack_height + this.enemy_height) * 0.5;
      if(this.enemy._name == "cpu" && !this.block_chance)
      {
         this.block_chance = true;
         rnd = int(Math.random() * 100) + 1;
         if(rnd <= this.enemy.data.block_chance)
         {
            this.enemy.auto_direction = 0;
            basic_move("block",this.enemy);
            block_wait(this.enemy);
         }
      }
      this.hit = this.hit_x <= 0 && this.hit_y <= 0 && !isNaN(this.hit_x) && !isNaN(this.hit_y);
      if(this.hit)
      {
         if(!this.already_damaged)
         {
            if(this._parent.parent.enemy.animation == "block")
            {
               var damage = int(this._parent.damage / 2);
            }
            else
            {
               var damage = int(this._parent.damage);
            }
            _global.echo("damage = " + damage);
            trace(this._parent.parent.enemy.animation);
            update_health(this._parent.parent.enemy,damage,this._parent.parent.enemy.animation != "block",this.resulting,false);
            this.already_damaged = true;
         }
         switch(this._parent.obj.my_class)
         {
            case "projectile":
               if(this._parent.parent.finkeyType == "raj")
               {
                  _root.play_sound("hairball_hit",100,0);
               }
               else
               {
                  _root.play_sound("kick_land",100,0);
               }
               place_projectile_hit(this._parent.obj.type,this._parent.parent.enemy.ix,this.attack_y);
               if(!this._parent.obj.keep)
               {
                  if(!this._parent.obj.honey)
                  {
                     this._parent.removeMovieClip();
                  }
                  else
                  {
                     this._parent.gotoAndPlay(2);
                     this._parent.speed = 0;
                     this.removeMovieClip();
                  }
               }
               else
               {
                  this._parent.speed *= -1;
                  checkBumerang(this._parent);
                  this.removeMovieClip();
               }
               break;
            case "static":
               _root.play_sound("kick_land",100,0);
               place_projectile_hit(this._parent.obj.type,this._parent.parent.enemy.ix,this.attack_y);
               this.removeMovieClip();
            default:
               return;
         }
      }
   };
}
function checkBumerang(trg)
{
   trace("[checkBumerang]");
   detect = trg.createEmptyMovieClip("detect1",1021);
   detect.onEnterFrame = function()
   {
      trace("!!!");
      if(this._parent.parent._xscale > 0)
      {
         trace("this._parent._x = " + this._parent._x);
         trace("this._parent._parent = " + this._parent.parent);
         trace("this._parent._parent._x = " + this._parent.parent._x);
         if(this._parent._x >= this._parent.parent._x)
         {
            this._parent.parent.body.gotoAndPlay(36);
            this._parent.removeMovieClip();
         }
      }
      if(this._parent.parent._xscale < 0)
      {
         if(this._parent._x <= this._parent.parent._x)
         {
            this._parent.parent.body.gotoAndPlay(36);
            this._parent.removeMovieClip();
         }
      }
   };
}
function stuck_fix(trg)
{
   if((trg.body._currentframe == 1 || trg._currentframe > 200 && trg.jumper == undefined) && trg.data.health > 0 && trg.enemy.data.health > 0)
   {
      trg.frame_bug++;
      if(trg.frame_bug >= 3)
      {
         echo(trg._name + " frame bug = " + (trg.body._currentframe == 1) + " / " + (trg._currentframe > 130 && trg.jumper == undefined));
         trg.jumper.removeMovieClip();
         trg.body.gotoAndStop("ready");
         trg.animation = "ready";
         trg.frame_bug = 0;
      }
   }
   else
   {
      trg.frame_bug = 0;
   }
}
function jumpStuck_fix(trg)
{
   if(trg.animation == "jump" && trg.iy == ground && trg.body._currentframe == 6)
   {
      trg.jumpFrame_bug++;
      if(trg.jumpFrame_bug >= 1)
      {
         echo(trg._name + " frame bug");
         trg.jumper.removeMovieClip();
         trg.body.gotoAndStop(1);
         trg.gotoAndStop("ready");
         trg.animation = "ready";
         trg.jumpFrame_bug = 0;
      }
   }
   else
   {
      trg.jumpFrame_bug = 0;
   }
}
function basic_move(pot_move, trg)
{
   if(trg.animation == "death")
   {
   }
   switch(pot_move)
   {
      case "kick":
      case "punch":
      case "headbutt":
         switch(trg.animation)
         {
            case "move":
            case "ready":
            case "run":
               make_move(trg,pot_move);
               setup_detection(trg,"basic");
               play_sound(pot_move,100,0);
               if(trg.ix < trg.enemy.ix)
               {
                  trg._xscale = -100;
               }
               if(trg.ix > trg.enemy.ix)
               {
                  trg._xscale = 100;
               }
         }
         break;
      case "block":
         if(trg.ix < trg.enemy.ix)
         {
            trg._xscale = -100;
         }
         if(trg.ix > trg.enemy.ix)
         {
            trg._xscale = 100;
         }
         make_move(trg,pot_move);
         break;
      case "jump":
         make_move(trg,pot_move);
      default:
         return;
   }
}
function release_block(trg)
{
   trg.body.gotoAndPlay("release");
   if(trg.auto_pilot != undefined)
   {
      counter_attack(trg);
   }
}
function check_obstruct(trg)
{
   block_dist = trg._x - trg.enemy._x;
   cpu.blocked = false;
   if(trg.iy == ground && trg.enemy.iy == ground && cpu.animation != "fall" && cpu.animation != "invisible")
   {
      if(block_dist > -80 && block_dist < -45)
      {
         key_right = false;
         if(cpu.auto_direction == -1)
         {
            cpu.blocked = true;
         }
      }
      if(block_dist < 80 && block_dist > 45)
      {
         key_left = false;
         if(cpu.auto_direction == 1)
         {
            cpu.blocked = true;
         }
      }
   }
}
function check_jump(trg)
{
   if(trg.hit_back == 0 && trg.animation != "hit" && trg.animation != "fall" && trg.animation != "invisible")
   {
      jumper = trg.createEmptyMovieClip("jumper",1050);
      jumper.jump_vel = trg.data.jump_power;
      play_sound("jump1",100,0);
      trg.body.gotoAndPlay(1);
      jumper.onEnterFrame = jump_wait;
   }
}
function jump_wait()
{
   if(this._parent.body._currentframe == 3)
   {
      delete this.onEnterFrame;
      this._parent.max_speed = int(this._parent.data.run_speed * 0.75);
      this._parent.speed = this._parent.max_speed * jumper._parent.jump_x;
      this._parent.acceleration = this._parent.max_speed;
      make_smoke(this._parent,"jump");
      this.onEnterFrame = jump_logic;
   }
   if(this._parent.body._currentframe > 3)
   {
      this._parent.body.gotoAndPlay(1);
   }
}
function jump_logic()
{
   this._parent.y -= this.jump_vel;
   this.jump_vel -= gravity;
   this._parent.y = Math.min(this._parent.y,ground);
   this._parent.iy = int(this._parent.y);
   this._parent._y = this._parent.iy;
   this.frame = this._parent.body._currentframe;
   if(this._parent.auto_pilot == undefined)
   {
      if(key_x && !this.kick)
      {
         this.kick = true;
      }
   }
   if(this._parent.auto_pilot != undefined && this.auto_kick)
   {
      this.kick = true;
   }
   if(this.frame > 4)
   {
      this.kick = false;
   }
   if(this._parent.auto_pilot == undefined)
   {
   }
   if(this.jump_vel <= 0 && this._parent.iy != ground)
   {
      this._parent.body.gotoAndStop("down");
      if(this._parent.auto_pilot == undefined && this._parent.pot == 0 && this.kick)
      {
         this._parent.auto_direction = (- this._parent._xscale) * 0.01;
      }
   }
   this._parent.body.shadow._y = ground - this._parent.iy;
   if(this._parent.iy == ground)
   {
      if(!this._parent.body.landingPlayed)
      {
         this._parent.body.landingPlayed = true;
         this._parent.body.gotoAndPlay(9);
      }
      if(this._parent.body._currentframe == this._parent.body._totalframes)
      {
         if(this._parent.auto_pilot == undefined)
         {
            this._parent.auto_direction = 0;
         }
         play_sound("jump_land",100,0);
         make_smoke(this._parent,"land");
         this.jx = this._parent.jump_x;
         this._parent.jump_x = 0;
         this._parent.speed = 0;
         this._parent.acceleration = 0;
         this._parent.run_timer = 0;
         this._parent.body.gotoAndPlay(5);
         this._parent.iy = ground;
         this._parent.animation = "ready";
         if(key_right - key_left == this.jx)
         {
            this._parent.speed = this._parent.data.run_speed * this.jx;
            this._parent.acceleration = this._parent.speed;
            this._parent.run_timer = run_duration * fps;
         }
         delete this._parent.body.landingPlayed;
         this.removeMovieClip();
      }
   }
}
function run_logic(trg)
{
   trg.run_timer += trg.speed != 0;
   if(trg.speed == 0)
   {
      trg.run_timer = 0;
   }
   switch(trg.auto_pilot != undefined)
   {
      case true:
         trg.run = trg.auto_pilot.run && trg.run_timer >= run_duration * fps;
         break;
      case false:
         trg.run = trg.run_timer >= run_duration * fps;
   }
   if(trg.run)
   {
      trg.max_speed = trg.data.run_speed;
      if(trg.from == "move")
      {
         trg.from = "run";
         trg.speed = trg.data.run_speed * (key_right - key_left) * 0.5;
      }
   }
   if(!trg.run)
   {
      trg.max_speed = trg.data.move_speed;
      if(trg.from == "run")
      {
         trg.from = "move";
         trg.speed = trg.data.move_speed * (key_right - key_left) * 0.5;
      }
   }
   trg.acceleration = trg.max_speed * 0.5;
}
function get_coords(trg)
{
   coord_x = all._x + trg.ix + characters._x;
   attack_coord_x = (trg.body._x + trg.body.attack._x) * (trg._xscale * 0.01);
   hit_coord_x = (trg.body._x + trg.body.hit._x) * (trg._xscale * 0.01);
   coord_y = all._y + trg.iy + characters._y;
   attack_coord_y = trg.body._y + trg.body.attack._y;
   hit_coord_y = trg.body._y + trg.body.hit._y;
   trg.coord.attack = {x:coord_x + attack_coord_x,y:coord_y + attack_coord_y};
   trg.coord.hit = {x:coord_x + hit_coord_x,y:coord_y + hit_coord_y};
}
function place_generic_hit(trg)
{
   switch(trg.enemy.animation)
   {
      case "punch":
         var strMcLickage = "punch" + random(1) + "_hit";
         break;
      case "kick":
      case "headbutt":
         var strMcLickage = "kick" + random(1) + "_hit";
         break;
      default:
         var strMcLickage = "kick" + random(1) + "_hit";
   }
   echo("strMcLickage = " + strMcLickage);
   generic_hit = effects.attachMovie(strMcLickage,"genric_hit",effects.getNextHighestDepth());
   generic_hit._x = trg._x;
   if(trg.enemy.coord.attack.y == undefined)
   {
      trg.enemy.coord.attack.y = trg._y - trg.height * 0.5;
   }
   else
   {
      generic_hit._y = trg.enemy.coord.attack.y;
   }
   generic_hit.onEnterFrame = projectile_hit_logic;
}
function make_move(trg, pot_move)
{
   if(trg.animation == "death")
   {
   }
   switch(trg.animation)
   {
      case "move":
      case "ready":
      case "run":
         trg.animation = pot_move;
         trg.old_animation = trg.animation;
         trg.gotoAndStop(trg.animation);
         if(pot_move == "jump")
         {
            check_jump(trg);
         }
         else
         {
            body_cycle(trg);
         }
         trg.speed = 0;
         trg.pot = 0;
         break;
      case "block":
         if(pot_move == "block")
         {
            trg.gotoAndStop(trg.animation);
            trg.body.gotoAndStop(6);
         }
      default:
         return;
   }
}
function check_animation(trg)
{
   switch(trg.animation)
   {
      case "move":
      case "ready":
      case "run":
         if(trg.speed == 0)
         {
            trg.animation = "ready";
         }
         if(trg.speed != 0)
         {
            trg.animation = trg.from;
         }
   }
   if(trg.animation != trg.old_animation)
   {
      trg.old_animation = trg.animation;
      trg.gotoAndStop(trg.animation);
   }
   scale_flip = trg.animation == "move" || trg.animation == "ready" || trg.animation == "block";
   if(scale_flip)
   {
      if(trg.ix < trg.enemy.ix)
      {
         trg._xscale = -100;
      }
      if(trg.ix > trg.enemy.ix)
      {
         trg._xscale = 100;
      }
   }
   force_scale = trg.animation == "run" || trg.animation == "jump";
   if(force_scale)
   {
      if(trg.speed < 0)
      {
         trg._xscale = 100;
      }
      if(trg.speed > 0)
      {
         trg._xscale = -100;
      }
   }
   if(trg.animation == "run" && !root[trg._name + "_move_sound"])
   {
      move_sound(trg._name,"start");
   }
   if(trg.animation != "run" && root[trg._name + "_move_sound"])
   {
      move_sound(trg._name,"stop");
   }
}
function setup_detection(trg, type, obj)
{
   detect = trg.createEmptyMovieClip("detect",1021);
   detect.resulting = obj.resulting;
   detect.type = type;
   detect.onEnterFrame = function()
   {
      this.attack_width = this._parent.body.attack._width;
      this.attack_height = this._parent.body.attack._height;
      this.attack_x = this._parent.coord.attack.x;
      this.attack_y = this._parent.coord.attack.y;
      this.enemy_width = this._parent.enemy.body.hit._width;
      this.enemy_height = this._parent.enemy.body.hit._height;
      this.enemy_x = this._parent.enemy.coord.hit.x;
      this.enemy_y = this._parent.enemy.coord.hit.y;
      this.hit_x = Math.abs(this.attack_x - this.enemy_x) - (this.attack_width + this.enemy_width) * 0.5;
      this.hit_y = Math.abs(this.attack_y - this.enemy_y) - (this.attack_height + this.enemy_height) * 0.5;
      this.hit = this.hit_x <= 0 && this.hit_y <= 0 && !isNaN(this.hit_x) && !isNaN(this.hit_y);
      switch(type)
      {
         case "basic":
            damage = this._parent.data.basic_damage;
            break;
         case "RVR":
            damage = this._parent.data.basic_damage;
            if(trg == you)
            {
               _nLastDemageCPU = checkTipeFunkey(_YOUcharacter);
            }
            if(trg == cpu)
            {
               _nLastDemageYOU = checkTipeFunkey(_CPUcharacter);
            }
            break;
         case "combo":
            damage = this._parent.data[this._parent.animation + "_damage"];
      }
      if(this.hit && this._parent.enemy.data.transform_state != "invincible")
      {
         if(this._parent.enemy.animation == "block")
         {
            damage = int(damage / 2);
            if(this._parent.character == "F00000112" && this._parent.animation == "ext_punch1")
            {
               damage = int(damage * 2);
               this._parent.enemy.bBlock = false;
            }
         }
         update_health(this._parent.enemy,damage,this._parent.enemy.animation != "block",this.resulting,true);
         if(this._parent.character == "F00000112" && this._parent.animation == "ext_punch")
         {
            _global.echo.trace("NOT DELETE");
         }
         else
         {
            this.removeMovieClip();
         }
         trace("");
      }
   };
}
function body_cycle(trg)
{
   trg.body.total = trg.body._totalframes;
   trg.body.onEnterFrame = function()
   {
      if(_sCheckTypeof == "all")
      {
         hold_moves("all");
      }
      if(this._parent.enemy.animation == "win" && this._parent.animation == "fall" && this._parent.animation == "invisible")
      {
         echo("FIX WIN");
         delete this.onEnterFrame;
      }
      if(this._parent.animation == "death")
      {
         delete this.onEnterFrame;
         return undefined;
      }
      if(this.total == this._currentframe)
      {
         delete this.onEnterFrame;
         this.stop();
         if(this._parent.data.transform_state == "waiting")
         {
            this._parent.animation = "ready";
            this._parent.gotoAndStop("ready");
            turn_back(this._parent);
         }
         if(this._parent.data.health > 0 && this._parent.animation != "win" && this._parent.enemy.animation != "win")
         {
            if(this._parent.finkeyType == "ted" && this._parent.animation == "ext_punch")
            {
               this._parent.x -= 578 * (this._parent._xscale / 100);
            }
            this._parent.animation = "ready";
            this._parent.detect.removeMovieClip();
            resetDemageCool();
         }
         if(clock.round_time <= 0)
         {
            this._parent.animation = "ready";
            this._parent.gotoAndStop("ready");
            echo("OUT OF TIME FIX");
         }
      }
   };
}
function end_game()
{
   if(game_mode == "tournament")
   {
      root.after_tournament();
   }
   else
   {
      root.after_arcade();
   }
}
function hit_back_setup(attacker, attacked, damage, pushed, resulting)
{
   if(attacker.character == "projectile")
   {
      if(isNaN(attacker.parent.coord.hit.x))
      {
         dir = (attacker.parent._x < attacked._x) - (attacker.parent._x > attacked._x);
      }
      else
      {
         dir = (attacker.parent.coord.hit.x < attacked.coord.hit.x) - (attacker.parent.coord.hit.x > attacked.coord.hit.x);
      }
   }
   if(attacker.character != "projectile")
   {
      if(isNaN(attacker.coord.hit.x))
      {
         dir = attacked._xscale * 0.01;
      }
      else
      {
         dir = (attacker.coord.hit.x < attacked.coord.hit.x) - (attacker.coord.hit.x > attacked.coord.hit.x);
      }
   }
   if(attacked.iy == ground)
   {
      attacked.jumper.removeMovieClip();
      attacked.jump_x = 0;
      if(attacked.data.health <= 0)
      {
         dist = hit_push * 2;
         hit_back(attacked,dir,attacker.data.basic_damage,dist,"calculate",attacker.auto_pilot != undefined);
         attacked.animation = "death";
         attacked.gotoAndStop("death");
         play_sound("fall",100,0);
         hold_moves("all");
      }
      if(attacked.data.health > 0 && pushed)
      {
         dist = hit_push;
         if(resulting[0] != "stuck")
         {
            hit_back(attacked,dir,attacker.data.basic_damage,dist,"release");
         }
         if(attacked.stuck)
         {
            effects.mcHoneyBorder.gotoAndPlay("release");
         }
         if(resulting[0] == "invisible")
         {
            jumper = attacked.createEmptyMovieClip("jumper",1050);
            jumper.jump_vel = 0;
            attacked.jump_x = 0;
            attacked.animation = "invisible";
            attacked.gotoAndStop("invisible");
            play_sound("fall",100,0);
            jumper.onEnterFrame = jump_hit_logic;
            hold_moves("invisible");
            attacker.body.bodyF.gotoAndStop(_YOUcharacter);
            if(attacker.character == _YOUcharacter)
            {
               attacker.body.bodyF.gotoAndStop(_CPUcharacter);
            }
            yesHitorNo();
         }
         else if(resulting[0] == "fall")
         {
            jumper = attacked.createEmptyMovieClip("jumper",1050);
            jumper.jump_vel = 0;
            attacked.jump_x = 0;
            attacked.animation = "fall";
            attacked.gotoAndStop("fall");
            play_sound("fall",100,0);
            jumper.onEnterFrame = jump_hit_logic;
         }
         else if(resulting[0] == "stuck")
         {
            hold_moves("stuck",attacked);
            if(attacked.finkeyType == "kane")
            {
               honeyBorder = effects.attachMovie("mcHoneyBorderKane","mcHoneyBorder",450);
            }
            else
            {
               honeyBorder = effects.attachMovie("mcHoneyBorder","mcHoneyBorder",450);
            }
            honeyBorder.parent = attacked;
            honeyBorder._x = attacked._x;
            honeyBorder._y = attacked._y;
            honeyBorder._xscale = attacked._xscale;
            attacked.animation = "ready";
            attacked.gotoAndStop("ready");
            attacked.body.gotoAndStop(1);
            honeyBorder.onEnterFrame = function()
            {
               if(this._currentframe == this._totalframes)
               {
                  this.parent.stuck = false;
                  this.parent.animation = "ready";
                  this.parent.gotoAndStop("ready");
                  this.parent.body.gotoAndPlay(2);
                  this.onEnterFrame = null;
                  this.removeMovieClip();
               }
            };
         }
         else
         {
            if(attacked.animation == "jump")
            {
               _global.echo("jump stuck fix",1);
               attacked.body.gotoAndStop(1);
            }
            attacked.animation = "hit";
            attacked.gotoAndStop("hit");
            attacked.body.rectPKick._visible = false;
            attacked.body.rectPPunch._visible = false;
            if(attacked.data.health > 0)
            {
               check_the_hit(attacked);
            }
         }
      }
   }
   else
   {
      if(attacked.data.health <= 0)
      {
         hold_moves("all");
      }
      else
      {
         hold_moves("fall");
      }
      attacked.jumper.jump_vel = 0;
      attacked.jump_x = 0;
      if(attacker == _level0.all.characters.F00000112.cpu && resulting[0] == "invisible" && attacked.data.health > 0)
      {
         attacked.animation = "invisible";
         attacked.gotoAndStop("invisible");
         attacker.body.bodyF.gotoAndStop(_YOUcharacter);
         yesHitorNo();
      }
      else
      {
         attacked.animation = "fall";
         attacked.gotoAndStop("fall");
         play_sound("fall",100,0);
      }
      attacked.jumper.onEnterFrame = jump_hit_logic;
   }
   body_cycle(attacked);
}
function jump_hit_logic()
{
   this._parent.y -= this.jump_vel;
   this.jump_vel -= gravity;
   this._parent.y = Math.min(this._parent.y,ground);
   this._parent.iy = int(this._parent.y);
   this._parent._y = this._parent.iy;
   this._parent.body.shadow._y = ground - this._parent.iy;
   if(this._parent.iy == ground)
   {
      make_smoke(this._parent,"land");
      this.jx = this._parent.jump_x;
      this._parent.jump_x = 0;
      this._parent.speed = 0;
      this._parent.acceleration = 0;
      this._parent.run_timer = 0;
      this._parent.old_frame = undefined;
      this.timer = 0;
      this.onEnterFrame = jump_fall_wait;
   }
}
function jump_fall_wait()
{
   this.new_frame = this._parent._currentframe;
   if(this.new_frame == this.old_frame)
   {
      this.timer++;
      if(this.timer >= 0.5 * fps)
      {
         this.effects = false;
         for(ce in effects)
         {
            if(effects[ce])
            {
               if(typeof myEffects[ce] == "movieclip")
               {
                  this.effects = true;
               }
            }
         }
         if(!this.effects)
         {
            after_jump_hit(this._parent);
            this.removeMovieClip();
         }
      }
   }
   this.old_frame = this.new_frame;
}
function after_jump_hit(trg)
{
   if(trg.data.health > 0)
   {
      trg.body.play();
      if(clock.round_time > 0)
      {
         continue_moves();
      }
   }
   if(trg.data.health <= 0)
   {
      pre_calculate_end(trg);
      hold_moves("all");
   }
}
function hold_moves(type_of, trg)
{
   _sCheckTypeof = type_of;
   if(type_of == "all")
   {
      cpu.pot = 0;
      cpu.auto_direction = 0;
      cpu.detect.removeMovieClip();
      delete cpu.auto_pilot.onEnterFrame;
      you.pot = 0;
      you.auto_direction = 0;
      you.detect.removeMovieClip();
      delete you.auto_pilot.onEnterFrame;
      stop_key_combo();
      if(nav.mcYourBar.mcBar.mcMeter._currentframe != nav.mcYourBar.mcBar.mcMeter._totalframes)
      {
         nav.mcYourBar.mcBar.mcMeter.stop();
      }
      if(nav.mcOppBar.mcBar.mcMeter._currentframe != nav.mcOppBar.mcBar.mcMeter._totalframes)
      {
         nav.mcOppBar.mcBar.mcMeter.stop();
      }
   }
   if(type_of == "fall" or type_of == "invisible")
   {
      cpu.pot = 0;
      cpu.auto_direction = 0;
      cpu.detect.removeMovieClip();
      delete cpu.auto_pilot.onEnterFrame;
      if(you.data.health == 0)
      {
         you.pot = 0;
         you.auto_direction = 0;
         you.detect.removeMovieClip();
         stop_key_combo();
      }
   }
   if(type_of == "stuck")
   {
      trg.stuck = true;
   }
}
function continue_moves()
{
   if(you.auto_pilot != undefined)
   {
      auto_start(you);
   }
   if(cpu.auto_pilot != undefined)
   {
      auto_start(cpu);
   }
   start_key_combo();
   if(nav.mcYourBar.mcBar.mcMeter._currentframe != nav.mcYourBar.mcBar.mcMeter._totalframes)
   {
      nav.mcYourBar.mcBar.mcMeter.play();
   }
   if(nav.mcOppBar.mcBar.mcMeter._currentframe != nav.mcOppBar.mcBar.mcMeter._totalframes)
   {
      nav.mcOppBar.mcBar.mcMeter.play();
   }
}
function pre_calculate_end(trg)
{
   switch(trg.enemy.data.transform_state)
   {
      case "waiting":
         set_interval("calculate_end",3,[trg]);
         break;
      case "transformed":
         turn_back(trg.enemy);
         set_interval("calculate_end",3,[trg]);
         break;
      case undefined:
         calculate_end(trg);
      default:
         return;
   }
}
function calculate_end(trg)
{
   stop_music("music_fight" + level_music);
   hold_clock = true;
   delete win_type;
   if(trg._name == "you")
   {
      fallen = you;
      standing = cpu;
      winner = "cpu";
   }
   else
   {
      fallen = cpu;
      standing = you;
      winner = "you";
   }
   standing.data.wins++;
   if(fallen.data.health == 0)
   {
      if(winner == "you")
      {
         show_message("ko");
      }
      else if(standing.data.wins < 2)
      {
         show_message("defeat1");
      }
   }
   if(standing.data.wins == 2)
   {
      win_animation(standing);
      win_type = "game";
   }
   if(standing.data.wins < 2)
   {
      set_interval("next_round",3,[trg]);
      win_type = "round";
   }
   if(round == 3 && win_type == undefined)
   {
      if(standing.data.wins > fallen.data.wins)
      {
         win_animation(standing);
      }
      if(standing.data.wins == fallen.data.wins)
      {
         if(standing.data.health * (health_bar_width / standing.data.health_max) > fallen.data.health * (health_bar_width / fallen.data.health_max))
         {
            win_animation(standing);
         }
         else
         {
            win_animation(fallen);
         }
      }
      win_type = "game";
   }
   end_of_round_stats();
}
function pre_out_of_time()
{
   show_message("out_of_time");
   hold_moves("all");
   if(you.data.health * (health_bar_width / you.data.health_max) > cpu.data.health * (health_bar_width / cpu.data.health_max))
   {
      trg = you;
   }
   else
   {
      trg = cpu;
   }
   switch(trg.data.transform_state)
   {
      case "waiting":
         set_interval("out_of_time",3);
         break;
      case "transformed":
         turn_back(trg);
         set_interval("out_of_time",3);
         break;
      case undefined:
         out_of_time();
      default:
         return;
   }
}
function out_of_time()
{
   stop_music("music_fight" + level_music);
   cpu.pot = 0;
   cpu.auto_direction = 0;
   cpu.detect.removeMovieClip();
   delete cpu.auto_pilot.onEnterFrame;
   you.pot = 0;
   you.auto_direction = 0;
   you.detect.removeMovieClip();
   delete you.auto_pilot.onEnterFrame;
   stop_key_combo();
   if(you.data.health * (health_bar_width / you.data.health_max) > cpu.data.health * (health_bar_width / cpu.data.health_max))
   {
      you.data.wins++;
      winner = "you";
   }
   else
   {
      cpu.data.wins++;
      winner = "cpu";
   }
   if(round == 3)
   {
      if(you.data.wins == cpu.data.wins)
      {
         if(you.data.health * (health_bar_width / you.data.health_max) > cpu.data.health * (health_bar_width / cpu.data.health_max))
         {
            winner = "you";
            win_animation(you);
         }
         else
         {
            winner = "cpu";
            win_animation(cpu);
         }
      }
      else if(you.data.wins > cpu.data.wins)
      {
         winner = "you";
         win_animation(you);
      }
      else
      {
         winner = "cpu";
         win_animation(cpu);
      }
   }
   if(you.data.wins == 2)
   {
      winner = "you";
      win_animation(you);
   }
   if(cpu.data.wins == 2)
   {
      winner = "cpu";
      win_animation(cpu);
   }
   if(round == 3 || you.data.wins == 2 || cpu.data.wins == 2)
   {
      win_type = "game";
   }
   else
   {
      win_type = "round";
      set_interval("next_round",2,[trg]);
   }
   end_of_round_stats();
}
function check_the_hit(trg)
{
   hit_frame = trg._currentframe;
   checker = trg.body.createEmptyMovieClip("checker",99);
   checker.timer = 0;
   checker.onEnterFrame = function()
   {
      this.timer++;
      if(this.timer > 12)
      {
         this._parent._parent.hit_back = 0;
         this._parent._parent.animation = "ready";
         this._parent._parent.gotoAndStop("ready");
         echo("HIT FIX");
      }
   };
}
function hit_back(trg, dir, dam, dist, after)
{
   hitter = trg.createEmptyMovieClip("hitter",1030);
   hitter.hit_back = dir * dist;
   trg.speed = hitter.hit_back;
   trg.acceleration = hitter.hit_back;
   hitter.after = after;
   setDirectionCharacter(dir);
   trg._xscale = 100 * dir;
   hitter.onEnterFrame = function()
   {
      this.hit_back *= 0.75;
      this._parent.hit_back = int(this.hit_back);
      this._parent.acceleration = this._parent.hit_back;
      this._parent.speed = this._parent.hit_back;
      if(Math.abs(this.hit_back) < 1)
      {
         this._parent.hit_back = 0;
         this._parent.acceleration = 0;
         this._parent.speed = 0;
         switch(this.after)
         {
            case "release":
               this._parent.body.gotoAndPlay("release");
               break;
            case "calculate":
               pre_calculate_end(this._parent);
         }
         this.removeMovieClip();
      }
   };
}
function win_animation(trg)
{
   check_fx_on();
   trg.jumper.removeMovieClip();
   trg.jump_x = 0;
   hold_moves("all");
   update_wins(trg,0);
   won = trg._name == "you";
   trg.animation = "win";
   trg.gotoAndStop("win");
   body_cycle(trg);
   if(cpu_god_start)
   {
      cpu_character = "god";
   }
   if(!won)
   {
      if(!cpu_god_start)
      {
      }
   }
   camera_target = trg;
   set_interval("win_animation_result",0.5,[trg,4]);
}
function win_animation_result(trg, delay)
{
   if(nav.onEnterFrame == null)
   {
      set_interval("make_trans",delay);
      delay += 0.5;
      if(cpu_character == "god" && winner == "you" && game_mode == "tournament")
      {
         set_interval("show_menu",delay,["win"]);
      }
      else if((cpu_character == "jesus" || cpu_character == "satan" && you_character == "jesus") && winner == "you" && game_mode == "tournament")
      {
         set_interval("show_menu",delay,["unlock"]);
      }
      else
      {
         set_interval("end_game",delay,[trg]);
      }
      set_interval("hide_nav_butts",delay);
   }
   else
   {
      set_interval("win_animation_result",0.5,[trg,0.1]);
   }
}
function hide_nav_butts()
{
   nav.mute_butt._visible = 0;
   nav.control_butt._visible = 0;
}
function nav_time_bonus()
{
   if(--bonus_timer < 0)
   {
      if(nav.clock.show_time > 0)
      {
         if(nav.clock.onEnterFrame)
         {
            nav.clock.onEnterFrame = null;
         }
         else
         {
            nav.clock.show_time -= 1;
            addScore(config.scores.time_multiplier);
            numbers_to_assets(2,"n",nav.clock.show_time,nav.clock,true);
            bonus_timer = 0;
         }
      }
      else
      {
         nav.onEnterFrame = nav_health_bonus;
      }
   }
}
function nav_health_bonus()
{
   if(--bonus_timer < 0)
   {
      if(you.data.health > 0)
      {
         you.data.health -= 1;
         addScore(config.scores.health_multiplier);
         update_health_bar(you);
         bonus_timer = 0;
      }
      else
      {
         nav.onEnterFrame = null;
         end_of_round_stats_result();
      }
   }
}
function end_of_round_stats()
{
   if(winner == "you")
   {
      play_sound(win_type + "_win",100,0);
      if(game_mode == "tournament")
      {
         if(win_type == "round")
         {
            bonus_timer = 85.8;
         }
         else
         {
            bonus_timer = 132;
         }
         nav.onEnterFrame = nav_time_bonus;
      }
   }
   else
   {
      play_sound(win_type + "_lose",100,0);
   }
   if(win_type == "round")
   {
      update_wins(you,0);
      update_wins(cpu,0);
   }
   if(nav.onEnterFrame == null)
   {
      end_of_round_stats_result();
   }
}
function end_of_round_stats_result()
{
   my_data.scores = getNavScore();
   if(win_type == "game" && winner == "you" && game_mode == "tournament")
   {
      saved_profile.data.scores = my_data.scores;
      echo("current score = " + saved_profile.data.scores);
   }
   if(win_type == "round")
   {
      you.data.health = you.data.health_max;
      cpu.data.health = cpu.data.health_max;
   }
}
function next_round(trg)
{
   if(nav.onEnterFrame == null)
   {
      make_trans();
      set_interval("set_pieces",0.5);
   }
   else
   {
      set_interval("next_round",0.5,[trg]);
   }
}
function set_pieces()
{
   update_health(you,0,false,false,false);
   update_health(cpu,0,false,false,false);
   nav.heart.gotoAndStop(1);
   if(you.data.transform_state != undefined)
   {
      you.gotoAndStop("ready");
      quick_turn_back(you);
   }
   if(you.enemy.data.transform_state != undefined)
   {
      cpu.gotoAndStop("ready");
      quick_turn_back(cpu);
   }
   for(a in pieces)
   {
      char = pieces[a];
      trg = root[char];
      set_character(char,trg);
      trg._x = back_middle + 100 * offset;
      trg.x = trg._x;
   }
   numbers_to_assets(2,"n",round_time,nav.clock,true);
   round++;
   round_info();
}
function update_health_bar(trg)
{
   health = trg.data.health;
   max = trg.data.health_max;
   my_health = int(health * (health_bar_width / max));
   my_centre = nav[trg._name + "_health"].centre;
   my_lower = nav[trg._name + "_health"].lower;
   my_upper = nav[trg._name + "_health"].upper;
   my_centre._x = my_lower._x;
   my_centre._width = my_health;
   my_upper._x = - (my_centre._x + my_centre._width);
   my_centre._visible = my_upper._visible = my_lower._visible = my_health > 0;
}
function update_health(trg, damage, pushed, resulting, generic_hit_effect)
{
   if(trg.data.health > 0 && trg.enemy.data.health > 0)
   {
      if(trg == cpu)
      {
         trg.data.health -= damage + damage * _nLastDemageCPU / 100;
      }
      else
      {
         trg.data.health -= damage + damage * _nLastDemageYOU / 100;
      }
      trg.data.health = Math.max(trg.data.health,0);
      update_health_bar(trg);
   }
   if(damage)
   {
      if(trg.enemy == you && damage >= you.data.basic_damage || !pushed && trg.enemy == you)
      {
         var score = config.scores.hit_score;
         if(!pushed)
         {
            score /= 2;
         }
         if(damage != you.data.basic_damage && damage != you.data.basic_damage / 2)
         {
            score = config.scores.special_score;
         }
         addScore(score);
      }
      hit_back_setup(trg.enemy,trg,damage,pushed,resulting);
   }
   if(trg.enemy.animation == "god_slap")
   {
      play_sound("god_slap",100,0);
   }
   else
   {
      var animation = trg.enemy.animation;
      if(animation.indexOf("RVR") >= 0)
      {
         var aAnimation = animation.split("RVR");
         animation = aAnimation[0];
      }
      if(pushed)
      {
         play_sound(animation + "_land",100,0);
      }
      if(!pushed)
      {
         play_sound(animation + "_block",100,0);
      }
   }
   if(generic_hit_effect)
   {
      place_generic_hit(trg);
   }
   trg.stop_fx();
   root["fx_" + trg.comboSoundId].stop();
   sounds["fx_" + trg.comboSoundId].removeMovieClip();
   _nLastDemageCPU = 0;
   _nLastDemageYOU = 0;
}
function update_wins(trg, amount)
{
   trg.data.wins += amount;
   nav[trg._name + "_wins"].gotoAndStop(trg.data.wins + 1);
}
function set_interval(func, duration, para)
{
   if(int_lev == undefined)
   {
      int_lev = 0;
   }
   int_lev++;
   int_trg = interval.createEmptyMovieClip("int" + int_lev,int_lev);
   int_trg.timer = 0;
   int_trg.func = func;
   int_trg.duration = duration;
   int_trg.para = para;
   int_trg.onEnterFrame = function()
   {
      if(this.timer == int(this.duration * fps))
      {
         root[this.func](this.para[0],this.para[1],this.para[2],this.para[3],this.para[4]);
         this.removeMovieClip();
      }
      this.timer++;
   };
}
function mark(trg)
{
   marker = effects.attachMovie("marker","marker",effects.getNextHighestDepth());
   marker.ny = trg.body._height;
   marker.trg = trg;
   marker.timer = 0;
   marker.speed = 0.2;
   marker.wave = 10;
   marker.onEnterFrame = function()
   {
      this._x = this.trg.ix;
      this.y = this.trg.iy - this.ny - 40;
      this.timer += this.speed;
      this.float = Math.sin(this.timer) * this.wave;
      this.iy = int(this.y + this.float);
      this._y = this.iy;
   };
}
function auto_start(trg)
{
   _global.echo("[auto_start]");
   trg.createEmptyMovieClip("auto_pilot",1040);
   trg.auto_pilot.decision_timer = 0;
   trg.auto_pilot.attack_timer = 0;
   trg.auto_pilot.onEnterFrame = auto_pilot;
}
function make_decision(trg)
{
   made_decision = false;
   if(!made_decision)
   {
      if((trg.ix - trg.limit_x * 2 <= back_min && trg._xscale == -100 || trg.ix + trg.limit_x >= back_max && trg._xscale == 100) && (Math.abs(trg.enemy.ix - trg.ix) < hit_zone * 2 && trg.decision) && trg.animation == "ready")
      {
         made_decision = true;
         jump_opponent(trg);
      }
   }
   if(!made_decision)
   {
      if(Math.abs(trg.enemy.ix - trg.ix) < hit_zone * 0.5)
      {
         made_decision = true;
         auto_play(trg,"defence");
      }
   }
   if(!made_decision)
   {
      trg.auto_direction = 0;
      trg.auto_pilot.last_type = trg.auto_pilot.type;
      rnd = int(Math.random() * 100) + 1;
      if(rnd <= trg.data.offence)
      {
         auto_play(trg,"offence");
      }
      else
      {
         rnd = int(Math.random() * 100) + 1;
         if(rnd <= 25 && trg.decision)
         {
            jump_opponent(trg);
         }
         else
         {
            auto_play(trg,"defence");
         }
      }
      if(trg.auto_pilot.last_type == trg.auto_pilot.type)
      {
         trg.auto_pilot.run = true;
      }
      else
      {
         trg.auto_pilot.run = false;
      }
      made_decision = true;
   }
}
function jump_opponent(trg)
{
   trace("jump_opponent = ");
   trg.auto_pilot.type = "jump_opponent";
   trg.auto_direction = 0;
   trg.jump_x = (trg.enemy.ix > trg.ix) - (trg.enemy.ix < trg.ix);
   basic_move("jump",trg);
}
function jump_kick(trg)
{
   if(trg.animation == "ready" || trg.animation == "move")
   {
      trg.auto_pilot.type = "jump_opponent";
      trg.auto_direction = 0;
      trg.acceleration = 0;
      trg.jump_x = (trg.enemy.ix > trg.ix) - (trg.enemy.ix < trg.ix);
      basic_move("jump",trg);
      trg.jumper.auto_kick = true;
   }
}
function auto_play(trg, type)
{
   switch(type)
   {
      case "offence":
         if(Math.abs(trg.enemy.ix - trg.ix) > hit_zone * 2)
         {
            trg.auto_pilot.type = "offence";
            trg.auto_direction = (trg.enemy.ix > trg.ix) - (trg.enemy.ix < trg.ix);
            if(!trg.auto_direction)
            {
               trg.auto_direction = 1 - 2 * int(Math.random() * 2);
            }
         }
         break;
      case "defence":
         if(Math.abs(trg.enemy.ix - trg.ix) < hit_zone * 2)
         {
            trg.auto_pilot.type = "defence";
            trg.auto_direction = (trg.enemy.ix < trg.ix) - (trg.enemy.ix > trg.ix);
            if(!trg.auto_direction)
            {
               trg.auto_direction = 1 - 2 * int(Math.random() * 2);
            }
         }
      default:
         return;
   }
}
function auto_pilot()
{
   hit_zone = hit_area[this._parent._parent._name];
   enemy_distance = Math.abs(this._parent.enemy.ix - this._parent.ix);
   if(this._parent.animation == "death")
   {
      return undefined;
   }
   if(this._parent.stuck)
   {
      return undefined;
   }
   this.decision_timer += this._parent.hit_back == 0;
   if(this.decision_timer % int(this._parent.data.decision_wait * fps) == 0)
   {
      if(Math.abs(this._parent.enemy.ix - this._parent.ix) >= hit_zone * 3 && this._parent.animation != "fall")
      {
         auto_play(this._parent,"offence");
      }
      else
      {
         make_decision(this._parent);
      }
   }
   if((int(this._parent.ix) == int(back_min + this._parent.limit_x) || int(this._parent.ix) == int(back_max - this._parent.limit_x)) && this.type == "defence")
   {
      this._parent.auto_direction = 0;
   }
   if(enemy_distance < hit_zone && this.type == "offence")
   {
      this._parent.auto_direction = 0;
   }
   if(this._parent.hit_back == 0)
   {
      this.attack_timer += 2;
      if(enemy_distance < hit_zone)
      {
         if(this._parent.enemy.animation == "punch" || this._parent.enemy.animation == "kick" || this._parent.enemy.animation == "headbutt")
         {
            rnd = int(Math.random() * 100) + 1;
            if(rnd <= this._parent.data.block_chance)
            {
               delete this.type;
               this._parent.auto_direction = 0;
               basic_move("block",this._parent);
               block_wait(this._parent);
            }
         }
         if(this.attack_timer >= this._parent.data.hit_wait * fps && this.type != "deffence")
         {
            this.attack_timer = 0;
            basic_move(attack_options[int(Math.random() * attack_options.length)],this._parent);
         }
      }
      if(enemy_distance >= hit_zone && enemy_distance < hit_zone * 5)
      {
         if(this.attack_timer >= this._parent.data.hit_wait * fps && this.type != "deffence")
         {
            this.attack_timer = 0;
            rnd = int(Math.random() * 100) + 1;
            if(rnd <= this._parent.data.combo_chance && _root.nav.mcOppBar.mcBar.mcMeter._currentframe == _root.nav.mcOppBar.mcBar.mcMeter._totalframes)
            {
               auto_combo(this._parent);
            }
            else
            {
               rnd = int(Math.random() * 100) + 1;
               if(rnd <= 25)
               {
                  jump_kick(this._parent);
               }
            }
         }
      }
   }
}
function counter_attack(trg)
{
   if(trg.animation == "death")
   {
      trace("if(trg.animation == \"death\")");
      return undefined;
   }
   if(trg.stuck)
   {
      return undefined;
   }
   rnd = int(Math.random() * 100) + 1;
   if(rnd <= trg.data.counter_chance && trg.animation != "jump")
   {
      counter = trg.body.createEmptyMovieClip("counter",1030);
      counter.onEnterFrame = function()
      {
         if(this._parent._currentframe == this._parent._totalframes)
         {
            counter_now(this._parent._parent);
            this.removeMovieClip();
         }
      };
   }
}
function counter_now(trg)
{
   trg.animation = attack_options[int(Math.random() * attack_options.length)];
   trg.old_animation = trg.animation;
   trg.gotoAndStop(trg.animation);
   trg.speed = 0;
   trg.pot = 0;
   body_cycle(trg);
   setup_detection(trg,"basic",true);
}
function block_wait(trg)
{
   blocker = trg.createEmptyMovieClip("blocker",1022);
   blocker.timer = 0;
   blocker.onEnterFrame = function()
   {
      this.timer++;
      if(this.timer >= int(block_duration * fps))
      {
         release_block(this._parent);
         this.removeMovieClip();
      }
   };
}
function auto_combo(trg)
{
   if(trg.enemy.data.health > 0 && trg.jumper == undefined && (trg.data.transform_state == undefined || trg.data.transform_state == "transformed"))
   {
      combo_options = key_combo[trg.character];
      old_combo = new_combo;
      new_combo = int(Math.random() * combo_options.length);
      while(old_combo == new_combo)
      {
         new_combo = int(Math.random() * combo_options.length);
      }
      trg.jumper.removeMovieClip();
      trg.jump_x = 0;
      trg.auto_direction = 0;
      if(trg.ix < trg.enemy.ix)
      {
         trg._xscale = -100;
      }
      if(trg.ix > trg.enemy.ix)
      {
         trg._xscale = 100;
      }
      combo_check(trg,combo_options[new_combo]);
   }
}
function cpu_logic()
{
   if(this.stuck)
   {
      return undefined;
   }
   if(this.animation != "jump")
   {
      run_logic(this);
   }
   this.decision = this.animation == "move" || this.animation == "run" || this.animation == "ready" || this.animation == "jump";
   this.potty = (this.auto_direction * !this.blocked * this.decision + this.jump_x * (this._y != ground)) * (this.hit_back == 0);
   this.potty = Math.min(Math.max(this.potty,-1),1);
   this.pot = this.max_speed * this.potty + this.hit_back;
   this.speed += this.acceleration * (this.pot > this.speed);
   this.speed -= this.acceleration * (this.pot < this.speed);
   this.x += this.speed;
   coordThis = this.x;
   this.x = Math.min(Math.max(this.x,back_min + this.limit_x),back_max - this.limit_x);
   this.ix = int(this.x);
   this._x = this.ix;
   stuck_fix(this);
   jumpStuck_fix(this);
   get_coords(this);
   check_animation(this);
}
function getCoord()
{
   return coordThis;
}
function initYouLogic()
{
   _bFlagKane = false;
   _bFlag = false;
   _bGoMove = false;
   _bHit = false;
}
function you_logic()
{
   if(this.stuck)
   {
      return undefined;
   }
   if(this.animation != "jump")
   {
      run_logic(this);
   }
   this.decision = this.animation == "move" || this.animation == "run" || this.animation == "ready" || this.animation == "jump";
   check_obstruct(this);
   this.key_right = key_right * (this.x < back_max - this.limit_x);
   this.key_left = key_left * (this.x > back_min + this.limit_x);
   this.potty = (this.key_right - this.key_left + this.auto_direction) * this.decision * (this.hit_back == 0);
   this.potty = Math.min(Math.max(this.potty,-1),1);
   this.pot = this.max_speed * this.potty + this.hit_back;
   this.speed += this.acceleration * (this.pot > this.speed);
   this.speed -= this.acceleration * (this.pot < this.speed);
   if(_bGoMove)
   {
      this.speed = -10 * _nDirection;
      if(this.x < 185 || this.x > 1615)
      {
         if(this.x > 185 && _nDirection == -1)
         {
            _bGoMove = false;
            this.speed = 0;
         }
         if(this.x < 1615 && _nDirection == 1)
         {
            _bGoMove = false;
            this.speed = 0;
         }
      }
      else
      {
         if(this.x > getCoord() - 400 && _nDirection == -1)
         {
            _bGoMove = false;
            this.speed = 0;
         }
         if(this.x < getCoord() + 400 && _nDirection == 1)
         {
            _bGoMove = false;
            this.speed = 0;
         }
      }
   }
   else
   {
      this.x = Math.min(Math.max(this.x,back_min + this.limit_x),back_max - this.limit_x);
   }
   if(_bFlag)
   {
      this.x = getCoord() + 500 * _nDirection;
      _bFlag = false;
      _bGoMove = true;
   }
   this.x += this.speed;
   if(_bFlagKane)
   {
      _nThisX = this.x;
      _bFlagKane = false;
   }
   this.ix = int(this.x);
   this._x = this.ix;
   stuck_fix(this);
   jumpStuck_fix(this);
   get_coords(this);
   check_animation(this);
}
function getNavScore()
{
   return nScore;
}
function setNavScore(score)
{
   if(score == undefined)
   {
      score = 0;
   }
   nScore = score;
   var field = nav.mScoreText;
   field.text = "" + nScore;
}
function addScore(score)
{
   setNavScore(getNavScore() + score);
}
function setFlagKane(n)
{
   _bFlagKane = n;
}
function setDirectionCharacter(n)
{
   _nDirection = n;
}
function endAnimation(trg)
{
   if(_bHit)
   {
      _bFlag = true;
   }
   _bHit = false;
   root["fx_" + trg.comboSoundId].stop();
   sounds["fx_" + trg.comboSoundId].removeMovieClip();
}
function yesHitorNo()
{
   _bHit = true;
}
function load_xml()
{
   total_levels = 0;
   xml_config = new XML("<Root_Element><general combo_duration=\'0.5\' run_duration=\'0.4\' gravity=\'3\' hit_push=\'20\' block_duration=\'0.15\' round_time=\'90\' rounds=\'3\' /><you><F00000102 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'20\' ext_punch_damage=\'12\' muddy_uppercut_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F00000106 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'20\' ext_punch_damage=\'12\' muddy_uppercut_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F0000010D basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'20\' ext_punch_damage=\'12\' muddy_uppercut_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F00000105 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'10\' s_start1_damage=\'20\' stampede_speed=\'12\' stampede_damage=\'10\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F0000010C basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'10\' s_start1_damage=\'20\' stampede_speed=\'12\' stampede_damage=\'10\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F00000110 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'10\' s_start1_damage=\'20\' stampede_speed=\'12\' stampede_damage=\'10\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F00000112 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'25\' ext_punch_damage=\'15\' frog_rain_damage=\'12\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><kaneR basic_damage=\'2\' ext_punch1_speed=\'20\' ext_punch1_damage=\'25\' ext_punch_damage=\'15\' frog_rain_damage=\'12\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><kaneVR basic_damage=\'2\' ext_punch1_speed=\'20\' ext_punch1_damage=\'25\' ext_punch_damage=\'15\' frog_rain_damage=\'12\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F00000104 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' ext_punch_speed=\'0.1\' ext_punch_distance=\'400\' ext_punch_damage=\'20\' immaculate_deception_damage=\'10\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F00000108 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' ext_punch_speed=\'0.1\' ext_punch_distance=\'400\' ext_punch_damage=\'20\' immaculate_deception_damage=\'10\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F0000010F basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' ext_punch_speed=\'0.1\' ext_punch_distance=\'400\' ext_punch_damage=\'20\' immaculate_deception_damage=\'10\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F00000113 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' headed_dog_damage=\'12\' ext_punch_damage=\'25\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><oniR basic_damage=\'2\' p_start1_speed=\'20\' p_start1_damage=\'12\' headed_dog_damage=\'12\' ext_punch_damage=\'25\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><oniVR basic_damage=\'2\' p_start1_speed=\'20\' p_start1_damage=\'12\' headed_dog_damage=\'12\' ext_punch_damage=\'25\' health=\'100\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' /><F00000103 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F00000107 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F0000010E basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F0000011A basic_damage=\'4\' p_start3_speed=\'20\' p_start3_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F0000011E basic_damage=\'4\' p_start3_speed=\'20\' p_start3_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F00000125 basic_damage=\'4\' p_start3_speed=\'20\' p_start3_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F00000119 basic_damage=\'4\' p_start2_speed=\'20\' p_start2_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F0000011D basic_damage=\'4\' p_start2_speed=\'20\' p_start2_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /><F00000124 basic_damage=\'4\' p_start2_speed=\'20\' p_start2_damage=\'10\' ext_punch_damage=\'20\' fish_loaves_damage=\'12\' health=\'100\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' /></you><cpu><arcade><F00000102 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'20\' ext_punch_damage=\'12\' muddy_uppercut_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000106 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'20\' ext_punch_damage=\'12\' muddy_uppercut_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000010D basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'20\' ext_punch_damage=\'12\' muddy_uppercut_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000105 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'10\' s_start1_damage=\'20\' stampede_speed=\'15\' stampede_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000010C basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'10\' s_start1_damage=\'20\' stampede_speed=\'15\' stampede_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000110 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'10\' s_start1_damage=\'20\' stampede_speed=\'15\' stampede_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000112 basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'25\' ext_punch_damage=\'15\' frog_rain_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><kaneR basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'25\' ext_punch_damage=\'15\' frog_rain_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><kaneVR basic_damage=\'4\' ext_punch1_speed=\'20\' ext_punch1_damage=\'25\' ext_punch_damage=\'15\' frog_rain_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000104 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' ext_punch_speed=\'0.1\' ext_punch_distance=\'400\' ext_punch_damage=\'8\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000108 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' ext_punch_speed=\'0.1\' ext_punch_distance=\'400\' ext_punch_damage=\'8\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000010F basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' ext_punch_speed=\'0.1\' ext_punch_distance=\'400\' ext_punch_damage=\'8\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000113 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' headed_dog_damage=\'10\' ext_punch_damage=\'25\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><oniR basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' headed_dog_damage=\'10\' ext_punch_damage=\'25\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><oniVR basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'12\' headed_dog_damage=\'10\' ext_punch_damage=\'25\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000103 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000107 basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000010E basic_damage=\'4\' p_start1_speed=\'20\' p_start1_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000011A basic_damage=\'4\' p_start3_speed=\'20\' p_start3_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000011E basic_damage=\'4\' p_start3_speed=\'20\' p_start3_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000125 basic_damage=\'4\' p_start3_speed=\'20\' p_start3_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000119 basic_damage=\'4\' p_start2_speed=\'20\' p_start2_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F0000011D basic_damage=\'4\' p_start2_speed=\'20\' p_start2_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000124 basic_damage=\'4\' p_start2_speed=\'20\' p_start2_damage=\'10\' ext_punch_damage=\'8\' fish_loaves_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><god basic_damage=\'4\' lightning_strike_damage=\'8\' god_slap_damage=\'12\' health=\'100\' decision_wait=\'0.4\' block_chance=\'40\' hit_wait=\'0.9\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /></arcade><tournament><F00000102 basic_damage=\'6\' apple_toss_speed=\'20\' apple_toss_damage=\'10\' snake_charmer_damage=\'10\' muddy_uppercut_damage=\'14\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'25\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'60\' counter_chance=\'100\' /><F00000106 basic_damage=\'6\' apple_toss_speed=\'20\' apple_toss_damage=\'10\' snake_charmer_damage=\'10\' muddy_uppercut_damage=\'14\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'25\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'60\' counter_chance=\'100\' /><F0000010D basic_damage=\'6\' apple_toss_speed=\'20\' apple_toss_damage=\'10\' snake_charmer_damage=\'10\' muddy_uppercut_damage=\'14\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'25\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'60\' counter_chance=\'100\' /><F00000105 basic_damage=\'7\' the_dove_speed=\'20\' the_dove_damage=\'11\' flash_flood_damage=\'11\' stampede_speed=\'18\' stampede_damage=\'15\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'30\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'70\' counter_chance=\'100\' /><F0000010C basic_damage=\'7\' the_dove_speed=\'20\' the_dove_damage=\'11\' flash_flood_damage=\'11\' stampede_speed=\'18\' stampede_damage=\'15\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'30\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'70\' counter_chance=\'100\' /><F00000110 basic_damage=\'7\' the_dove_speed=\'20\' the_dove_damage=\'11\' flash_flood_damage=\'11\' stampede_speed=\'18\' stampede_damage=\'15\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'30\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'70\' counter_chance=\'100\' /><F00000112 basic_damage=\'8\' stone_tablet_speed=\'20\' stone_tablet_damage=\'6\' burning_bush_damage=\'12\' frog_rain_damage=\'16\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'60\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><kaneR basic_damage=\'8\' stone_tablet_speed=\'20\' stone_tablet_damage=\'6\' burning_bush_damage=\'12\' frog_rain_damage=\'16\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'60\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><kaneVR basic_damage=\'8\' stone_tablet_speed=\'20\' stone_tablet_damage=\'6\' burning_bush_damage=\'12\' frog_rain_damage=\'16\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'60\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'80\' counter_chance=\'100\' /><F00000104 basic_damage=\'10\' halo_toss_speed=\'20\' halo_toss_damage=\'14\' baby_toss_speed=\'0.1\' baby_toss_distance=\'400\' baby_toss_damage=\'14\' immaculate_deception_damage=\'10\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'90\' counter_chance=\'100\' /><F00000108 basic_damage=\'10\' halo_toss_speed=\'20\' halo_toss_damage=\'14\' baby_toss_speed=\'0.1\' baby_toss_distance=\'400\' baby_toss_damage=\'14\' immaculate_deception_damage=\'10\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'90\' counter_chance=\'100\' /><F0000010F basic_damage=\'10\' halo_toss_speed=\'20\' halo_toss_damage=\'14\' baby_toss_speed=\'0.1\' baby_toss_distance=\'400\' baby_toss_damage=\'14\' immaculate_deception_damage=\'10\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'50\' move_speed=\'6\' run_speed=\'16\' jump_power=\'28\' offence=\'90\' counter_chance=\'100\' /><F00000113 basic_damage=\'12\' pitchfork_fireball_speed=\'20\' pitchfork_fireball_damage=\'15\' headed_dog_damage=\'18\' tail_whip_damage=\'15\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'60\' move_speed=\'7\' run_speed=\'17\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /><oniR basic_damage=\'12\' pitchfork_fireball_speed=\'20\' pitchfork_fireball_damage=\'15\' headed_dog_damage=\'18\' tail_whip_damage=\'15\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'60\' move_speed=\'7\' run_speed=\'17\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /><oniVR basic_damage=\'12\' pitchfork_fireball_speed=\'20\' pitchfork_fireball_damage=\'15\' headed_dog_damage=\'18\' tail_whip_damage=\'15\' health=\'100\' decision_wait=\'0.5\' block_chance=\'50\' hit_wait=\'1\' combo_chance=\'60\' move_speed=\'7\' run_speed=\'17\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /><F00000103 basic_damage=\'14\' thorn_toss_speed=\'20\' thorn_toss_damage=\'15\' cross_smash_damage=\'15\' fish_loaves_damage=\'20\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'70\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /><F00000107 basic_damage=\'14\' thorn_toss_speed=\'20\' thorn_toss_damage=\'15\' cross_smash_damage=\'15\' fish_loaves_damage=\'20\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'70\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /><F0000010E basic_damage=\'14\' thorn_toss_speed=\'20\' thorn_toss_damage=\'15\' cross_smash_damage=\'15\' fish_loaves_damage=\'20\' health=\'100\' decision_wait=\'0.5\' block_chance=\'60\' hit_wait=\'1\' combo_chance=\'70\' move_speed=\'8\' run_speed=\'18\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /><god basic_damage=\'15\' lightning_strike_damage=\'20\' god_slap_damage=\'20\' health=\'100\' decision_wait=\'0.1\' block_chance=\'70\' hit_wait=\'1\' combo_chance=\'100\' move_speed=\'9\' run_speed=\'19\' jump_power=\'28\' offence=\'100\' counter_chance=\'100\' /></tournament></cpu><scores hit_score=\'50\' special_score=\'80\' time_multiplier=\'100\' health_multiplier=\'100\' /></Root_Element>");
   xml_config.ignoreWhite = true;
   sort_xml_config();
}
function sort_xml_config()
{
   config = {};
   info = xml_config.childNodes[0];
   for(a in info.childNodes)
   {
      temp_section = info.childNodes[a];
      temp_section_name = temp_section.nodeName;
      config[temp_section_name] = {};
      for(b in temp_section.attributes)
      {
         temp_section_var_name = b;
         temp_section_var_value = array_string_or_number(temp_section.attributes[b]);
         config[temp_section_name][temp_section_var_name] = temp_section_var_value;
      }
      for(b in temp_section.childNodes)
      {
         temp_branch = temp_section.childNodes[b];
         branch_trg = config[temp_section_name][temp_branch.nodeName] = {};
         for(c in temp_branch.attributes)
         {
            branch_trg[c] = array_string_or_number(temp_branch.attributes[c]);
         }
         for(c in temp_branch.childNodes)
         {
            temp_branch_c = temp_branch.childNodes[c];
            branch_trg_c = branch_trg[temp_branch_c.nodeName] = {};
            for(d in temp_branch_c.attributes)
            {
               branch_trg_c[d] = array_string_or_number(temp_branch_c.attributes[d]);
            }
         }
      }
   }
   xml_loaded = true;
}
function array_string_or_number(value)
{
   value = value.split(",");
   if(value.length == 1)
   {
      value = value[0];
      if(!isNaN(value))
      {
         value = Number(value);
      }
   }
   else
   {
      for(a in value)
      {
         if(!isNaN(value[a]))
         {
            value[a] = Number(value[a]);
         }
      }
   }
   return value;
}
function endFight()
{
   _global.echo("getNavScore = " + getNavScore(),1);
   _global.echo("_thisRound = " + _thisRound);
   _global.echo("gameOver");
   _parent._parent.gameOver(getNavScore());
}
function setStartRound(_bF)
{
   _global.echo("[setStartRound]::_bF:" + _bF,1);
   _stopInfirstR = _bF;
}
function randomFunkey(t)
{
   switch(t)
   {
      case 0:
         setIDFunkey("00000102");
         break;
      case 1:
         setIDFunkey("00000103");
         break;
      case 2:
         setIDFunkey("00000104");
         break;
      case 3:
         setIDFunkey("00000105");
         break;
      case 4:
         setIDFunkey("00000106");
         break;
      case 5:
         setIDFunkey("00000107");
         break;
      case 6:
         setIDFunkey("00000108");
         break;
      case 7:
         setIDFunkey("0000010C");
         break;
      case 8:
         setIDFunkey("0000010D");
         break;
      case 9:
         setIDFunkey("0000010E");
         break;
      case 10:
         setIDFunkey("0000010F");
         break;
      case 11:
         setIDFunkey("00000110");
         break;
      case 12:
         setIDFunkey("00000112");
         break;
      case 13:
         setIDFunkey("00000113");
         break;
      case 14:
         setIDFunkey("0000011A");
         break;
      case 15:
         setIDFunkey("00000119");
         break;
      case 16:
         setIDFunkey("0000011E");
         break;
      case 17:
         setIDFunkey("0000011D");
         break;
      case 18:
         setIDFunkey("00000125");
         break;
      case 19:
         setIDFunkey("00000124");
      default:
         return;
   }
}
function checkTipeFunkey(k)
{
   switch(k)
   {
      case "F00000106":
         return 20;
      case "F00000107":
         return 20;
      case "F00000108":
         return 20;
      case "F0000010C":
         return 20;
      case "F0000010D":
         return 30;
      case "F0000010E":
         return 30;
      case "F0000010F":
         return 30;
      case "F00000110":
         return 30;
      case "F0000011E":
         return 30;
      case "F0000011D":
         return 30;
      case "F00000125":
         return 30;
      case "F00000124":
         return 30;
      default:
         return 0;
   }
}
function init()
{
   make_trans();
   arcade_screen();
   choosing = "cpu";
   choose_character("arcade","",_CPUcharacter);
   choosing == "you";
   choose_character("arcade","",_YOUcharacter);
   check_choosing();
   arcade_area();
   start_arcade();
   _parent._parent.gameStart(true);
}
function setIDFunkey(n)
{
   _idFunkey = "F" + n;
   checkFunkeyYOU();
}
function checkFunkeyYOU()
{
   var i = 0;
   while(i < checkFunkeyArray.length)
   {
      var j = 0;
      while(j < typeFunkey.length)
      {
         if(_idFunkey == checkFunkeyArray[i][typeFunkey[j]])
         {
            _YOUcharacter = checkFunkeyArray[i][typeFunkey[j]];
            _position = i - 1;
            checkFunkeyCPU();
            return undefined;
         }
         j++;
      }
      i++;
   }
}
function checkFunkeyCPU()
{
   var f = Math.ceil(Math.random() * (typeFunkey.length - 1));
   if(_thisRound == 0)
   {
      _CPUcharacter = checkFunkeyArray[_thisRound].normal;
   }
   else if(_thisRound + 1 == 7)
   {
      _CPUcharacter = checkFunkeyArray[_thisRound + 1].normal;
   }
   else
   {
      _CPUcharacter = checkFunkeyArray[_thisRound][typeFunkey[f]];
      if(_position + 1 <= _thisRound)
      {
         _CPUcharacter = checkFunkeyArray[_thisRound + 1][typeFunkey[f]];
      }
   }
}
function load_saved()
{
   saved_profile = SharedObject.getLocal("bible_fight","/");
   if(saved_profile.data.saved != true)
   {
      saved_profile.data.saved = true;
      saved_profile.data.tournament = {};
      saved_profile.data.scores = 0;
      saved_profile.data.god_ready = false;
      saved_profile.data.code = false;
      a = 0;
      while(a < character_order.length)
      {
         saved_profile.data.tournament[character_order[a]] = "locked";
         a++;
      }
      saved_profile.flush();
   }
   else
   {
      var num_locked = 0;
      a = 0;
      while(a < character_order.length)
      {
         if(saved_profile.data.tournament[character_order[a]] == "locked")
         {
            num_locked++;
         }
         a++;
      }
      if(num_locked == 1 || num_locked == 7)
      {
         a = 0;
         while(a < character_order.length)
         {
            saved_profile.data.tournament[character_order[a]] = "locked";
            a++;
         }
         saved_profile.data.scores = 0;
         saved_profile.data.last_character = undefined;
      }
   }
   my_data = {};
   my_data.saved = saved_profile.data.saved;
   my_data.tournament = {};
   my_data.scores = saved_profile.data.scores;
   my_data.god_ready = saved_profile.data.god_ready;
   my_data.code = saved_profile.data.code;
   my_data.last_character = saved_profile.data.last_character;
   a = 0;
   while(a < character_order.length)
   {
      my_data.tournament[character_order[a]] = saved_profile.data.tournament[character_order[a]];
      a++;
   }
}
function load_wait()
{
   all.onEnterFrame = function()
   {
      e_total = this.effects.getBytesTotal();
      e_loaded = this.effects.getBytesLoaded();
      s_total = root.sounds.getBytesTotal();
      s_loaded = root.sounds.getBytesLoaded();
      r_total = root.getBytesTotal();
      r_loaded = root.getBytesLoaded();
      split = Math.max((r_total > 0) + (e_total > 0) + (s_total > 0),1);
      split_total = 33.333333333333336 * split;
      loading = int((e_loaded + r_loaded + s_loaded) / (e_total + r_total + s_total) * split_total);
      loading_screen.loader.gotoAndStop(Math.max(loading,1));
      if(e_total == e_loaded && e_total && r_total == r_loaded && r_total && s_total == s_loaded && s_total && xml_loaded && my_data.saved)
      {
         to_title();
         delete this.onEnterFrame;
      }
   };
}
function make_trans()
{
}
function to_title()
{
   gotoAndStop(3);
   title_screen();
}
function show_menu(frm)
{
   menu = menus.attachMovie("menus","menu",1);
   menu.gotoAndStop(frm);
   on_menu = frm;
   if(frm == "intro_locked" || frm == "intro_unlocked" || frm == "intro_unlocking")
   {
      delete cpu_character;
      delete you_character;
   }
}
function title_screen()
{
   play_music("music_menu",100);
   show_menu("title");
}
function intro_screen(trans)
{
   play_music("music_menu",100);
   switch(trans)
   {
      case true:
         play_sound("mouse_click",100,0);
         make_trans();
         set_interval("intro_screen",0.5,[false]);
         break;
      case false:
         show_menu("intro_unlocked");
      default:
         return;
   }
}
function start_tournament()
{
   switch(!from_ladder)
   {
      case true:
         play_sound("mouse_click",100,0);
         make_trans();
         set_interval("sort_tournament_main",0.5);
         break;
      case false:
         make_trans();
         play_sound("mouse_click",100,0);
         set_interval("set_tournament_main",0.5,[true]);
      default:
         return;
   }
}
function tournament_screen(force)
{
   delete cpu_character;
   game_mode = "tournament";
   play_sound("mouse_click",100,0);
   make_trans();
   set_interval("show_menu",0.5,["tournament_select"]);
   set_interval("tournament_select_buttons",0.54,[force]);
}
function tournament_deselect(char)
{
   menu.big_butts[char].gotoAndStop(1);
   delete you_character;
   play_sound("mouse_deselect",100,0);
   menu.butts.gotoAndStop("no_select");
}
function tournament_select_buttons(force)
{
   if(you_character == undefined)
   {
      menu.butts.gotoAndStop("no_select");
   }
   for(a in menu.big_butts)
   {
      menu.big_butts[a].onPress = function()
      {
         if(this._currentframe == 3)
         {
            tournament_deselect(this._name);
         }
         else
         {
            choose_character("tournament","you",this._name);
         }
      };
      menu.big_butts[a].onRollOver = function()
      {
         if(this._currentframe != 3)
         {
            this.gotoAndStop("over");
         }
      };
      menu.big_butts[a].onRollOut = function()
      {
         if(this._currentframe != 3)
         {
            this.gotoAndStop("up");
         }
      };
      menu.big_butts[a].onDragOut = function()
      {
         if(this._currentframe != 3)
         {
            this.gotoAndStop("up");
         }
      };
   }
   if(force)
   {
      menu.big_butts[you_character].gotoAndStop("up");
      menu.big_butts[you_character].gotoAndStop("down");
      if(you_character != undefined)
      {
         menu.butts.gotoAndStop("ready");
      }
   }
}
function after_arcade()
{
   you.body._mcGlow._alpha = 0;
   cpu.body._mcGlow._alpha = 0;
   show_menu("intro_unlocked");
   play_music("music_menu",100);
   won = false;
   _thisRound++;
   if(_thisRound == 7 && winner == "you")
   {
      show_message("victory");
   }
   else if(_thisRound < 7 && winner == "you")
   {
      clear_game_board();
      checkFunkeyCPU();
      initYouLogic();
      init();
   }
   else
   {
      show_message("defeat");
      play_music("music_menu",100);
      won = false;
      stop_key_combo();
   }
}
function start_arcade()
{
   play_sound("mouse_fight",100,0);
   make_trans();
   set_interval("load_game",0.5,["arcade"]);
}
function arcade_area()
{
   play_sound("mouse_click",100,0);
   make_trans();
   set_interval("show_menu",0.5,["arcade_area"]);
   area = 0;
   char_back = character_order[area];
}
function change_back(dir)
{
   area += dir;
   char_back = character_order[area];
   make_trans();
   set_interval("to_background",0.5);
}
function to_background()
{
   menu.area.gotoAndStop(char_back);
   menu.area.righty.butt.gotoAndStop(1);
   menu.area.lefty.butt.gotoAndStop(1);
   menu.area.righty.gotoAndPlay(1);
   menu.area.lefty.gotoAndPlay(1);
}
function arcade_screen(force)
{
   game_mode = "arcade";
   play_sound("mouse_click",100,0);
   make_trans();
   if(my_data.code)
   {
      set_interval("show_menu",0.5,["arcade_select_unlocked"]);
   }
   else
   {
      set_interval("show_menu",0.5,["arcade_select_locked"]);
      wait_for_code();
   }
   set_interval("arcade_select_buttons",0.54,[force]);
   choosing = "you";
}
function arcade_deselect(char)
{
   if(char == you_character)
   {
      menu.big_butts[char].gotoAndStop(1);
      menu["you_" + char].gotoAndStop(1);
      delete you_character;
      choosing = "you";
   }
   if(char == cpu_character)
   {
      menu.big_butts[char].gotoAndStop(1);
      menu["cpu_" + char].gotoAndStop(1);
      delete cpu_character;
   }
   play_sound("mouse_deselect",100,0);
   check_choosing();
}
function check_choosing()
{
   old_state = flash_state;
   if(you_character == undefined && cpu_character == undefined)
   {
      flash_state = 1;
      choosing = "you";
      menu.butts.gotoAndStop("not_ready");
   }
   if(you_character != undefined && cpu_character != undefined)
   {
      flash_state = 2;
      menu.butts.gotoAndStop("ready");
      choosing = "end";
   }
   if(you_character == undefined && cpu_character != undefined)
   {
      flash_state = 3;
      choosing = "you";
      menu.butts.gotoAndStop("not_ready");
   }
   if(you_character != undefined && cpu_character == undefined)
   {
      flash_state = 4;
      choosing = "cpu";
      menu.butts.gotoAndStop("not_ready");
   }
   menu.info.gotoAndPlay("choose_" + choosing);
   if(flash_state != old_state)
   {
      menu.info.text_flash.gotoAndPlay(1);
   }
   if(you_character == undefined)
   {
      menu.butts.gotoAndStop("no_select");
   }
}
function arcade_select_buttons(force)
{
   for(a in menu.big_butts)
   {
      menu.big_butts[a].onPress = function()
      {
         if(this._currentframe == 3)
         {
            arcade_deselect(this._name);
         }
         else
         {
            choose_character("arcade","",this._name);
         }
      };
      menu.big_butts[a].onRollOver = function()
      {
         if(this._currentframe != 3)
         {
            this.gotoAndStop("over");
         }
      };
      menu.big_butts[a].onRollOut = function()
      {
         if(this._currentframe != 3)
         {
            this.gotoAndStop("up");
         }
      };
      menu.big_butts[a].onDragOut = function()
      {
         if(this._currentframe != 3)
         {
            this.gotoAndStop("up");
         }
      };
   }
   if(force)
   {
      if(cpu_character != undefined)
      {
         menu["cpu_" + cpu_character].gotoAndPlay(2);
         menu.big_butts[cpu_character].gotoAndStop("down");
         choosing = "you";
         menu.butts.gotoAndStop("not_ready");
      }
      if(you_character != undefined)
      {
         menu["you_" + you_character].gotoAndPlay(2);
         menu.big_butts[you_character].gotoAndStop("down");
         choosing = "cpu";
         menu.butts.gotoAndStop("not_ready");
      }
      if(cpu_character != undefined && you_character != undefined)
      {
         choosing = "end";
         menu.butts.gotoAndStop("ready");
      }
   }
   if(you_character == undefined)
   {
      menu.butts.gotoAndStop("no_select");
   }
}
function choose_character(game, control, char)
{
   switch(game)
   {
      case "tournament":
         menu.big_butts[you_character].gotoAndStop("up");
         root[control + "_character"] = char;
         menu.big_butts[char].gotoAndStop("down");
         play_sound("mouse_select",100,0);
         you_charcater = char;
         menu.butts.gotoAndStop("ready");
         break;
      case "arcade":
         if(choosing == "cpu" && char != you_character)
         {
            menu["cpu_" + char].gotoAndPlay(2);
            cpu_character = char;
            play_sound("mouse_select",100,0);
            menu.big_butts[char].gotoAndStop("down");
         }
         if(choosing == "you")
         {
            menu["you_" + char].gotoAndPlay(2);
            you_character = char;
            play_sound("mouse_select",100,0);
            menu.big_butts[char].gotoAndStop("down");
         }
         check_choosing();
      default:
         return;
   }
}
function show_controls(frm)
{
   play_sound("mouse_click",100,0);
   make_trans();
   set_interval("set_controls",0.5,[frm]);
}
function set_controls(frm)
{
   if(frm == "arcade")
   {
      show_menu("controls_arcade");
   }
   else
   {
      show_menu("controls");
   }
   menu.controls.gotoAndStop(you_character);
   switch(game_mode)
   {
      case "arcade":
         if(cpu_character == undefined || you_character == undefined)
         {
            menu.butts.gotoAndStop("not_ready");
         }
         else
         {
            menu.butts.gotoAndStop("ready");
         }
         break;
      case "tournament":
         if(you_character == undefined)
         {
            menu.butts.gotoAndStop("not_ready");
         }
         else if(cpu_character == undefined)
         {
            menu.butts.gotoAndStop("next");
         }
         else
         {
            menu.butts.gotoAndStop("ready");
         }
      default:
         return;
   }
}
function load_external()
{
   loadMovie(pathToSWF + "/effects.swf",effects);
   loadMovie(pathToSWF + "/sounds.swf",sounds);
}
function sort_tournament_main()
{
   clear_game_board();
   show_menu("tournament_main");
   menu.ladder.you.gotoAndStop(you_character);
   cpu_order = [];
   i_count = 0;
   active_show = false;
   mini_set = [];
   menu.ladder.movey.showy.gotoAndStop(you_character);
   skippy = false;
   real_state = you_character == my_data.last_character;
   a = 0;
   while(a < character_order.length)
   {
      if(character_order[a] != you_character)
      {
         if(my_data.tournament[character_order[a]] == "locked" || !real_state)
         {
            cpu_order.push(character_order[a]);
         }
         menu.ladder.mini["i" + (i_count + 1)].gotoAndStop(character_order[a]);
         if(my_data.tournament[character_order[a]] == "locked" || !real_state)
         {
            if(!active_show)
            {
               active_show = true;
               menu.ladder.mini["i" + (i_count + 1)].chip.gotoAndStop("active");
               mini_set.push([character_order[a],"active"]);
               if(won)
               {
                  menu.ladder.movey.gotoAndPlay("s" + i_count);
                  won = false;
               }
               else
               {
                  menu.ladder.movey.gotoAndStop("s" + i_count + "_end");
                  skippy = true;
               }
               end_place = i_count;
            }
            else
            {
               menu.ladder.mini["i" + (i_count + 1)].chip.gotoAndStop("locked");
               mini_set.push([character_order[a],"locked"]);
            }
         }
         if(real_state)
         {
            if(my_data.tournament[character_order[a]] == "unlocked")
            {
               menu.ladder.mini["i" + (i_count + 1)].chip.gotoAndStop("unlocked");
               mini_set.push([character_order[a],"unlocked"]);
            }
         }
         i_count++;
      }
      a++;
   }
   cpu_order.reverse();
   cpu_character = cpu_order[cpu_order.length - 1];
   if(cpu_character == "god")
   {
      menu.ladder.movey._visible = 0;
      menu.ladder.mini._visible = 0;
   }
   if(!end_place || skippy)
   {
      menu.ladder.timer = 0;
      menu.ladder.onEnterFrame = function()
      {
         this.timer++;
         if(this.timer == 1)
         {
            menu.ladder.you.gotoAndPlay(you_character);
            menu.ladder.cpu.gotoAndPlay(cpu_character);
            menu.ladder.play();
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      menu.ladder.timer = 0;
      menu.ladder.onEnterFrame = function()
      {
         this.timer++;
         if(this.timer == 20)
         {
            make_trans();
         }
         if(this.timer == 30)
         {
            menu.ladder.you.gotoAndPlay(you_character);
            menu.ladder.cpu.gotoAndPlay(cpu_character);
            menu.ladder.play();
            delete this.onEnterFrame;
         }
      };
   }
}
function start_tournament_game()
{
   if(my_data.last_character != you_character)
   {
      echo("ERASE");
      a = 0;
      while(a < character_order.length)
      {
         saved_profile.data.tournament[character_order[a]] = "locked";
         a++;
      }
      my_data.scores = saved_profile.data.scores = 0;
      saved_profile.flush();
      a = 0;
      while(a < character_order.length)
      {
         my_data.tournament[character_order[a]] = "locked";
         a++;
      }
   }
   saved_profile.data.last_character = you_character;
   saved_profile.flush();
   my_data.last_character = you_character;
   play_sound("mouse_click",100,0);
   make_trans();
   delete char_back;
   set_interval("load_game",0.5,["tournament"]);
   set_interval("play_sound",0.5,["mouse_fight",100,0]);
}
function set_tournament_main(load_game)
{
   show_menu("tournament_main");
   menu.ladder.gotoAndStop("end");
   menu.ladder.you.gotoAndStop(you_character + "_end");
   menu.ladder.cpu.gotoAndStop(cpu_character + "_end");
   if(cpu_character == "god")
   {
      menu.ladder.movey._visible = 0;
      menu.ladder.mini._visible = 0;
   }
   menu.ladder.movey.showy.gotoAndStop(you_character);
   a = 0;
   while(a < mini_set.length)
   {
      menu.ladder.mini["i" + (a + 1)].gotoAndStop(mini_set[a][0]);
      if(cpu_character != "god")
      {
         menu.ladder.mini["i" + (a + 1)].chip.gotoAndStop(mini_set[a][1]);
         if(mini_set[a][1] == "active")
         {
            menu.ladder.movey.gotoAndStop("s" + a + "_end");
         }
      }
      else
      {
         menu.ladder.mini["i" + (a + 1)].chip.gotoAndStop(1);
      }
      a++;
   }
   if(load_game)
   {
      menu.ladder.gotoAndStop("loading");
      delete char_back;
      set_interval("load_game",0.5,["tournament"]);
      set_interval("play_sound",0.5,["mouse_fight",100,0]);
   }
}
function load_game()
{
   if(game_mode == "arcade")
   {
      show_menu("loading_arcade");
      menu.you_image.gotoAndPlay(you_character);
      menu.cpu_image.gotoAndPlay(cpu_character);
      menu.cpu_image.gotoAndStop(menu.cpu_image._currentframe + 4);
      load_bar = menu.loading;
   }
   else
   {
      menu.ladder.gotoAndStop("loading");
      load_bar = menu.ladder.loading;
   }
   all.createEmptyMovieClip("back",10);
   load_order = [you_character,cpu_character];
   if(you_character == "god" || cpu_character == "god")
   {
      load_order = character_order;
   }
   cpu_god_start = cpu_character == "god";
   load_level_content();
   if(game_mode == "tournament")
   {
      level_music = end_place % 2 + 1;
   }
   else
   {
      old_level = level_music;
      while(old_level == level_music)
      {
         level_music = int(Math.random() * 2) + 1;
      }
   }
}
function load_level_content()
{
   char_num_load = 0;
   load_amount = load_order.length + 1;
   load_multi = 100 / load_amount;
   load_adj = 0;
   load_background();
}
function load_characters()
{
   if(characters[load_order[0]]._name == "F00000113" && characters[load_order[0]].getDepth() < characters[load_order[1]].getDepth())
   {
      characters[load_order[0]].swapDepths(characters[load_order[1]]);
   }
   if(characters[load_order[1]]._name == "F00000113" && characters[load_order[1]].getDepth() < characters[load_order[0]].getDepth())
   {
      characters[load_order[1]].swapDepths(characters[load_order[0]]);
   }
   if(char_num_load < load_order.length)
   {
      char_to_load = characters[load_order[char_num_load]];
      if(!char_to_load.getBytesTotal())
      {
         loadMovie(pathToSWF + "/" + load_order[char_num_load] + ".swf",characters[load_order[char_num_load]]);
         all.onEnterFrame = function()
         {
            c_total = char_to_load.getBytesTotal();
            c_loaded = char_to_load.getBytesLoaded();
            prog = load_multi / c_total * c_loaded;
            loading = int(prog + load_adj);
            if(c_total)
            {
               load_bar.gotoAndStop(loading);
            }
            if(c_total == c_loaded && c_total)
            {
               delete this.onEnterFrame;
               load_adj += load_multi;
               char_num_load++;
               load_characters();
            }
         };
      }
      else
      {
         load_adj += load_multi;
         load_bar.gotoAndStop(load_adj);
         char_num_load++;
         load_characters();
      }
   }
   else
   {
      set_interval("make_trans",1.5);
      set_interval("start_game",2);
      set_interval("stop_music",2,["music_menu"]);
   }
}
function load_background()
{
   if(char_back)
   {
      loadMovie(pathToSWF + "/backG.swf",all.back);
   }
   else
   {
      loadMovie(pathToSWF + "/backG.swf",all.back);
   }
   all.onEnterFrame = function()
   {
      c_total = all.back.getBytesTotal();
      c_loaded = all.back.getBytesLoaded();
      prog = load_multi / c_total * c_loaded;
      loading = int(prog) + load_adj;
      if(c_total)
      {
         load_bar.gotoAndStop(loading);
      }
      if(c_total == c_loaded && c_total)
      {
         delete this.onEnterFrame;
         load_adj += load_multi;
         load_characters();
      }
   };
}
function after_unlock()
{
   play_sound("mouse_click",100,0);
   clear_game_board();
   saved_profile.data.scores = my_data.scores;
   saved_profile.data.god_ready = true;
   saved_profile.data.tournament[cpu_character] = "unlocked";
   saved_profile.flush();
   my_data.god_ready = true;
   my_data.tournament[cpu_character] = "unlocked";
   cpu_character = "god";
   delete char_back;
   make_trans();
   level_music = 2;
   set_interval("set_tournament_main",0.5,[true]);
}
function after_win()
{
   clear_game_board();
   make_trans();
   set_interval("after_tournament",0.5);
}
function after_tournament()
{
   play_music("music_menu",100);
   sent_to = false;
   if(won)
   {
      saved_profile.data.tournament[cpu_character] = "unlocked";
      my_data.tournament[cpu_character] = "unlocked";
      if(cpu_character == "god" && winner == "you")
      {
         echo("SUBIMIT SCREEN (on win)");
         score_screen("win");
         sent_to = true;
      }
      saved_profile.flush();
   }
   if(!sent_to)
   {
      if(!won)
      {
         echo("SUBIMIT SCREEN (on lose)");
         score_screen("lose");
      }
      else
      {
         sort_tournament_main();
         sent_to = true;
      }
   }
   won = false;
}
function score_screen(win_state)
{
   win_state = win_state;
   show_menu("score");
}
function score_button(to_call)
{
   clear_game_board();
   make_trans();
   switch(to_call)
   {
      case "new game":
         echo("ERASE");
         a = 0;
         while(a < character_order.length)
         {
            saved_profile.data.tournament[character_order[a]] = "locked";
            a++;
         }
         saved_profile.data.scores = 0;
         saved_profile.flush();
         a = 0;
         while(a < character_order.length)
         {
            my_data.tournament[character_order[a]] = "locked";
            a++;
         }
         set_interval("show_menu",0.5,["intro_unlocked"]);
         break;
      case "continue":
         if(saved_profile.data.tournament.god == "unlocked")
         {
            echo("ERASE");
            a = 0;
            while(a < character_order.length)
            {
               saved_profile.data.tournament[character_order[a]] = "locked";
               a++;
            }
            saved_profile.flush();
            a = 0;
            while(a < character_order.length)
            {
               my_data.tournament[character_order[a]] = "locked";
               a++;
            }
            set_interval("show_menu",0.5,["intro_unlocked"]);
         }
         else
         {
            set_interval("sort_tournament_main",0.5);
         }
         sent_to = true;
      default:
         return;
   }
}
function start_game()
{
   round = 1;
   pro_lev = 0;
   menu.removeMovieClip();
   back = all.back.attachMovie("back","back",1);
   back_min = 0;
   back_max = int(back.back.masker._width);
   back_middle = int(back_max * 0.5);
   back._x = int(- back_max * 0.5 + stage_w * 0.5);
   characters._x = back._x;
   effects._x = back._x;
   combo_duration = int(config.general.combo_duration * fps);
   run_duration = config.general.run_duration;
   gravity = config.general.gravity;
   hit_push = config.general.hit_push;
   block_duration = config.general.block_duration;
   round_time = config.general.round_time;
   start_rounds = config.general.start_rounds;
   cpu = characters[cpu_character].attachMovie(cpu_character,"cpu",100);
   you = characters[you_character].attachMovie(you_character,"you",200);
   levels = {eve:1,god:7,jesus:6,satan:5,mary:4,moses:3,noah:2};
   for(l in character_order)
   {
   }
   if(characters[cpu_character].getDepth() > characters[you_character].getDepth())
   {
   }
   you.enemy = cpu;
   cpu.enemy = you;
   pieces = ["cpu","you"];
   for(a in pieces)
   {
      char = pieces[a];
      trg = root[char];
      trg.data = {};
      set_character(char,trg);
      if(char == "you")
      {
         for(b in config[char][root[char + "_character"]])
         {
            trg.data[b] = config[char][root[char + "_character"]][b];
         }
      }
      else
      {
         for(b in config[char][game_mode][root[char + "_character"]])
         {
            trg.data[b] = config[char][game_mode][root[char + "_character"]][b];
         }
      }
      trg.data.wins = 0;
      trg.data.health_max = trg.data.health;
      trg._x = back_middle + 100 * offset;
      trg.x = trg._x;
      delete trg.data.transform_state;
   }
   setup_nav();
   make_camera();
   auto_start(cpu);
   round_info();
}
function round_info()
{
   play_music("music_fight" + level_music,100);
   hold_moves("all");
   you.body._mcGlow._alpha = 0;
   cpu.body._mcGlow._alpha = 0;
   show_message("round" + round);
   set_interval("show_message",1.5,["fight"]);
   set_interval("start_round",3);
}
function show_message(ms)
{
   show_menu("messages");
   menu.messages.gotoAndPlay(ms);
   if(ms == "ko")
   {
      behind.attachMovie("ko","ko",100);
   }
}
function start_round()
{
   stampede_you = false;
   fish_loaves_you = false;
   headed_dog_you = false;
   stampede_cpu = false;
   fish_loaves_cpu = false;
   headed_dog_cpu = false;
   transform_cpu = false;
   start_clock();
   if(!_stopInfirstR)
   {
      continue_moves();
      hold_clock = false;
      menu.removeMovieClip();
   }
}
function set_character(char, trg)
{
   num = Number(a);
   offset = (num == 0) - (num != 0);
   opp = 1 * (num == 0);
   trg._xscale = 100 * offset;
   trg.speed = 0;
   trg.hit_back = 0;
   trg.auto_direction = 0;
   trg._y = ground;
   trg.y = trg._y;
   trg.iy = trg.y;
   trg.jump_vel = 0;
   trg.jump_x = 0;
   trg.character = root[char + "_character"];
   trg.finkeyType = !(root[char + "_character"] == "F00000102" || root[char + "_character"] == "F00000106" || root[char + "_character"] == "F0000010D") ? "" : "cinder";
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (!(root[char + "_character"] == "F00000103" || root[char + "_character"] == "F00000107" || root[char + "_character"] == "F0000010E") ? "" : "raj");
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (!(root[char + "_character"] == "F00000104" || root[char + "_character"] == "F00000108" || root[char + "_character"] == "F0000010F") ? "" : "yang");
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (!(root[char + "_character"] == "F00000105" || root[char + "_character"] == "F0000010C" || root[char + "_character"] == "F00000110") ? "" : "squatch");
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (!(root[char + "_character"] == "F0000011A" || root[char + "_character"] == "F0000011E" || root[char + "_character"] == "F00000125") ? "" : "ted");
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (!(root[char + "_character"] == "F00000119" || root[char + "_character"] == "F0000011D" || root[char + "_character"] == "F00000124") ? "" : "bee");
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (root[char + "_character"] != "F00000112" ? "" : "kane");
   trg.finkeyType = trg.finkeyType != "" ? trg.finkeyType : (root[char + "_character"] != "F00000113" ? "" : "oni");
   trg.from = "move";
   trg.run_timer = 0;
   trg.animation = "ready";
   trg.gotoAndStop("ready");
   trg.limit_x = int(trg._width * 0.5);
   trg.coord = {};
   trg.onEnterFrame = root[char + "_logic"];
   root[pieces[a]] = trg;
}
function fixLength(tf)
{
   var str = tf.text;
   var width = tf.textWidth;
   if(tf.textWidth + 10 > tf._width)
   {
      tf.text = ".";
      var dotWidth = tf.textWidth;
      tf.text = "";
      var i = 0;
      while(tf.textWidth + dotWidth * 3 < tf._width - dotWidth * 3)
      {
         i++;
         tf.text = str.substr(0,i);
      }
      tf.text = str.substr(0,i) + "...";
   }
}
function setup_nav()
{
   if(game_mode == "tournament")
   {
      attachMovie("nav_score","nav",1900);
   }
   else
   {
      attachMovie("nav","nav",1900);
   }
   nav.mcYourBar.mcBar.mcMeter.gotoAndStop(nav.mcYourBar.mcBar.mcMeter._totalframes);
   nav.mcOppBar.mcBar.mcMeter.gotoAndStop(nav.mcOppBar.mcBar.mcMeter._totalframes);
   nav.heart.gotoAndStop(1);
   nav.you_name.youN.text = _parent._parent.getUserName();
   fixLength(nav.you_name.youN);
   nav.cpu_name.gotoAndStop(cpu_character);
   echo("cpu_character = " + cpu_character);
   nav.you_head.gotoAndStop(you_character);
   nav.cpu_head.gotoAndStop(cpu_character);
   update_health(you,0,false);
   update_health(cpu,0,false);
   nav.you_wins.gotoAndStop(1);
   nav.cpu_wins.gotoAndStop(1);
   numbers_to_assets(2,"n",round_time,nav.clock,true);
   nav.mute_butt.gotoAndStop(sound_state);
   nav.mute_butt._visible = 1;
   nav.control_butt._visible = 1;
   nav.keyCombo.gotoAndStop("F" + _position);
   nav.stroke1.text = comboKeyArr[_position].stroke1;
   nav.stroke2.text = comboKeyArr[_position].stroke2;
   nav.controlsMenu._visible = false;
   nav.controlsMenu.gotoAndStop(you_character);
   if(game_mode == "arcade")
   {
      setNavScore(nScore);
   }
   else
   {
      if(you_character == my_data.last_character)
      {
         my_data.scores = saved_profile.data.scores;
      }
      else
      {
         my_data.scores = 0;
      }
      setNavScore(my_data.scores);
   }
}
function start_clock()
{
   clock = nav.clock;
   clock.round_time = round_time;
   delete clock.old_time;
   clock.onEnterFrame = clock_logic;
}
function clock_logic()
{
   this.round_time -= 1 / fps * !hold_clock;
   this.show_time = Math.ceil(this.round_time);
   if(this.show_time != this.old_time)
   {
      this.old_time = this.show_time;
      numbers_to_assets(2,"n",this.show_time,this,true);
      if(this.show_time <= 10 && this.show_time != 0 && this._parent.heart._currentframe == 1)
      {
         echo("heart beat");
         this._parent.heart.gotoAndPlay("loop");
      }
   }
   if(this.round_time < 0 && you.animation != "death" && cpu.animation != "death")
   {
      delete this.onEnterFrame;
      pre_out_of_time();
   }
   if(this.show_time == 0 && this._parent.heart._currentframe < 35)
   {
      this._parent.heart.gotoAndPlay("fade");
   }
}
function clear_game_board()
{
   back.removeMovieClip();
   for(a in characters)
   {
      for(ab in characters[a])
      {
         characters[a][ab].removeMovieClip();
      }
   }
   for(b in effects)
   {
      effects[b].removeMovieClip();
   }
   for(c in interval)
   {
      interval[c].removeMovieClip();
   }
}
function back_to_select()
{
   tournament_screen(true);
}
function back_from(fm)
{
   stop_key_combo();
   play_sound("mouse_click",100,0);
   make_trans();
   set_interval("show_menu",0.5,["intro_unlocked"]);
}
function from_controls()
{
   if(from_ladder)
   {
      from_ladder = false;
      play_sound("mouse_click",100,0);
      make_trans();
      set_interval("set_tournament_main",0.5);
   }
   else if(game_mode == "tournament")
   {
      tournament_screen(true);
   }
   else
   {
      arcade_screen(true);
   }
}
function from_credits()
{
   make_trans();
   if(game_mode == "tournament")
   {
      tournament_screen(true);
   }
   else
   {
      arcade_screen(true);
   }
}
function credit_screen()
{
   make_trans();
   back_to = on_menu;
   set_interval("show_menu",0.5,["credits"]);
}
function wait_for_code()
{
   key_press = false;
   unlock_code = "";
   key_count = 0;
   the_code = [74,69,72,79,86,65,72];
   key_listener = new Object();
   key_listener.onKeyDown = function()
   {
      if(!key_press && Key.getCode() != 20 && Key.getCode() != 16)
      {
         key_press = true;
         if(Key.getCode() != the_code[key_count])
         {
            key_count = -1;
         }
         key_count++;
         if(key_count == the_code.length)
         {
            saved_profile.data.code = true;
            my_data.code = true;
            play_sound("unlock",100,0);
            show_menu("arcade_select_unlocked");
            arcade_select_buttons(true);
            stop_key_combo();
         }
      }
   };
   key_listener.onKeyUp = function()
   {
      key_press = false;
   };
   Key.addListener(key_listener);
}
function get_contols(trg)
{
   trg.gotoAndStop(you_character);
}
_lockroot = true;
var echo;
echo = _global.echo;
var echo;
echo = _global.echo;
var global_sound = new Sound(this);
global_sound.setVolume(this._parent._parent.user_cls.getSoundFXVolume());
var echo;
echo = _global.echo;
key_combo = {};
key_combo.F00000105 = [{type:"ext_punch1",combo:["left","right","z"],my_class:"normal"},{type:"s_start1",combo:["right","left","right"],my_class:"static",resulting:["fall",2]}];
key_combo.F00000112 = [{type:"ext_punch1",combo:["right","down","z"],my_class:"normal",resulting:["invisible",2]},{type:"ext_punch",combo:["left","right","z"],my_class:"normal",resulting:["fall",2]}];
key_combo.F00000102 = [{type:"ext_punch1",combo:["down","right","z"],my_class:"normal",resulting:["fall",2]},{type:"ext_punch",combo:["left","left","right"],my_class:"normal"}];
key_combo.F00000103 = [{type:"p_start1",combo:["down","right","z"],my_class:"projectile"},{type:"ext_punch",combo:["down","left","right","z"],my_class:"normal",resulting:["fall",2]}];
key_combo.F00000104 = [{type:"p_start1",combo:["down","right","z"],my_class:"projectile"},{type:"ext_punch",combo:["down","down","up"],my_class:"normal",resulting:["fall",2]}];
key_combo.F00000113 = [{type:"p_start1",combo:["right","down","z"],my_class:"normal"},{type:"ext_punch",combo:["left","right","z"],my_class:"normal",resulting:["fall",2]}];
key_combo.god = [{type:"lightning_strike",combo:["down","down","back","forward","z"],my_class:"static",resulting:["fall","wait"]},{type:"god_slap",combo:["back","down","forward"],my_class:"normal",resulting:["fall",2]},{type:"eve",combo:["down","down","z","z"],my_class:"transform"},{type:"noah",combo:["down","down","z","x"],my_class:"transform"},{type:"moses",combo:["down","down","z","up"],my_class:"transform"},{type:"mary",combo:["down","down","z","down"],my_class:"transform"},{type:"satan",combo:["down","down","z","forward"],my_class:"transform"},{type:"jesus",combo:["down","down","z","back"],my_class:"transform"}];
key_combo.oniR = [{type:"p_start1",combo:["down","right","z"],my_class:"normal"},{type:"p_start1",combo:["down","left","x"],my_class:"normal"}];
key_combo.F00000106 = [{type:"ext_punch1",combo:["down","right","z"],my_class:"normal",resulting:["fall",2]},{type:"ext_punch",combo:["left","left","right"],my_class:"normal"},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F00000107 = [{type:"p_start1",combo:["down","right","z"],my_class:"projectile"},{type:"ext_punch",combo:["down","left","right","z"],my_class:"normal",resulting:["fall",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F00000108 = [{type:"p_start1",combo:["down","right","z"],my_class:"projectile"},{type:"ext_punch",combo:["down","down","up"],my_class:"normal",resulting:["fall",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F0000010C = [{type:"ext_punch1",combo:["left","right","z"],my_class:"normal"},{type:"s_start1",combo:["right","left","right"],my_class:"static",resulting:["fall",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.kaneR = [{type:"ext_punch1",combo:["right","down","z"],my_class:"normal",resulting:["invisible",2]},{type:"ext_punch",combo:["left","down","right","z"],my_class:"normal"}];
key_combo.F0000010D = [{type:"ext_punch1",combo:["down","right","z"],my_class:"normal",resulting:["fall",2]},{type:"ext_punch",combo:["left","left","right"],my_class:"normal"},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F0000010E = [{type:"p_start1",combo:["down","right","z"],my_class:"projectile"},{type:"ext_punch",combo:["down","left","right","z"],my_class:"normal",resulting:["fall",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F0000010F = [{type:"p_start1",combo:["down","right","z"],my_class:"projectile"},{type:"ext_punch",combo:["down","down","up"],my_class:"normal",resulting:["fall",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F00000110 = [{type:"ext_punch1",combo:["left","right","z"],my_class:"normal"},{type:"s_start1",combo:["right","left","right"],my_class:"static",resulting:["fall",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.kaneVR = [{type:"ext_punch1",combo:["right","down","z"],my_class:"normal",resulting:["invisible",2]},{type:"ext_punch",combo:["left","down","right","z"],my_class:"normal"}];
key_combo.oniVR = [{type:"p_start1",combo:["down","right","z"],my_class:"normal"},{type:"p_start1",combo:["down","left","x"],my_class:"normal"}];
key_combo.F0000011A = [{type:"ext_punch",combo:["right","right","right"],my_class:"normal"},{type:"p_start3",combo:["left","right","z"],my_class:"projectile",keep:true}];
key_combo.F0000011E = [{type:"ext_punch",combo:["right","right","right"],my_class:"normal"},{type:"p_start3",combo:["left","right","z"],my_class:"projectile",keep:true},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F00000125 = [{type:"ext_punch",combo:["right","right","right"],my_class:"normal"},{type:"p_start3",combo:["left","right","z"],my_class:"projectile",keep:true},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F00000119 = [{type:"ext_punch",combo:["down","down","down","z"],my_class:"normal"},{type:"p_start2",combo:["left","down","right"],my_class:"projectile",honey:true,resulting:["stuck",2]}];
key_combo.F0000011D = [{type:"ext_punch",combo:["down","down","down","z"],my_class:"normal"},{type:"p_start2",combo:["left","down","right"],my_class:"projectile",honey:true,resulting:["stuck",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
key_combo.F00000124 = [{type:"ext_punch",combo:["down","down","down","z"],my_class:"normal"},{type:"p_start2",combo:["left","down","right"],my_class:"projectile",honey:true,resulting:["stuck",2]},{type:"headbuttRVR",combo:["space","c"],my_class:"damageC"},{type:"kickRVR",combo:["space","x"],my_class:"damageC"},{type:"punchRVR",combo:["space","z"],my_class:"damageC"}];
var _person;
var _state;
var echo;
echo = _global.echo;
var echo;
echo = _global.echo;
var echo;
echo = _global.echo;
var _sCheckTypeof = "";
var _nLastDemageYOU = 0;
var _nLastDemageCPU = 0;
var echo;
echo = _global.echo;
play_options = ["defence","offence"];
attack_options = ["kick","punch","headbutt"];
hit_area = {F00000103:100,F00000113:100,F00000102:100,F00000104:100,F00000112:120,F00000105:100,oniR:100,F00000106:100,F00000107:100,F00000108:100,F0000010C:100,F0000010D:100,F0000010E:100,F0000010F:100,F00000110:100,kaneR:100,kaneVR:100,oniVR:100,F0000011A:100,F00000119:100,F0000011E:100,F0000011D:100,F00000125:100,F00000124:100};
var echo;
echo = _global.echo;
var coordThis;
var echo;
echo = _global.echo;
var _bFlagKane = false;
var _bFlag = false;
var _bGoMove = false;
var _bHit = false;
var _nDirection;
var _nThisX;
var echo;
echo = _global.echo;
var pathToSWF = "games/fight";
var nScore = 0;
_global.root = this;
_focusrect = false;
stop();
var echo;
echo = _global.echo;
character_order = ["F00000113","F00000102","F00000106","F0000010D","F00000103","F00000107","F0000010E","F00000104","F00000108","F0000010F","F00000105","F0000010C","F00000110","F00000119","F0000011D","F00000124","F0000011A","F0000011E","F00000125","F00000112"];
checkFunkeyArray = [{normal:"F00000113",rare:"oniR",very_rare:"oniVR"},{normal:"F00000102",rare:"F00000106",very_rare:"F0000010D"},{normal:"F00000103",rare:"F00000107",very_rare:"F0000010E"},{normal:"F00000104",rare:"F00000108",very_rare:"F0000010F"},{normal:"F00000105",rare:"F0000010C",very_rare:"F00000110"},{normal:"F00000119",rare:"F0000011D",very_rare:"F00000124"},{normal:"F0000011A",rare:"F0000011E",very_rare:"F00000125"},{normal:"F00000112",rare:"kaneR",very_rare:"kaneVR"}];
typeFunkey = ["normal","rare","very_rare"];
comboKeyArr = [{stroke1:"MUI CALIENTE",stroke2:"VICIOUS BREATH"},{stroke1:"kitty\'s got claws",stroke2:"HAIRBALL"},{stroke1:"DUALITY",stroke2:"STARS"},{stroke1:"BIG FOOT",stroke2:"DELICIOUS BASS"},{stroke1:"HIVE BOMBER",stroke2:"STICKY SITUATION"},{stroke1:"BUTTON BOOMERANG",stroke2:"NEEDLEWORK"}];
createEmptyMovieClip("all",1000);
createEmptyMovieClip("fade",1001);
createEmptyMovieClip("menus",2000);
createEmptyMovieClip("transition",2100);
createEmptyMovieClip("interval",3000);
createEmptyMovieClip("sounds",4000);
characters = all.createEmptyMovieClip("characters",100);
behind = all.createEmptyMovieClip("behind",20);
for(a in character_order)
{
   characters.createEmptyMovieClip(character_order[a],Number(a) + 1);
   if(character_order[a] == "F00000113")
   {
      trace("!!!!!!!!");
      characters[character_order[a]].swapDepths(20);
   }
}
effects = all.createEmptyMovieClip("effects",200);
stage_w = 800;
stage_h = 600;
ground = 430;
health_bar_width = 230;
fps = 30;
sound_state = "off";
var _CPUcharacter;
var _YOUcharacter;
var _idFunkey = "";
var _position;
var _positionCPU;
var _thisRound = 0;
var _trgYOU;
var _trgCPU;
var _stopInfirstR = false;
var _bCheckBlock = false;
setIDFunkey(_parent._parent.getUserAvatar().id);
init();
load_saved();
load_external();
load_xml();
load_wait();
