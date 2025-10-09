#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("ahunter301");
 object oFoeB=GetObjectByTag("ahunter302");
 object oFoeC=GetObjectByTag("ahunter303");
 object oFoeD=GetObjectByTag("ahunrer304");
 object oFoeE=GetObjectByTag("ahunter305");
 object oFoeF=GetObjectByTag("ahunter306");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 //if (nTalk < 1)
  //{
   SetIsTemporaryEnemy(oPC,oFoeA);
   SetIsTemporaryEnemy(oPC,oFoeB);
   SetIsTemporaryEnemy(oPC,oFoeC);
   SetIsTemporaryEnemy(oPC,oFoeD);
   SetIsTemporaryEnemy(oPC,oFoeE);
   SetIsTemporaryEnemy(oPC,oFoeF);
   AssignCommand(oFoeA,DetermineCombatRound());
   AssignCommand(oFoeB,DetermineCombatRound());
   AssignCommand(oFoeC,DetermineCombatRound());
   AssignCommand(oFoeD,DetermineCombatRound());
   AssignCommand(oFoeE,DetermineCombatRound());
   AssignCommand(oFoeF,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  //}
}
