#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("drow101");
 object oFoeB=GetObjectByTag("drow102");
 object oFoeC=GetObjectByTag("drow103");
 object oFoeD=GetObjectByTag("drow104");
 object oFoeE=GetObjectByTag("drow105");
 object oFoeF=GetObjectByTag("drow106");
 object oFoeG=GetObjectByTag("drow107");
 object oFoeH=GetObjectByTag("drow108");
 object oFoeI=GetObjectByTag("drow109");
 object oFoeJ=GetObjectByTag("drow110");

 //if (nTalk < 1)
  //{
   //SetImmortal(oKuoA,FALSE);

   SetIsTemporaryEnemy(oPC,oFoeA);
   SetIsTemporaryEnemy(oPC,oFoeB);
   SetIsTemporaryEnemy(oPC,oFoeC);
   SetIsTemporaryEnemy(oPC,oFoeD);
   SetIsTemporaryEnemy(oPC,oFoeE);
   SetIsTemporaryEnemy(oPC,oFoeF);
   SetIsTemporaryEnemy(oPC,oFoeG);
   SetIsTemporaryEnemy(oPC,oFoeH);
   SetIsTemporaryEnemy(oPC,oFoeI);
   SetIsTemporaryEnemy(oPC,oFoeJ);
   AssignCommand(oFoeA,DetermineCombatRound());
   AssignCommand(oFoeB,DetermineCombatRound());
   AssignCommand(oFoeC,DetermineCombatRound());
   AssignCommand(oFoeD,DetermineCombatRound());
   AssignCommand(oFoeE,DetermineCombatRound());
   AssignCommand(oFoeF,DetermineCombatRound());
   AssignCommand(oFoeG,DetermineCombatRound());
   AssignCommand(oFoeH,DetermineCombatRound());
   AssignCommand(oFoeI,DetermineCombatRound());
   AssignCommand(oFoeJ,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  //}
}
