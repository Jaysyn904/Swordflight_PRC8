const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 object oSelf=OBJECT_SELF;
 int nHP=GetCurrentHitPoints();
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 effect ePort=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);
 location lSelf=GetLocation(oSelf);
 int nLevel=GetHitDice(OBJECT_SELF);
 int nCount=GetLocalInt(GetArea(OBJECT_SELF),"SPEAKCOUNT");
 string sSpeak;

 if (nCount < 1)
  sSpeak="Begone, intruder, or else come forward to meet your death.";

 else
  sSpeak="You still climb to your doom? Then you shall meet it soon.";

 if (nUser == EVENT_DAMAGED)
  {
   if (!GetIsDead(oSelf) && (nHP < 50) && nDone==FALSE)
    {
     ClearAllActions();
     SurrenderToEnemies();
     GiveXPToCreature(oPC,(nLevel/2)+d10());
     SpeakString(sSpeak);
     DelayCommand(1.0,ApplyEffectAtLocation(DURATION_TYPE_INSTANT,ePort,lSelf));
     SetLocalInt(GetArea(OBJECT_SELF),"SPEAKCOUNT",nCount+1);
     DestroyObject(oSelf,1.5);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
    }
  }
}
