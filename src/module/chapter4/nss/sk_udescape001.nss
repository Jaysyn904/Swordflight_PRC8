const int EVENT_USER_DEFINED_PRESPAWN=1510;
const int EVENT_USER_DEFINED_POSTSPAWN=1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 string sMessage=GetLocalString(OBJECT_SELF,"MYESCMSG");
 string sName=GetName(OBJECT_SELF);

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (!GetIsDead(oSelf) && (nHP < 10) && nDone==FALSE)
    {
     ClearAllActions();
     SurrenderToEnemies();
     SpeakString(sMessage);
     GiveXPToCreature(oPC,100);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
     DelayCommand(2.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,ePort,oSelf));
     DelayCommand(2.5,FloatingTextStringOnCreature("The "+sName+" teleports away.",oPC));
     DestroyObject(OBJECT_SELF,3.0);
    }
  }
}
