#include "NW_I0_GENERIC"
void main()
{
 object oPC=GetFirstPC();
 object oHag=GetObjectByTag("hag101");
 object oOghA=GetObjectByTag("otyugh101");
 object oOghB=GetObjectByTag("otyugh102");
 object oOghC=GetObjectByTag("otyugh103");
 object oOghD=GetObjectByTag("otyugh104");
 object oGolA=GetObjectByTag("golflesh101");
 object oGolB=GetObjectByTag("golflesh102");
 object oArea=GetArea(GetObjectByTag("wp_swrcut001"));
 int nDone=GetLocalInt(oArea,"CUTDONE");

 if (nDone==2)
  return;

 SetIsTemporaryEnemy(oPC,oHag);
 AssignCommand(oHag,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oOghA);
 AssignCommand(oOghA,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oOghB);
 AssignCommand(oOghB,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oOghC);
 AssignCommand(oOghC,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oOghD);
 AssignCommand(oOghD,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oGolA);
 AssignCommand(oGolA,DetermineCombatRound(oPC));
 SetIsTemporaryEnemy(oPC,oGolB);
 AssignCommand(oGolB,DetermineCombatRound(oPC));
 SetLocalInt(oArea,"CUTDONE",2);
}
