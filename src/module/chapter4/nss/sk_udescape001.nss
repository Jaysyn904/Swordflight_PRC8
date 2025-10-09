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
 string sName=GetName(oSelf);
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 //int nLaw=GetLocalInt(OBJECT_SELF,"LAWFULKILL");
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);
 int nShift=d2();

 if(nUser == EVENT_DAMAGED) // DAMAGED
  {
   if (!GetIsDead(oSelf) && (nHP < 10) && nDone==FALSE)
    {
     ClearAllActions();
     SurrenderToEnemies();
     SpeakString("I'm not that easy to kill.");
     GiveXPToCreature(oPC,nXP);
     SetLocalInt(oSelf,"ONCEDONE",TRUE);
     DelayCommand(2.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,ePort,oSelf));
     DelayCommand(2.5,FloatingTextStringOnCreature(sName+" teleports away.",oPC));
     DestroyObject(OBJECT_SELF,3.0);

     if (nAlignB=ALIGNMENT_LAWFUL)
      nShift=nShift+2;

     if (nAlignA != ALIGNMENT_EVIL)
      {
       FloatingTextStringOnCreature("You attempted to carry out unauthorized vigilante justice.",oPC);
       AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,nShift);
      }

     else //if (nAlignB != ALIGNMENT_NEUTRAL)
      {
       FloatingTextStringOnCreature("You gratuitously attacked someone with little reason.",oPC);
       AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,nShift);
      }
    }
  }
}
