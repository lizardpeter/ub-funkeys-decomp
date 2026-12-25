package com.arkadium.worms.game
{
   import lib.CLogger;
   
   public class Level
   {
      
      private var _aKitCoords:Array;
      
      internal var levelXML:XML = <levels>
	
		
		<level id="0" width="2000" height="1008">
			<ground x="-261" y="735" link="longBluePlatform" flipH="false"/> 
			<ground x="756" y="120" link="bigRedCirclePlatform" flipH="false"/>
			<ground x="100" y="290" link="redtriangle" flipH="false"/>
			<ground x="1500" y="290" link="redtriangle" flipH="false"/>
			
			
			<worms>
				<worm id="0" type="0" x="200" y="780"/>
				<worm id="1" type="0" x="325" y="780"/>
				<worm id="2" type="0" x="440" y="780"/>
				<worm id="3" type="1" x="1500" y="780"/>
				<worm id="4" type="1" x="1600" y="780"/>
				<worm id="5" type="1" x="1700" y="780"/>
			</worms>
			
			<weapons>
				<weapon type='2' num='1'/>
				<weapon type='3' num='0'/>
				<weapon type='4' num='2'/>
				<weapon type='5' num='1'/>
			</weapons>
			
			<kit x="302" y="225" type='10'/>
			<kit x="964" y="200" type='3'/>
			<kit x="1608" y="207" type='10'/>
			<kit x="970" y="780" type='0'/>
			
			
		</level>
		
		
		<level id="1" width="2000" height="1008">
			<ground x="852" y="270" link="littleRedCircleTriangle"/> 
			<ground x="-52" y="224" link="bigredchunk1" flipH="true"/>
			<ground x="1408" y="232" link="bigredchunk1"/>
			<ground x="542" y="763" link="blueHookPlatform"/>
			<worms>
				<worm id="0" type="0" x="500" y="170"/>
				<worm id="1" type="0" x="300" y="170"/>
				<worm id="2" type="0" x="800" y="820"/>
				<worm id="3" type="1" x="1192" y="820"/>
				<worm id="4" type="1" x="1500" y="170"/>
				<worm id="5" type="1" x="1700" y="170"/>
			</worms>
			
			<weapons>
				<weapon type='2' num='1'/>
				<weapon type='3' num='0'/>
				<weapon type='4' num='2'/>
				<weapon type='5' num='1'/>
			</weapons>

			
			<kit x="980" y="355" type='3'/>
			<kit x="100" y="180" type='10'/>
			<kit x="1850" y="180" type='10'/>
			<kit x="615" y="850" type='0'/>
			<kit x="1350" y="850" type='0'/>
		</level>	
		
		<level id="2" width="2000" height="1008">
			<ground x="680" y="640" link="bigRedCirclePlatform2"/> 
			<ground x="100" y="730" link="redtriangle"/>
			<ground x="1600" y="730" link="redtriangle"/>
			<ground x="320" y="240" link="hookRedTriangle" flipH="true"/> 
			<ground x="1300" y="240" link="hookRedTriangle" flipH="false"/>
			<worms>
				<worm id="0" type="0" x="270" y="700"/>
				<worm id="1" type="0" x="500" y="300"/>
				<worm id="2" type="0" x="800" y="750"/>
				<worm id="3" type="1" x="1180" y="750"/>
				<worm id="4" type="1" x="1550" y="300"/>
				<worm id="5" type="1" x="1730" y="700"/>
			</worms>
			
			<weapons>
				<weapon type='2' num='1'/>
				<weapon type='3' num='0'/>
				<weapon type='4' num='2'/>
				<weapon type='5' num='1'/>
			</weapons>

			
			<kit x="980" y="725" type='3'/>
			<kit x="350" y="320" type='10'/>
			<kit x="1640" y="320" type='10'/>
			<kit x="200" y="700" type='2'/>
			<kit x="1820" y="700" type='2'/>
			
		</level>
	
		<level id="3" width="2000" height="1008">
			<ground x="140" y="122" link="hookRedTriangle" flipH="false"/> 
			<ground x="1500" y="614" link="hookRedTriangle" flipH="true"/>
			<ground x="800" y="495" link="circleRedTriangle" flipH="false"/>
			<ground x="1300" y="30" link="circleBlueTriangle2" flipH="true"/>
			<ground x="-270" y="660" link="circleBlueTriangle" flipH="true"/>
			
			
			<weapons>
				<weapon type='2' num='1'/>
				<weapon type='3' num='0'/>
				<weapon type='4' num='2'/>
				<weapon type='5' num='1'/>
			</weapons>

			
			
			<worms>
				<worm id="0" type="0" x="350" y="750"/>
				<worm id="1" type="0" x="475" y="750"/>
				<worm id="2" type="0" x="590" y="750"/>
				<worm id="3" type="1" x="1135" y="550"/>
				<worm id="4" type="1" x="1540" y="700"/>
				<worm id="5" type="1" x="1675" y="700"/>
			</worms>
			
			<kit x="370" y="170" type='3'/>
			<kit x="1005" y="580" type='3'/>
			<kit x="1825" y="115" type='10'/>
			<kit x="181" y="740" type='10'/>
			<kit x="1600" y="700" type='2'/>
		
		</level>
		
		
	
	</levels>;
      
      private var _aWeapons:Array;
      
      public function Level()
      {
         super();
         parsKits();
         parsWeapons();
         trace("_aWeapons 0 2 .type",_aWeapons["0"]["2"].type);
         trace("_aWeapons.num",_aWeapons["0"]["2"].num);
      }
      
      private function parsWeapons() : *
      {
         var _loc3_:XMLList = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:XMLList = levelXML.level;
         _aWeapons = [];
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length())
         {
            _loc3_ = XMLList(_loc1_[_loc2_].weapons.weapon);
            _loc4_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length())
            {
               _loc6_ = {
                  "type":int(_loc3_[_loc5_].@type),
                  "num":int(_loc3_[_loc5_].@num)
               };
               _loc4_[String(_loc3_[_loc5_].@type)] = _loc6_;
               _loc5_++;
            }
            _aWeapons[String(_loc1_[_loc2_].@id)] = _loc4_;
            _loc2_++;
         }
      }
      
      public function getRandomLevels(param1:int) : Array
      {
         var _loc5_:* = undefined;
         var _loc2_:Array = new Array(0,1,2,3);
         var _loc3_:Array = new Array();
         var _loc4_:int = 0;
         while(_loc4_ < param1)
         {
            _loc5_ = Math.floor(Math.random() * _loc2_.length);
            _loc3_[_loc4_] = _loc2_.splice(_loc5_,1);
            _loc4_++;
         }
         CLogger.trace("getRandomLevels " + _loc3_);
         return _loc3_;
      }
      
      private function parsKits() : *
      {
         var _loc3_:XMLList = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:XMLList = levelXML.level;
         _aKitCoords = [];
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length())
         {
            _loc3_ = XMLList(_loc1_[_loc2_].kit);
            _loc4_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length())
            {
               _loc6_ = {
                  "x":int(_loc3_[_loc5_].@x),
                  "y":int(_loc3_[_loc5_].@y),
                  "type":int(_loc3_[_loc5_].@type)
               };
               _loc4_[_loc5_] = _loc6_;
               _loc5_++;
            }
            _aKitCoords[String(_loc1_[_loc2_].@id)] = _loc4_;
            _loc2_++;
         }
      }
      
      public function kitCoordsByLevelId(param1:int) : Array
      {
         return _aKitCoords[String(param1)];
      }
      
      public function getLevelData() : XML
      {
         return levelXML;
      }
      
      public function getWeaponsByType(param1:int, param2:int) : int
      {
         return _aWeapons[String(param1)][String(param2)].num;
      }
   }
}

