class XMLParser
{
   function XMLParser(owner)
   {
      this.m_owner = owner;
   }
   function ParseMessage(msg)
   {
      _global.echos("XMLParser::OnMessageReceived : " + msg + ", current time = " + getTimer());
      var _loc3_ = new XML(msg);
      switch(_loc3_.firstChild.nodeName)
      {
         case "_scr":
            this.m_owner.m_gameWorld_mc.nOpponentScore = _loc3_.firstChild.attributes.v;
            break;
         case "ch":
            break;
         case "rd":
            _loc7_ = Number(_loc3_.firstChild.attributes.d);
            if(_loc7_ != undefined)
            {
               this.m_owner.MSGHND_ReadyToPlay(_loc7_);
            }
            break;
         case "ping":
            this.m_owner.MSGHND_Ping();
            break;
         case "rpa":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_PUNCH, true);
            break;
         case "rpd":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_PUNCH, false);
            break;
         case "rka":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_KICK, true);
            break;
         case "rkd":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_KICK, false);
            break;
         case "epa":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_EXT_PUNCH, true);
            break;
         case "epd":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_EXT_PUNCH, false);
            break;
         case "aka":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_JUMP_KICK, true);
            break;
         case "akd":
            this.m_owner.MSGHND_ActionAllowance(GameWorld.AA_JUMP_KICK, false);
            break;
         case "uep":
            break;
         case "bep":
            break;
         case "rs":
            break;
         case "ds":
            break;
         case "ns":
            break;
         case "ss":
            break;
         case "tp":
            break;
         case "tr":
            break;
         case "bl":
            this.m_owner.MSGHND_Block();
            break;
         case "ul":
            this.m_owner.MSGHND_Unblock();
            break;
         case "urp":
            break;
         case "brp":
            break;
         case "urk":
            break;
         case "brk":
            break;
         case "uak":
            break;
         case "bak":
            break;
         case "rh":
            break;
         case "rm":
            break;
         case "mu":
            break;
         case "hd":
            break;
         case "fy":
            break;
         case "jn":
            _loc8_ = Number(_loc3_.firstChild.attributes.b);
            _loc4_ = Number(_loc3_.firstChild.attributes.p) - 1;
            _loc6_ = Number(_loc3_.firstChild.attributes.c1);
            _loc5_ = Number(_loc3_.firstChild.attributes.c2);
            _loc21_ = Number(_loc3_.firstChild.attributes.a);
            _loc4_ = _loc4_ == undefined || isNaN(_loc4_) ? 0 : _loc4_;
            _global.echo("[PARSER JOIN]::char1_code:" + _loc6_ + "  char2_code:" + _loc5_);
            this.m_owner.MSGHND_Join(_loc8_, _loc4_, _loc6_, _loc5_, _loc21_);
            break;
         case "lv":
            _loc14_ = Number(_loc3_.firstChild.attributes.r);
            switch(_loc14_)
            {
               case 0:
                  this.m_owner.MSGHND_Disconect();
                  break;
               case 1:
                  this.m_owner.MSGHND_LeftTheGame();
                  break;
            }
            break;
         case "go":
            _loc15_ = Number(_loc3_.firstChild.attributes.r);
            _loc12_ = Number(_loc3_.firstChild.attributes.a);
            switch(_loc15_)
            {
               case 0:
                  this.m_owner.MSGHND_Win();
                  break;
               case 1:
                  this.m_owner.MSGHND_Death();
                  break;
               case 4:
                  this.m_owner.MSGHND_Disconect();
                  break;
               case 5:
                  this.m_owner.MSGHND_LeftTheGame();
                  break;
            }
            break;
         case "ro":
            _loc15_ = Number(_loc3_.firstChild.attributes.p) - 1;
            _loc12_ = Number(_loc3_.firstChild.attributes.t);
            this.m_owner.MSGHND_RoundOver(_loc15_, _loc12_);
            break;
         case "_sr":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc16_ = Number(_loc3_.firstChild.attributes.y);
            this.m_owner.MSGHND_SoftReconciliation(_loc17_, _loc16_);
            break;
         case "_mv":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc18_ = Number(_loc3_.firstChild.attributes.d);
            this.m_owner.MSGHND_Move(_loc17_, _loc18_);
            break;
         case "_st":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            this.m_owner.MSGHND_Stop(_loc17_);
            break;
         case "_jm":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            this.m_owner.MSGHND_Jump(_loc17_);
            break;
         case "_pu":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc10_ = Number(_loc3_.firstChild.attributes.dx);
            this.m_owner.MSGHND_Punch(_loc17_, _loc10_);
            break;
         case "_ki":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc10_ = Number(_loc3_.firstChild.attributes.dx);
            _global.echo("m_owner:" + this.m_owner);
            this.m_owner.MSGHND_Kick(_loc17_, _loc10_);
            break;
         case "_hb":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc10_ = Number(_loc3_.firstChild.attributes.dx);
            this.m_owner.MSGHND_HeadButt(_loc17_, _loc10_);
            break;
         case "_ep":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc10_ = Number(_loc3_.firstChild.attributes.dx);
            _loc19_ = Number(_loc3_.firstChild.attributes.extP);
            this.m_owner.MSGHND_ExtendedPunch(_loc17_, _loc10_, _loc19_);
            break;
         case "_jk":
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc10_ = Number(_loc3_.firstChild.attributes.dx);
            this.m_owner.MSGHND_JumpKick(_loc17_, _loc10_);
            break;
         case "_sa":
            _loc9_ = Number(_loc3_.firstChild.attributes.id);
            _loc17_ = Number(_loc3_.firstChild.attributes.x);
            _loc11_ = Number(_loc3_.firstChild.attributes.cid);
            _loc20_ = Number(_loc3_.firstChild.attributes.aid);
            this.m_owner.MSGHND_SpecialAction(_loc9_, _loc17_, _loc11_, _loc20_);
            break;
         case "_ht":
            _loc9_ = Number(_loc3_.firstChild.attributes.id);
            this.m_owner.MSGHND_Hit(_loc9_);
            break;
         case "_hr":
            _loc13_ = Number(_loc3_.firstChild.attributes.v);
            this.m_owner.MSGHND_HealthReduction(_loc13_);
            break;
      }
   }
}
