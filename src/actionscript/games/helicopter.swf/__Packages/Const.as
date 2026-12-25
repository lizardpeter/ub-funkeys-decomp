class Const
{
   static var ARR_BITTIES = new Array("xenerV", "xenerR", "xener", "webleyV", "webleyR", "webley", "wasabiV", "wasabiR", "wasabi", "vroomV", "vroomR", "vroom", "tikiV", "tikiR", "tiki", "twinxV", "twinxR", "twinx", "stitchV", "stitchR", "stitch", "sproutV", "sproutR", "sprout", "sprocketV", "sprocketR", "sprocket", "solV", "solR", "sol", "scratchV", "scratchR", "scratch", "nibbleV", "nibbleR", "nibble", "lotusV", "lotusR", "lotus", "glubV", "glubR", "glub", "flurryV", "flurryR", "flurry", "falloutV", "falloutR", "fallout", "driftV", "driftR", "drift", "dotV", "dotR", "dot", "deuceV", "deuceR", "deuce", "boneV", "boneR", "bone", "boggleV", "boggleR", "boggle", "bandit", "bandit", "bandit");
   function Const()
   {
      Const.ARR_PEOPLES = new Array();
      Const.ARR_ENEMIES = new Array();
      Const.ARR_BLASTERS = new Array();
      Const.ARR_BG_COLORS = new Array(0, -50, 30, -70, 100, 50);
      Const.NUM_ROUND = 1;
      Const.NUM_LIVES = 5;
      Const.NUM_HEALTH = 100;
      Const.NUM_MAX_PEOPLES = 20;
      Const.NUM_POINTS = 500;
      Const.NUM_ROUND_POINTS = 500;
      Const.FUNKEYS_LEFT = 5;
      Const.maxX = -3000;
      Const.minX = -20;
      Const.maxY = 100;
      Const.minY = 250;
      Const.numPeoples = 10;
      Const.numTotalPeoples = 5;
      Const.numEnemies = 3;
      Const.RESCUE_POINT_X = 300;
      Const.RESCUE_POINT = 3550;
      Const.IS_PUSHED = false;
      Const.GAME_START = false;
      Const.PATH = "funkeys/";
   }
   static function mcInArray(mc, arr)
   {
      var _loc2_ = arr.length;
      for(var _loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         if(mc == arr[_loc1_])
         {
            return _loc1_;
         }
      }
      return -1;
   }
   static function getRand(min, max)
   {
      return min + Math.floor(Math.random() * (max - min));
   }
   static function getNearClip(arr, range)
   {
      var _loc4_ = 100000;
      var _loc8_ = arr.length;
      var _loc6_ = 0;
      var _loc5_ = 0;
      if(range == _root.helicopter)
      {
         _loc6_ = _root.mcBg._x;
         range = _root.ceilMc;
      }
      for(var _loc2_ = 0; _loc2_ < _loc8_; _loc2_++)
      {
         _loc3_ = Math.abs(range._x - (arr[_loc2_]._x + _loc6_));
         if(_loc3_ < _loc4_)
         {
            _loc4_ = _loc3_;
            _loc5_ = _loc2_;
         }
      }
      return arr[_loc5_];
   }
   static function isSmallerThat(mc1, mc2, num) /*: 5 4 2 3 */
   {
      if(mc2 == _root.ceilMc)
      {
         return Math.abs(mc1._x + _root.mcBg._x - mc2._x) < num && Math.abs(mc1._y - mc2._y) < num / 2;
      }
      else
      {
         return Math.abs(mc1._x - mc2._x) < num;
      }
   }
   static function isDistanceSmaller(mc1, mc2, num) /*: 4 3 2 1 */
   {
      return Math.abs(mc1 - mc2) < num;
   }
   static function applyRandomColor(mc)
   {
      var _loc1_ = new ru.etcs.filters.ColorFilter();
      var _loc2_ = Const.ARR_BG_COLORS[Const.NUM_ROUND];
      _loc1_.__set__hue(_loc2_);
      mc.filters = [_loc1_];
      mc.hue = _loc1_.hue;
   }
   static function resetScore()
   {
      Const.NUM_POINTS = Const.NUM_ROUND_POINTS;
      Const.setScore(0);
   }
   static function setScore(num) /*: 5 4 */
   {
      _root.controlPanel.point_txt._alpha = 20;
      gs.TweenLite.to(_root.controlPanel.point_txt, 0.3, {_alpha: 100, ease: mx.transitions.easing.Elastic.easeInOut});
      Const.NUM_POINTS += num;
      _root.totalPoints = Const.NUM_POINTS;
      if(Const.NUM_POINTS <= 0)
      {
         Main.gameOver();
         return;
      }
   }
   static function deleteFromArray(item, arr)
   {
      var _loc3_ = arr.length;
      for(var _loc1_ = 0; _loc1_ < _loc3_; _loc1_++)
      {
         if(item == arr[_loc1_])
         {
            arr.splice(_loc1_, 1);
            return;
         }
      }
   }
}
