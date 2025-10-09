#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oDrgA=GetNearestObjectByTag("duergar202");
 object oDrgB=GetNearestObjectByTag("duergar203");
 object oDrgC=GetNearestObjectByTag("duergar204");
 object oDrgD=GetNearestObjectByTag("duergar205");
 object oDrgE=GetNearestObjectByTag("duergar206");
 object oDrgF=GetNearestObjectByTag("duergar207");
 object oDrgG=GetNearestObjectByTag("duergar208");
 //object oDrgH=GetNearestObjectByTag("duergar209");
 //object oDrgI=GetNearestObjectByTag("duergar210");
 //object oDrgJ=GetNearestObjectByTag("duergar211");
 //object oDrgK=GetNearestObjectByTag("duergar212");

 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 AdjustReputation(oPC,OBJECT_SELF,-100);
 DetermineCombatRound();
 AssignCommand(oDrgA,DetermineCombatRound());
 AssignCommand(oDrgB,DetermineCombatRound());
 AssignCommand(oDrgC,DetermineCombatRound());
 AssignCommand(oDrgD,DetermineCombatRound());
 AssignCommand(oDrgE,DetermineCombatRound());
 AssignCommand(oDrgF,DetermineCombatRound());
 AssignCommand(oDrgG,DetermineCombatRound());
 //AssignCommand(oDrgH,DetermineCombatRound());
 //AssignCommand(oDrgI,DetermineCombatRound());
 //AssignCommand(oDrgJ,DetermineCombatRound());
 //AssignCommand(oDrgK,DetermineCombatRound());
}
