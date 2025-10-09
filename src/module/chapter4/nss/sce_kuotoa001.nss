#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 object oKuoA=GetObjectByTag("kuotoa101");
 object oKuoB=GetObjectByTag("kuotoa102");
 object oKuoC=GetObjectByTag("kuotoa103");
 object oKuoD=GetObjectByTag("kuotoa104");
 object oKuoE=GetObjectByTag("kuotoa105");
 object oKuoF=GetObjectByTag("kuotoa106");
 object oKuoG=GetObjectByTag("kuotoa107");
 object oKuoH=GetObjectByTag("kuotoa108");

 //if (nTalk < 1)
  //{
   //SetImmortal(oKuoA,FALSE);

   SetIsTemporaryEnemy(oPC,oKuoA);
   SetIsTemporaryEnemy(oPC,oKuoB);
   SetIsTemporaryEnemy(oPC,oKuoC);
   SetIsTemporaryEnemy(oPC,oKuoD);
   SetIsTemporaryEnemy(oPC,oKuoE);
   SetIsTemporaryEnemy(oPC,oKuoF);
   SetIsTemporaryEnemy(oPC,oKuoG);
   SetIsTemporaryEnemy(oPC,oKuoH);
   AssignCommand(oKuoA,DetermineCombatRound());
   AssignCommand(oKuoB,DetermineCombatRound());
   AssignCommand(oKuoC,DetermineCombatRound());
   AssignCommand(oKuoD,DetermineCombatRound());
   AssignCommand(oKuoE,DetermineCombatRound());
   AssignCommand(oKuoF,DetermineCombatRound());
   AssignCommand(oKuoG,DetermineCombatRound());
   AssignCommand(oKuoH,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  //}
}
