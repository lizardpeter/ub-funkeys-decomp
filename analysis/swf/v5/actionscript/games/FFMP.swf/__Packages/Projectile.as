class Projectile
{
   var _bHoney;
   var _bKeep;
   var m_action_id;
   var m_active;
   var m_animation_delay;
   var m_category_id;
   var m_critical_distance;
   var m_do_prediction;
   var m_do_static_hit;
   var m_future_hit;
   var m_future_hit_turns;
   var m_id;
   var m_index;
   var m_init_time;
   var m_jump_data;
   var m_moving;
   var m_owner;
   var m_phys_data;
   var m_source;
   var m_speed;
   var m_target;
   var m_target_data;
   var m_wait_for_moving;
   var m_wait_time;
   var m_x;
   var m_y;
   var m_pending = false;
   var m_def_char_height = 100;
   var m_std_speed = 20;
   var m_dir = 1;
   var m_time_count = 0;
   var _nDistanceForProjX = 30;
   var _nDistanceForProjY = 25;
   function Projectile(owner, source, target, index)
   {
      this.m_owner = owner;
      this.m_source = source;
      this.m_target = target;
      this.m_index = index;
      this.m_active = false;
      this.m_moving = false;
      this.m_pending = false;
      this.m_x = source.X;
      this.m_y = source.Y + this.m_def_char_height / 2;
   }
   function get IsActive()
   {
      return this.m_active;
   }
   function get ActionID()
   {
      return this.m_action_id;
   }
   function Initialize(id, proj_phys_data, do_prediction, category_id, action_id, second_proj, bKeep, bHoney)
   {
      _global.echo("Projectile::Initialize : called id " + id + " bKeep:" + bKeep + " bHoney:" + bHoney);
      this.m_id = id;
      this.m_phys_data = proj_phys_data;
      this.m_do_prediction = do_prediction;
      this.m_category_id = category_id;
      this.m_action_id = action_id;
      this._bKeep = bKeep;
      this._bHoney = bHoney;
      this.m_active = true;
      this.m_moving = false;
      this.m_target_data = this.m_target.PhysicConstants;
      this.m_jump_data = _global.JP_DATA[this.m_target.CharacterCode];
      this._nDistanceForProjX = 30;
      this._nDistanceForProjY = 25;
      this.m_animation_delay = this.m_phys_data.delay;
      if(second_proj == 1)
      {
         this.m_animation_delay = 57;
         this._nDistanceForProjY = 0;
      }
      if(second_proj == 2)
      {
         this.m_animation_delay += 2;
         this._nDistanceForProjY = 25;
      }
      if(second_proj == 3)
      {
         this.m_animation_delay += 20;
         this._nDistanceForProjX += 100;
         this._nDistanceForProjY = 25;
      }
      if(do_prediction)
      {
         this.m_pending = false;
         this.m_owner.OnProjInitialize(this.m_source.MyIndex,this.m_index,this.m_category_id,this.m_action_id,this._bKeep,this._bHoney);
      }
      else
      {
         this.m_pending = true;
         this.m_init_time = getTimer();
         this.m_wait_time = _global.GW_PROJ_DEFER_TIME;
      }
      this.m_critical_distance = 0;
      this.m_x = this.m_source.X;
      this.m_y = this.m_source.Y;
      this.m_wait_for_moving = 0;
   }
   function StartMoving(dir)
   {
      _global.echo("Projectile::StartMoving : called " + this.m_phys_data);
      this.m_dir = dir;
      this.m_speed = this.m_std_speed * (- this.m_dir) * (0.8 + 0.4 * Number(this.m_do_prediction)) * _global.GV_FPS_MODIFIER;
      if(this.m_category_id == _global.CCI_STATIC)
      {
         this.m_y = _global.GW_GROUND_LEVEL;
         this.m_x = this.m_target.X;
         this.m_do_static_hit = true;
      }
      else
      {
         this.m_moving = true;
         if(this.m_category_id == _global.CCI_PROJECTILE && this.m_action_id == 2)
         {
            this.m_x = this.m_dir * this.m_phys_data.x + this.m_source.X;
            this.m_y = _global.GW_GROUND_LEVEL - 167;
         }
         else
         {
            this.m_x = this.m_dir * this.m_phys_data.x + this.m_source.X;
            this.m_y = this.m_phys_data.y + this.m_source.Y;
         }
      }
      trace("-------> = " + this.m_source.FacialDirection);
      this.m_owner.OnProjPositionChange(this.m_source.MyIndex,this.m_index,this.m_x - this._nDistanceForProjX * this.m_source.FacialDirection,this.m_y + this._nDistanceForProjY);
      var _loc3_;
      if(this.m_category_id == _global.CCI_PROJECTILE && this.m_do_prediction)
      {
         _loc3_ = this.CalcCriticalTime();
         this.m_critical_distance = Math.abs(this.m_speed) * _loc3_ + this.m_phys_data.width / 2;
      }
   }
   function changeDirection()
   {
      _global.echo("[changeDirection]::m_speed:" + this.m_speed);
      this.m_speed *= -1;
      _global.echo("m_speed:" + this.m_speed);
   }
   function UpdatePosition()
   {
      if(!this.m_active)
      {
         return undefined;
      }
      if(this.m_pending)
      {
         if(getTimer() - this.m_init_time > this.m_wait_time)
         {
            this.m_pending = false;
            this.m_owner.OnProjInitialize(this.m_source.MyIndex,this.m_index,this.m_category_id,this.m_action_id,this._bKeep,this._bHoney);
         }
      }
      else if(this.m_category_id == _global.CCI_STATIC)
      {
         this.m_owner.ProcessStatic(this.m_source.MyIndex,this.m_index,this);
         this.m_wait_for_moving = this.m_wait_for_moving + 1;
         if(this.m_wait_for_moving == this.m_animation_delay)
         {
         }
      }
      else if(!this.m_moving)
      {
         this.m_wait_for_moving = this.m_wait_for_moving + 1;
         if(this.m_wait_for_moving == this.m_animation_delay)
         {
         }
      }
      if(!this.m_moving)
      {
         return undefined;
      }
      this.m_x += this.m_speed;
      this.m_owner.OnProjPositionChange(this.m_source.MyIndex,this.m_index,this.m_x - this._nDistanceForProjX * this.m_source.FacialDirection,this.m_y + this._nDistanceForProjY);
      if(this.m_do_prediction)
      {
         if(this.m_x < this.m_target.X + this.m_critical_distance && this.m_dir == 1 || this.m_x > this.m_target.X - this.m_critical_distance && this.m_dir == -1)
         {
            if(this.m_target.State != _global.CS_JUMP)
            {
               this.m_future_hit = true;
               this.m_future_hit_turns = Math.ceil((this.m_critical_distance - this.m_phys_data.width / 2) / Math.abs(this.m_speed - this.m_target.CurrentSpeed));
            }
            else
            {
               this.m_future_hit_turns = this.MakePrediction();
               if(this.m_future_hit_turns >= 0)
               {
                  this.m_future_hit = true;
               }
               else
               {
                  this.m_future_hit = false;
               }
            }
            if(this.m_future_hit)
            {
               this.m_owner.OnProjPrediction(this.m_id);
            }
            else
            {
               this.m_owner.OnProjMiss(this.m_source.MyIndex,this.m_index);
            }
            this.m_do_prediction = false;
         }
      }
      if(this.m_future_hit)
      {
         this.m_future_hit_turns = this.m_future_hit_turns - 1;
         if(this.m_future_hit_turns <= 0)
         {
            this.m_owner.OnProjHit(this.m_source.MyIndex,this.m_index,this.m_action_id);
            this.m_future_hit = false;
         }
      }
      if(this.m_category_id == _global.CCI_PROJECTILE && (this.m_x < _global.GW_LEFT_BOUNDARY - 200 - this.m_phys_data.width && this.m_dir == 1 || this.m_x > _global.GW_RIGHT_BOUNDARY + 200 + this.m_phys_data.width && this.m_dir == -1))
      {
         _global.echo("play ted and remove proj if #1 m_source:" + this.m_source,1);
         this.m_owner.playTed(this.m_source.MyIndex,true);
         this.Deactivate();
      }
      if(this.m_x - this._nDistanceForProjX * this.m_source.FacialDirection < this.m_source.X && this.m_source.FacialDirection == -1)
      {
         _global.echo("play ted and remove proj if #2 m_source:" + this.m_source,1);
         this.m_owner.playTed(this.m_source.MyIndex,false);
         this.Deactivate();
      }
      if(this.m_x - this._nDistanceForProjX * this.m_source.FacialDirection > this.m_source.X && this.m_source.FacialDirection == 1)
      {
         _global.echo("play ted and remove proj if #3 m_source:" + this.m_source,1);
         this.m_owner.playTed(this.m_source.MyIndex,false);
         this.Deactivate();
      }
   }
   function IsHitableProjectile(id)
   {
      _global.echo("[IsHitableProjectile] if #1:" + (this.m_x < this.m_target.X && this.m_dir == 1 && this.m_source.FacialDirection == 1) + " if #2:" + (this.m_x > this.m_target.X && this.m_dir == -1 && this.m_source.FacialDirection == -1) + " _bKeep:" + this._bKeep,1);
      if(this.m_x < this.m_target.X && this.m_dir == 1 && this.m_source.FacialDirection == 1 || this.m_x > this.m_target.X && this.m_dir == -1 && this.m_source.FacialDirection == -1 || this._bKeep)
      {
         return true;
      }
      return false;
   }
   function Deactivate()
   {
      _global.echo("projTile [Deactivate]");
      this.m_active = false;
      this.m_moving = false;
      this.m_pending = false;
      this.m_future_hit = false;
      this.m_do_prediction = false;
      this.m_do_static_hit = false;
      this.m_owner.OnProjDestroy(this.m_source.MyIndex,this.m_index);
   }
   function GetId()
   {
      return this.m_id;
   }
   function get IsPending()
   {
      return this.m_pending;
   }
   function CalcCriticalTime()
   {
      var _loc7_ = this.m_def_char_height / 2 + this.m_phys_data.height / 2;
      var _loc3_ = 0;
      var _loc5_ = 0;
      var _loc4_ = this.m_target_data.jump_velocity;
      var _loc6_ = this.m_target_data.gravity;
      _loc3_ = 0;
      while(_loc3_ < 200 && _loc4_ > 0)
      {
         _loc5_ += _loc4_ * _global.GV_FPS_MODIFIER;
         _loc4_ -= _loc6_ * _global.GV_FPS_MODIFIER;
         if(_loc5_ >= _loc7_)
         {
            break;
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ += 3;
      return _loc3_;
   }
   function MakePrediction()
   {
      var _loc6_ = 0;
      var _loc11_ = false;
      var _loc9_ = this.m_target.Y;
      var _loc3_ = this.m_target.JumpSpeed;
      var _loc12_ = this.m_target_data.gravity;
      var _loc10_ = this.m_x;
      var _loc13_ = this.m_y;
      var _loc8_ = this.m_target.X + this.m_jump_data.x * this.m_target.FacialVector;
      var _loc7_ = this.m_target.Y + this.m_jump_data.y;
      var _loc14_ = this.m_target.CurrentSpeed;
      var _loc5_;
      var _loc4_;
      while(_loc6_ < 40)
      {
         if(_loc9_ < _global.GW_GROUND_LEVEL)
         {
            _loc9_ -= _loc3_ * _global.GV_FPS_MODIFIER;
            _loc3_ -= _loc12_ * _global.GV_FPS_MODIFIER;
            _loc7_ -= _loc3_;
         }
         _loc8_ += _loc14_;
         _loc10_ += this.m_speed;
         _loc5_ = Math.abs(_loc10_ - _loc8_) - (this.m_phys_data.width + this.m_jump_data.width) * 0.5;
         _loc4_ = Math.abs(_loc13_ - _loc7_) - (this.m_phys_data.height + this.m_jump_data.height) * 0.5;
         if(_loc5_ <= 0 && _loc4_ <= 0 && !isNaN(_loc5_) && !isNaN(_loc4_))
         {
            _loc11_ = true;
            break;
         }
         _loc6_ = _loc6_ + 1;
      }
      if(_loc11_)
      {
         return _loc6_;
      }
      return -1;
   }
}
