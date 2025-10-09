#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oThiefA=GetObjectByTag("thiefshadow101");
 object oThiefB=GetObjectByTag("thiefshadow102");
 object oThiefC=GetObjectByTag("thiefshadow103");
 object oThiefD=GetObjectByTag("thiefshadow104");
 object oThiefE=GetObjectByTag("thiefshadow105");
 object oThiefF=GetObjectByTag("thiefshadow106");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nCmbt=GetLocalInt(OBJECT_SELF,"COMBAT");

 if (nTalk < 1 || nCmbt==TRUE)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC,oThiefA);
   AssignCommand(oThiefA,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oThiefB);
   AssignCommand(oThiefB,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oThiefC);
   AssignCommand(oThiefC,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oThiefD);
   AssignCommand(oThiefD,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oThiefE);
   AssignCommand(oThiefE,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oThiefF);
   AssignCommand(oThiefF,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  }
}
