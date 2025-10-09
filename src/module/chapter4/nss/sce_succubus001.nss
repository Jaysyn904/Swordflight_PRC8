#include "NW_I0_GENERIC"

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetFirstPC();
 location lSummonA=GetLocation(GetObjectByTag("wp_scbsummon001"));
 location lSummonB=GetLocation(GetObjectByTag("wp_scbsummon002"));
 location lSummonC=GetLocation(GetObjectByTag("wp_scbsummon003"));
 location lSummonD=GetLocation(GetObjectByTag("wp_scbsummon004"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);

 if (nTalk==1)
  {
   SendMessageToPC(oPC,"You took action against the succubus before she could summon aid.");
   GiveXPToCreature(oPC,500);
  }

 else
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonA);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonB);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonD);
   DelayCommand(1.0,ActionCreate("vrock001",lSummonA));
   DelayCommand(1.0,ActionCreate("nabassu001",lSummonB));
   DelayCommand(1.0,ActionCreate("glabrezu001",lSummonC));
   DelayCommand(1.0,ActionCreate("glabrezu002",lSummonD));
  }
}
