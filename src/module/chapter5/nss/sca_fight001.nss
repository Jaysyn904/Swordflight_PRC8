#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("snowelf101");
 object oFoeB=GetObjectByTag("snowelf102");
 object oFoeC=GetObjectByTag("snowelf103");
 object oFoeD=GetObjectByTag("snowelf104");
 object oFoeE=GetObjectByTag("snowelf105");
 object oFoeF=GetObjectByTag("snowelf106");
 object oFoeG=GetObjectByTag("snowelf107");

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 SetIsTemporaryEnemy(oPC,oFoeA);
 AssignCommand(oFoeA,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oFoeB);
 AssignCommand(oFoeB,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oFoeC);
 AssignCommand(oFoeC,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oFoeD);
 AssignCommand(oFoeD,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oFoeE);
 AssignCommand(oFoeE,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oFoeF);
 AssignCommand(oFoeF,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oFoeG);
 AssignCommand(oFoeG,DetermineCombatRound());
}
