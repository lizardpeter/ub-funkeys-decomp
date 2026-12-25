class CameraManager
{
   var m_camera_halfwidth;
   var m_count;
   var m_objective_1;
   var m_objective_2;
   var m_position;
   var m_shake_decay;
   var m_shaking;
   var m_wave;
   var m_world_mc;
   var m_slide_ratio = 3;
   function CameraManager()
   {
      this.m_camera_halfwidth = _global.GW_CAMERA_WIDTH / 2 + 50;
   }
   function Setup(world_mc)
   {
      this.m_world_mc = world_mc;
      this.m_position = this.m_world_mc._x;
   }
   function InitObjectives(objective_1, objective_2)
   {
      this.m_objective_1 = objective_1;
      this.m_objective_2 = objective_2;
   }
   function moveCamera()
   {
      var _loc3_ = (this.m_objective_1.X + this.m_objective_2.X) / 2 - this.m_camera_halfwidth;
      if(_loc3_ < _global.GW_LEFT_BOUNDARY)
      {
         _loc3_ = _global.GW_LEFT_BOUNDARY;
      }
      if(_loc3_ > _global.GW_RIGHT_BOUNDARY - (2 * this.m_camera_halfwidth - 50))
      {
         _loc3_ = _global.GW_RIGHT_BOUNDARY - (2 * this.m_camera_halfwidth - 50);
      }
      this.m_position -= (this.m_position + _loc3_) / this.m_slide_ratio;
      this.m_world_mc._x = this.m_position;
      if(this.m_shaking)
      {
         this.m_world_mc._y = this.CalcShake();
      }
   }
   function Shake(shake_decay)
   {
      this.m_shaking = true;
      this.m_count = 0;
      this.m_wave = 20;
      if(shake_decay != undefined)
      {
         this.m_shake_decay = 1 - 0.1 / shake_decay;
      }
      else
      {
         this.m_shake_decay = 0.9;
      }
   }
   function CalcShake()
   {
      this.m_count += 1;
      var _loc2_ = Math.sin(this.m_count) * this.m_wave;
      this.m_wave *= this.m_shake_decay;
      _loc2_ = int(_loc2_);
      if(this.m_wave < 1)
      {
         this.m_shaking = false;
         _loc2_ = 0;
      }
      return _loc2_;
   }
}
