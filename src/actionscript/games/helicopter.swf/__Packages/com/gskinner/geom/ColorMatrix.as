class com.gskinner.geom.ColorMatrix extends Array
{
   static var DELTA_INDEX = [0, 0.01, 0.02, 0.04, 0.05, 0.06, 0.07, 0.08, 0.1, 0.11, 0.12, 0.14, 0.15, 0.16, 0.17, 0.18, 0.2, 0.21, 0.22, 0.24, 0.25, 0.27, 0.28, 0.3, 0.32, 0.34, 0.36, 0.38, 0.4, 0.42, 0.44, 0.46, 0.48, 0.5, 0.53, 0.56, 0.59, 0.62, 0.65, 0.68, 0.71, 0.74, 0.77, 0.8, 0.83, 0.86, 0.89, 0.92, 0.95, 0.98, 1, 1.06, 1.12, 1.18, 1.24, 1.3, 1.36, 1.42, 1.48, 1.54, 1.6, 1.66, 1.72, 1.78, 1.84, 1.9, 1.96, 2, 2.12, 2.25, 2.37, 2.5, 2.62, 2.75, 2.87, 3, 3.2, 3.4, 3.6, 3.8, 4, 4.3, 4.7, 4.9, 5, 5.5, 6, 6.5, 6.8, 7, 7.3, 7.5, 7.8, 8, 8.4, 8.7, 9, 9.4, 9.6, 9.8, 10];
   static var IDENTITY_MATRIX = [1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1];
   static var LENGTH = com.gskinner.geom.ColorMatrix.IDENTITY_MATRIX.length;
   function ColorMatrix(p_matrix)
   {
      super();
      p_matrix = this.fixMatrix(p_matrix);
      this.copyMatrix(p_matrix.length == com.gskinner.geom.ColorMatrix.LENGTH ? p_matrix : com.gskinner.geom.ColorMatrix.IDENTITY_MATRIX);
   }
   function adjustColor(p_brightness, p_contrast, p_saturation, p_hue) /*: 6 2 4 5 3 */
   {
      this.adjustHue(p_hue);
      this.adjustContrast(p_contrast);
      this.adjustBrightness(p_brightness);
      this.adjustSaturation(p_saturation);
   }
   function adjustBrightness(p_val)
   {
      p_val = this.cleanValue(p_val, 100);
      if(p_val == 0 || isNaN(p_val))
      {
         return;
      }
      this.multiplyMatrix([1, 0, 0, 0, p_val, 0, 1, 0, 0, p_val, 0, 0, 1, 0, p_val, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1]);
   }
   function adjustContrast(p_val)
   {
      p_val = this.cleanValue(p_val, 100);
      if(p_val == 0 || isNaN(p_val))
      {
         return;
      }
      var _loc2_ = undefined;
      if(p_val < 0)
      {
         _loc2_ = 127 + p_val / 100 * 127;
      }
      else
      {
         _loc2_ = p_val % 1;
         if(_loc2_ == 0)
         {
            _loc2_ = com.gskinner.geom.ColorMatrix.DELTA_INDEX[p_val];
         }
         else
         {
            _loc2_ = com.gskinner.geom.ColorMatrix.DELTA_INDEX[p_val << 0] * (1 - _loc2_) + com.gskinner.geom.ColorMatrix.DELTA_INDEX[(p_val << 0) + 1] * _loc2_;
         }
         _loc2_ = _loc2_ * 127 + 127;
      }
      this.multiplyMatrix([_loc2_ / 127, 0, 0, 0, 0.5 * (127 - _loc2_), 0, _loc2_ / 127, 0, 0, 0.5 * (127 - _loc2_), 0, 0, _loc2_ / 127, 0, 0.5 * (127 - _loc2_), 0, 0, 0, 1, 0, 0, 0, 0, 0, 1]);
   }
   function adjustSaturation(p_val)
   {
      p_val = this.cleanValue(p_val, 100);
      if(p_val == 0 || isNaN(p_val))
      {
         return;
      }
      var _loc2_ = 1 + (p_val > 0 ? 3 * p_val / 100 : p_val / 100);
      var _loc5_ = 0.3086;
      var _loc4_ = 0.6094;
      var _loc6_ = 0.082;
      this.multiplyMatrix([_loc5_ * (1 - _loc2_) + _loc2_, _loc4_ * (1 - _loc2_), _loc6_ * (1 - _loc2_), 0, 0, _loc5_ * (1 - _loc2_), _loc4_ * (1 - _loc2_) + _loc2_, _loc6_ * (1 - _loc2_), 0, 0, _loc5_ * (1 - _loc2_), _loc4_ * (1 - _loc2_), _loc6_ * (1 - _loc2_) + _loc2_, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1]);
   }
   function adjustHue(p_val)
   {
      p_val = this.cleanValue(p_val, 180) / 180 * 3.141592653589793;
      if(p_val == 0 || isNaN(p_val))
      {
         return;
      }
      var _loc3_ = Math.cos(p_val);
      var _loc2_ = Math.sin(p_val);
      var _loc5_ = 0.213;
      var _loc4_ = 0.715;
      var _loc6_ = 0.072;
      this.multiplyMatrix([_loc5_ + _loc3_ * (1 - _loc5_) + _loc2_ * -_loc5_, _loc4_ + _loc3_ * -_loc4_ + _loc2_ * -_loc4_, _loc6_ + _loc3_ * -_loc6_ + _loc2_ * (1 - _loc6_), 0, 0, _loc5_ + _loc3_ * -_loc5_ + _loc2_ * 0.143, _loc4_ + _loc3_ * (1 - _loc4_) + _loc2_ * 0.14, _loc6_ + _loc3_ * -_loc6_ + _loc2_ * -0.283, 0, 0, _loc5_ + _loc3_ * -_loc5_ + _loc2_ * (0 - (1 - _loc5_)), _loc4_ + _loc3_ * -_loc4_ + _loc2_ * _loc4_, _loc6_ + _loc3_ * (1 - _loc6_) + _loc2_ * _loc6_, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1]);
   }
   function concat(p_matrix)
   {
      p_matrix = this.fixMatrix(p_matrix);
      if(p_matrix.length != com.gskinner.geom.ColorMatrix.LENGTH)
      {
         return;
      }
      this.multiplyMatrix(p_matrix);
   }
   function clone()
   {
      return new com.gskinner.geom.ColorMatrix(this);
   }
   function toString()
   {
      return "ColorMatrix [ " + this.join(" , ") + " ]";
   }
   function toArray()
   {
      return this.slice(0, 20);
   }
   function copyMatrix(p_matrix)
   {
      var _loc3_ = com.gskinner.geom.ColorMatrix.LENGTH;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this[_loc2_] = p_matrix[_loc2_];
      }
   }
   function multiplyMatrix(p_matrix)
   {
      var _loc6_ = [];
      for(var _loc5_ = 0; _loc5_ < 5; _loc5_++)
      {
         for(_loc3_ = 0; _loc3_ < 5; _loc3_++)
         {
            _loc6_[_loc3_] = this[_loc3_ + _loc5_ * 5];
         }
         for(_loc3_ = 0; _loc3_ < 5; _loc3_++)
         {
            _loc4_ = 0;
            for(_loc2_ = 0; _loc2_ < 5; _loc2_++)
            {
               _loc4_ += p_matrix[_loc3_ + _loc2_ * 5] * _loc6_[_loc2_];
            }
            this[_loc3_ + _loc5_ * 5] = _loc4_;
         }
      }
   }
   function cleanValue(p_val, p_limit)
   {
      return Math.min(p_limit, Math.max(-p_limit, p_val));
   }
   function fixMatrix(p_matrix)
   {
      if(p_matrix instanceof com.gskinner.geom.ColorMatrix)
      {
         p_matrix = p_matrix.slice(0);
      }
      if(p_matrix.length < com.gskinner.geom.ColorMatrix.LENGTH)
      {
         p_matrix = p_matrix.slice(0, p_matrix.length).concat(com.gskinner.geom.ColorMatrix.IDENTITY_MATRIX.slice(p_matrix.length, com.gskinner.geom.ColorMatrix.LENGTH));
      }
      else if(p_matrix.length > com.gskinner.geom.ColorMatrix.LENGTH)
      {
         p_matrix = p_matrix.slice(0, com.gskinner.geom.ColorMatrix.LENGTH);
      }
      return p_matrix;
   }
}
