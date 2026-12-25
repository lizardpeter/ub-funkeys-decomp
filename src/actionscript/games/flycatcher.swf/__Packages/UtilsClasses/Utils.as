class UtilsClasses.Utils
{
   function Utils()
   {
   }
   static function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
   }
   static function RandRangeExceptVal(min, max, exceptValue) /*: 6 3 2 1 */
   {
      if(max < min || max < exceptValue || exceptValue < min)
      {
         return;
      }
      if(exceptValue == min)
      {
         return UtilsClasses.Utils.randRange(exceptValue + 1, max);
      }
      if(exceptValue == max)
      {
         return UtilsClasses.Utils.randRange(min, exceptValue - 1);
      }
      var _loc5_ = UtilsClasses.Utils.randRange(min, exceptValue - 1);
      var _loc4_ = UtilsClasses.Utils.randRange(exceptValue + 1, max);
      if(random(1) == 0)
      {
         return _loc5_;
      }
      else
      {
         return _loc4_;
      }
   }
   static function Distance(x1, x2, y1, y2) /*: 8 7 5 6 4 */
   {
      var _loc1_ = Math.min(Math.abs(x1 - x2), Math.abs(y1 - y2));
      var _loc2_ = Math.abs(x1 - x2) + Math.abs(y1 - y2);
      var _loc3_ = 1.5 * _loc1_ + (_loc2_ - 2 * _loc1_);
      if(_loc1_ != 0 && _loc2_ != 0)
      {
         _loc3_ += 1;
      }
      return _loc3_;
   }
   static function copyArray(aAr)
   {
      var _loc2_ = new Array();
      var _loc3_ = aAr.length;
      for(var _loc1_ = 0; _loc1_ < _loc3_; _loc1_++)
      {
         _loc2_.push(aAr[_loc1_]);
      }
      return _loc2_;
   }
   static function ColorMc(mc, color)
   {
      var _loc1_ = new Color(mc);
      _loc1_.setRGB(color);
   }
   static function removeItemFromArray(aAr, obj, field)
   {
      for(var _loc1_ = 0; _loc1_ < aAr.length; _loc1_++)
      {
         if(aAr[_loc1_][field] == obj[field])
         {
            aAr.splice(_loc1_, 1);
            break;
         }
      }
   }
   static function belongArraySimple(aAr, elem)
   {
      for(var _loc1_ = 0; _loc1_ < aAr.length; _loc1_++)
      {
         if(aAr[_loc1_] == elem)
         {
            return true;
            break;
         }
      }
      return false;
   }
   static function belongArray(aAr, obj, field)
   {
      for(var _loc1_ = 0; _loc1_ < aAr.length; _loc1_++)
      {
         if(aAr[_loc1_][field] == obj[field])
         {
            return true;
         }
      }
      return false;
   }
   static function Length(x1, x2, y1, y2) /*: 5 4 2 3 1 */
   {
      return Math.sqrt((x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1));
   }
   static function Length2(x1, x2, y1, y2) /*: 5 4 2 3 1 */
   {
      return (x2 - x1) * (x2 - x1) + (y2 - y1) * (y2 - y1);
   }
   static function NormVector(x)
   {
      if(x > 1)
      {
         return 0;
      }
      var _loc1_ = Math.sqrt(1 - x * x);
      return _loc1_;
   }
   static function drawCircle(mc, x, y, r) /*: 5 4 3 2 1 */
   {
      mc.lineStyle(1, 0);
      mc.moveTo(x + r, y);
      mc.curveTo(r + x, 0.41421356237309503 * r + y, 0.7071067811865475 * r + x, 0.7071067811865475 * r + y);
      mc.curveTo(0.41421356237309503 * r + x, r + y, x, r + y);
      mc.curveTo(-0.41421356237309503 * r + x, r + y, -0.7071067811865475 * r + x, 0.7071067811865475 * r + y);
      mc.curveTo(-r + x, 0.41421356237309503 * r + y, -r + x, y);
      mc.curveTo(-r + x, -0.41421356237309503 * r + y, -0.7071067811865475 * r + x, -0.7071067811865475 * r + y);
      mc.curveTo(-0.41421356237309503 * r + x, -r + y, x, -r + y);
      mc.curveTo(0.41421356237309503 * r + x, -r + y, 0.7071067811865475 * r + x, -0.7071067811865475 * r + y);
      mc.curveTo(r + x, -0.41421356237309503 * r + y, r + x, y);
   }
   static function transformColor(mc, redMultiplier, greenMultiplier, blueMultiplier, redOffset, greenOffset, blueOffset) /*: 10 3 5 7 9 8 6 4 */
   {
      var _loc1_ = new flash.geom.ColorTransform(redMultiplier, greenMultiplier, blueMultiplier, 1, redOffset, greenOffset, blueOffset, 50);
      var _loc2_ = new flash.geom.Transform(mc);
      _loc2_.colorTransform = _loc1_;
   }
   static function roundTo(num, g)
   {
      return Math.round(num * g) / g;
   }
   static function DivideArray(ArBig, ArPart)
   {
      var _loc3_ = new Array();
      for(var _loc1_ = 0; _loc1_ < ArBig.length; _loc1_++)
      {
         if(!UtilsClasses.Utils.belongArraySimple(ArPart, ArBig[_loc1_]))
         {
            _loc3_.push(ArBig[_loc1_]);
         }
      }
      return _loc3_;
   }
   static function LinesIntersection(x11, x12, y11, y12, x21, x22, y21, y22) /*: 19 11 9 18 16 10 8 17 15 */
   {
      var _loc12_ = new Object();
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      var _loc14_ = undefined;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc13_ = undefined;
      var _loc7_ = undefined;
      var _loc1_ = undefined;
      var _loc2_ = undefined;
      _loc6_ = y12 - y11;
      _loc4_ = x11 - x12;
      _loc14_ = x12 * y11 - x11 * y12;
      _loc5_ = y22 - y21;
      _loc3_ = x21 - x22;
      _loc13_ = x22 * y21 - x21 * y22;
      _loc7_ = _loc6_ * _loc3_ - _loc5_ * _loc4_;
      if(_loc7_ == 0)
      {
         return null;
      }
      _loc1_ = (_loc4_ * _loc13_ - _loc3_ * _loc14_) / _loc7_;
      _loc2_ = (_loc14_ * _loc5_ - _loc13_ * _loc6_) / _loc7_;
      if(_loc4_ < 0)
      {
         if(_loc1_ < x11 || _loc1_ > x12)
         {
            return null;
         }
      }
      if(_loc4_ > 0)
      {
         if(_loc1_ > x11 || _loc1_ < x12)
         {
            return null;
         }
      }
      if(_loc3_ < 0)
      {
         if(_loc1_ < x21 || _loc1_ > x22)
         {
            return null;
         }
      }
      if(_loc3_ > 0)
      {
         if(_loc1_ > x21 || _loc1_ < x22)
         {
            return null;
         }
      }
      if(_loc6_ > 0)
      {
         if(_loc2_ < y11 || _loc2_ > y12)
         {
            return null;
         }
      }
      if(_loc6_ < 0)
      {
         if(_loc2_ > y11 || _loc2_ < y12)
         {
            return null;
         }
      }
      if(_loc5_ > 0)
      {
         if(_loc2_ < y21 || _loc2_ > y22)
         {
            return null;
         }
      }
      if(_loc5_ < 0)
      {
         if(_loc2_ > y21 || _loc2_ < y22)
         {
            return null;
         }
      }
      _loc12_.X = _loc1_;
      _loc12_.Y = _loc2_;
      return _loc12_;
   }
   static function SnapToGrid(nC, lsizegrid)
   {
      var _loc1_ = Math.floor(nC / lsizegrid);
      return _loc1_;
   }
   static function DrawHorRectangular(mc, Width, o, Mtrx, image) /*: 6 2 3 1 5 4 */
   {
      mc.beginBitmapFill(image, Mtrx, true, true);
      mc.moveTo(o.p0.x, o.p0.y);
      mc.lineTo(o.p1.x, o.p1.y);
      mc.lineTo(o.p1.x, o.p1.y + Width);
      mc.lineTo(o.p0.x, o.p1.y + Width);
      mc.lineTo(o.p0.x, o.p0.y);
      mc.endFill();
   }
   static function DrawVerRectangular(mc, Width, o, Mtrx, image) /*: 6 2 3 1 5 4 */
   {
      mc.beginBitmapFill(image, Mtrx, true, true);
      mc.moveTo(o.p0.x, o.p0.y);
      mc.lineTo(o.p0.x + Width, o.p0.y);
      mc.lineTo(o.p0.x + Width, o.p2.y);
      mc.lineTo(o.p3.x, o.p3.y);
      mc.lineTo(o.p0.x, o.p0.y);
      mc.endFill();
   }
   static function DrawSquare(mc, Width, x, y, Mtrx, image, cnt) /*: 7 2 1 4 3 6 5 0 */
   {
      mc.beginBitmapFill(image, Mtrx, false, false);
      mc.moveTo(x - Width / 2, y - Width / 2);
      mc.lineTo(x + Width / 2, y - Width / 2);
      mc.lineTo(x + Width / 2, y + Width / 2);
      mc.lineTo(x - Width / 2, y + Width / 2);
      mc.lineTo(x - Width / 2, y - Width / 2);
      mc.endFill();
   }
   static function DrawSimpleSquare(mc, o, color)
   {
      mc.beginFill(color);
      mc.moveTo(o.p0.x, o.p0.y);
      mc.lineTo(o.p1.x, o.p1.y);
      mc.lineTo(o.p2.x, o.p2.y);
      mc.lineTo(o.p3.x, o.p3.y);
      mc.lineTo(o.p0.x, o.p0.y);
      mc.endFill();
   }
   static function DrawBitmapSquare(mc, o, Mtrx, image)
   {
      var _loc3_ = new flash.geom.Matrix();
      _loc3_.createGradientBox(500, 500, 0.7853981633974483, 52, 67);
      mc.beginGradientFill("linear", [16777215, 16777215, 16777215, 16777215], [50, 100, 50, 75], [10, 125, 170, 225], _loc3_);
      mc.moveTo(o.p0.x, o.p0.y);
      mc.lineTo(o.p1.x, o.p1.y);
      mc.lineTo(o.p2.x, o.p2.y);
      mc.lineTo(o.p3.x, o.p3.y);
      mc.lineTo(o.p0.x, o.p0.y);
      mc.endFill();
   }
}
