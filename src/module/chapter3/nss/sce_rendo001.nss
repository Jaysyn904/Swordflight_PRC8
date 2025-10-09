#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 object oTrig=GetObjectByTag("tg_rendospk001");
 object oHlfA=GetObjectByTag("rendogang101");
 object oHlfB=GetObjectByTag("rendogang102");
 object oHlfC=GetObjectByTag("rendogang103");
 object oHlfD=GetObjectByTag("rendogang104");
 object oHlfE=GetObjectByTag("rendogang105");
 object oHlfF=GetObjectByTag("rendogang106");
 object oHlfG=GetObjectByTag("rendogang107");
 object oHlfH=GetObjectByTag("rendogang108");

 DeleteLocalString(oTrig,"MYSPEAKER");
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC,OBJECT_SELF);
 DetermineCombatRound();
 SetPlotFlag(oHlfA,FALSE);
 AssignCommand(oHlfA,DetermineCombatRound());
 SetPlotFlag(oHlfB,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfB);
 AssignCommand(oHlfB,DetermineCombatRound());
 SetPlotFlag(oHlfC,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfC);
 AssignCommand(oHlfC,DetermineCombatRound());
 SetPlotFlag(oHlfD,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfD);
 AssignCommand(oHlfD,DetermineCombatRound());
 SetPlotFlag(oHlfE,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfE);
 AssignCommand(oHlfE,DetermineCombatRound());
 SetPlotFlag(oHlfF,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfF);
 AssignCommand(oHlfF,DetermineCombatRound());
 SetPlotFlag(oHlfG,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfG);
 AssignCommand(oHlfG,DetermineCombatRound());
 SetPlotFlag(oHlfH,FALSE);
 SetIsTemporaryEnemy(oPC,oHlfH);
 AssignCommand(oHlfH,DetermineCombatRound());
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
}
