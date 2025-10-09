#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 object oDoor=GetObjectByTag("dr_lichlair005");
 object oBand=GetObjectByTag("pl_llfire101");
 object oOrb=GetObjectByTag("necorb001");
 object oTrigger=GetObjectByTag("tg_lich001");
 object oGolemA=GetObjectByTag("lichgolem101");
 object oGolemB=GetObjectByTag("lichgolem102");
 object oGolemC=GetObjectByTag("lichgolem103");
 object oGolemD=GetObjectByTag("lichgolem104");
 object oGolemE=GetObjectByTag("lichgolem105");
 object oGolemF=GetObjectByTag("lichgolem106");
 object oGolemG=GetObjectByTag("lichgolem107");
 effect eFire=EffectDamageImmunityIncrease(DAMAGE_TYPE_FIRE,100);
 effect eNegative=EffectDamageImmunityIncrease(DAMAGE_TYPE_NEGATIVE,100);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return;

 SetLocked(oDoor,FALSE);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eFire,oBand);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eNegative,oOrb);
 SetLocalString(oTrigger,"MYSPEAKER","X");
 AddJournalQuestEntry("j_pirate",5,oPC);
 SetPlotFlag(oGolemA,FALSE);
 SetPlotFlag(oGolemB,FALSE);
 SetPlotFlag(oGolemC,FALSE);
 SetPlotFlag(oGolemD,FALSE);
 SetPlotFlag(oGolemE,FALSE);
 SetPlotFlag(oGolemF,FALSE);
 SetPlotFlag(oGolemG,FALSE);
 AssignCommand(oGolemA,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemA,DetermineCombatRound());
 AssignCommand(oGolemB,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemB,DetermineCombatRound());
 AssignCommand(oGolemC,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemC,DetermineCombatRound());
 AssignCommand(oGolemD,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemD,DetermineCombatRound());
 AssignCommand(oGolemE,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemE,DetermineCombatRound());
 AssignCommand(oGolemF,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemF,DetermineCombatRound());
 AssignCommand(oGolemG,SetIsTemporaryEnemy(oPC));
 AssignCommand(oGolemG,DetermineCombatRound());
 DestroyObject(OBJECT_SELF,2.0);
}
