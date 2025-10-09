#include "NW_I0_GENERIC"

void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetFirstPC();
 location lSelf=GetLocation(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 effect eCloud=EffectAreaOfEffect(AOE_PER_FOGFIRE,"ss_firefog001","ss_firefog002","****");

 if (nTalk==1)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
   SendMessageToPC(oPC,"You took action against the quasit before he could escape and betray you.");
   GiveXPToCreature(oPC,500);
  }

 else
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
   ApplyEffectAtLocation(DURATION_TYPE_TEMPORARY,eCloud,lSelf,45.0);
   DelayCommand(1.0,ActionCreate("elemfire002",lSelf));
   DelayCommand(1.0,ActionCreate("elemfire002",lSelf));
   DelayCommand(1.0,ActionCreate("elemfire003",lSelf));
   DelayCommand(1.0,ActionCreate("elemfire004",lSelf));
   DestroyObject(OBJECT_SELF,2.0);
  }
}
