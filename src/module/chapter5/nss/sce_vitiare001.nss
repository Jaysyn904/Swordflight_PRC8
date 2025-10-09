#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("vitiare002");
 object oFoeB=GetObjectByTag("permidion001");
 object oFoeC=GetObjectByTag("furret001");
 object oFoeD=GetObjectByTag("vitgolem001");
 object oFoeE=GetObjectByTag("frago001");

 SetIsTemporaryEnemy(oPC,oFoeA);
 SetIsTemporaryEnemy(oPC,oFoeB);
 SetIsTemporaryEnemy(oPC,oFoeC);
 SetIsTemporaryEnemy(oPC,oFoeD);

 AssignCommand(oFoeA,DetermineCombatRound());
 AssignCommand(oFoeB,DetermineCombatRound());
 AssignCommand(oFoeC,DetermineCombatRound());
 AssignCommand(oFoeD,DetermineCombatRound());

 if (!GetIsDead(oFoeE))
  {
   SetIsTemporaryEnemy(oPC,oFoeE);
   AssignCommand(oFoeE,DetermineCombatRound());
  }

 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 //SetLocalInt(GetModule(),"HARPPLOT",1);
}
