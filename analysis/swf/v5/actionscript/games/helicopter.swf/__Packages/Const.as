class Const
{
   static var ARR_BG_COLORS;
   static var ARR_BLASTERS;
   static var ARR_ENEMIES;
   static var ARR_PEOPLES;
   static var FUNKEYS_LEFT;
   static var GAME_START;
   static var IS_PUSHED;
   static var NUM_HEALTH;
   static var NUM_LIVES;
   static var NUM_MAX_PEOPLES;
   static var NUM_POINTS;
   static var NUM_ROUND;
   static var NUM_ROUND_POINTS;
   static var PATH;
   static var PUSHED_BITTY;
   static var PUSHED_FUNKEY;
   static var RESCUE_POINT;
   static var RESCUE_POINT_X;
   static var maxX;
   static var maxY;
   static var minX;
   static var minY;
   static var numEnemies;
   static var numPeoples;
   static var numTotalPeoples;
   static var ARR_BITTIES = new Array("xenerV","xenerR","xener","webleyV","webleyR","webley","wasabiV","wasabiR","wasabi","vroomV","vroomR","vroom","tikiV","tikiR","tiki","twinxV","twinxR","twinx","stitchV","stitchR","stitch","sproutV","sproutR","sprout","sprocketV","sprocketR","sprocket","solV","solR","sol","scratchV","scratchR","scratch","nibbleV","nibbleR","nibble","lotusV","lotusR","lotus","glubV","glubR","glub","flurryV","flurryR","flurry","falloutV","falloutR","fallout","driftV","driftR","drift","dotV","dotR","dot","deuceV","deuceR","deuce","boneV","boneR","bone","boggleV","boggleR","boggle","bandit","bandit","bandit");
   function Const()
   {
      ARR_PEOPLES = new Array();
      ARR_ENEMIES = new Array();
      ARR_BLASTERS = new Array();
      ARR_BG_COLORS = new Array(0,-50,30,-70,100,50);
      NUM_ROUND = 1;
      NUM_LIVES = 5;
      NUM_HEALTH = 100;
      NUM_MAX_PEOPLES = 20;
      NUM_POINTS = 500;
      NUM_ROUND_POINTS = 500;
      FUNKEYS_LEFT = 5;
      maxX = -3000;
      minX = -20;
      maxY = 100;
      minY = 250;
      numPeoples = 10;
      numTotalPeoples = 5;
      numEnemies = 3;
      RESCUE_POINT_X = 300;
      RESCUE_POINT = 3550;
      IS_PUSHED = false;
      GAME_START = false;
      PATH = "funkeys/";
   }
   static function mcInArray(mc, arr)
   {
      var _loc2_ = arr.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc2_)
      {
         if(mc == arr[_loc1_])
         {
            return _loc1_;
         }
         _loc1_ = _loc1_ + 1;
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
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc8_)
      {
         _loc3_ = Math.abs(range._x - (arr[_loc2_]._x + _loc6_));
         if(_loc3_ < _loc4_)
         {
            _loc4_ = _loc3_;
            _loc5_ = _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return arr[_loc5_];
   }
   static function isSmallerThat(mc1, mc2, num)
   {
      if(mc2 == _root.ceilMc)
      {
         return Math.abs(mc1._x + _root.mcBg._x - mc2._x) < num && Math.abs(mc1._y - mc2._y) < num / 2;
      }
      return Math.abs(mc1._x - mc2._x) < num;
   }
   static function isDistanceSmaller(mc1, mc2, num)
   {
      return Math.abs(mc1 - mc2) < num;
   }
   static function applyRandomColor(mc)
   {
      var _loc1_ = new ru.etcs.filters.ColorFilter();
      var _loc2_ = ARR_BG_COLORS[NUM_ROUND];
      _loc1_.hue = _loc2_;
      mc.filters = [_loc1_];
      mc.hue = _loc1_.hue;
   }
   static function resetScore()
   {
      NUM_POINTS = NUM_ROUND_POINTS;
      setScore(0);
   }
   static function setScore(num)
   {
      _root.controlPanel.point_txt._alpha = 20;
      gs.TweenLite.to(_root.controlPanel.point_txt,0.3,{_alpha:100,ease:mx.transitions.easing.Elastic.easeInOut});
      NUM_POINTS += num;
      _root.totalPoints = NUM_POINTS;
      if(NUM_POINTS <= 0)
      {
         Main.gameOver();
         return undefined;
      }
   }
   static function deleteFromArray(item, arr)
   {
      var _loc3_ = arr.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_)
      {
         if(item == arr[_loc1_])
         {
            arr.splice(_loc1_,1);
            return undefined;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
