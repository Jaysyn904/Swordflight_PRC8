#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oKillA=GetObjectByTag("hirekill101");
 object oKillB=GetObjectByTag("hirekill102");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 int nTalk=GetLocalInt(oSelf,"PCTALK");

 if (nTalk==0)
  {
   AssignCommand(oKillA,SetIsTemporaryEnemy(oPC));
   AssignCommand(oKillA,DetermineCombatRound());
   AssignCommand(oKillB,SetIsTemporaryEnemy(oPC));
   AssignCommand(oKillB,DetermineCombatRound());
   SetLocalInt(oSelf,"PCTALK",1);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
   GiveXPToCreature(oPC,25);
   FloatingTextStringOnCreature("Taras teleports away.",oPC);
   SetPlotFlag(oSelf,FALSE);
   DestroyObject(oSelf,0.3);
  }
}
