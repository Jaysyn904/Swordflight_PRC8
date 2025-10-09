#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("ahunterx001");
 object oFoeB=GetObjectByTag("ahunterx002");
 object oFoeC=GetObjectByTag("ahunterx003");
 object oFoeD=GetObjectByTag("ahunterx004");
 object oFoeE=GetObjectByTag("ahunterx005");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk > 0)
  return;

 SetIsTemporaryEnemy(oPC,oFoeA);
 SetIsTemporaryEnemy(oPC,oFoeB);
 SetIsTemporaryEnemy(oPC,oFoeC);
 SetIsTemporaryEnemy(oPC,oFoeD);
 SetIsTemporaryEnemy(oPC,oFoeE);
 AssignCommand(oFoeA,DetermineCombatRound());
 AssignCommand(oFoeB,DetermineCombatRound());
 AssignCommand(oFoeC,DetermineCombatRound());
 AssignCommand(oFoeD,DetermineCombatRound());
 AssignCommand(oFoeE,DetermineCombatRound());
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
}
