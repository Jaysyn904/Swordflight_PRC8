#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oFoeA=GetObjectByTag("duergar101");
 object oFoeB=GetObjectByTag("duergar102");
 //object oFoeC=GetObjectByTag("duergar103");
 //object oFoeD=GetObjectByTag("duergar104");
 object oFoeE=GetObjectByTag("duergar105");
 object oFoeF=GetObjectByTag("duergar106");
 //object oFoeG=GetObjectByTag("duergar107");
 object oFoeH=GetObjectByTag("duergar108");
 object oFoeI=GetObjectByTag("duergar109");
 object oFoeJ=GetObjectByTag("duergar110");
 object oFoeK=GetObjectByTag("duergar111");
 object oFoeL=GetObjectByTag("duergar112");
 object oFoeM=GetObjectByTag("duergar113");

 //if (nTalk < 1)
  //{
   //SetImmortal(oKuoA,FALSE);

   SetIsTemporaryEnemy(oPC,oFoeA);
   SetIsTemporaryEnemy(oPC,oFoeB);
   //SetIsTemporaryEnemy(oPC,oFoeC);
   //SetIsTemporaryEnemy(oPC,oFoeD);
   SetIsTemporaryEnemy(oPC,oFoeE);
   SetIsTemporaryEnemy(oPC,oFoeF);
   //SetIsTemporaryEnemy(oPC,oFoeG);
   SetIsTemporaryEnemy(oPC,oFoeH);
   SetIsTemporaryEnemy(oPC,oFoeI);
   SetIsTemporaryEnemy(oPC,oFoeJ);
   SetIsTemporaryEnemy(oPC,oFoeK);
   SetIsTemporaryEnemy(oPC,oFoeL);
   SetIsTemporaryEnemy(oPC,oFoeM);
   AssignCommand(oFoeA,DetermineCombatRound());
   AssignCommand(oFoeB,DetermineCombatRound());
   //AssignCommand(oFoeC,DetermineCombatRound());
   //AssignCommand(oFoeD,DetermineCombatRound());
   AssignCommand(oFoeE,DetermineCombatRound());
   AssignCommand(oFoeF,DetermineCombatRound());
   //AssignCommand(oFoeG,DetermineCombatRound());
   AssignCommand(oFoeH,DetermineCombatRound());
   AssignCommand(oFoeI,DetermineCombatRound());
   AssignCommand(oFoeJ,DetermineCombatRound());
   AssignCommand(oFoeK,DetermineCombatRound());
   AssignCommand(oFoeL,DetermineCombatRound());
   AssignCommand(oFoeM,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  //}
}
