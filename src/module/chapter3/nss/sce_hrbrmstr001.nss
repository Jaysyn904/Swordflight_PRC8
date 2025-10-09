#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oGrdA=GetObjectByTag("guard301");
 object oGrdB=GetObjectByTag("guard302");
 object oGrdC=GetObjectByTag("guard303");
 object oGrdD=GetObjectByTag("guard304");

 if (nTalk < 1)
  {
   SetImmortal(oGrdA,FALSE);
   SetImmortal(oGrdB,FALSE);
   SetImmortal(oGrdC,FALSE);
   SetImmortal(oGrdD,FALSE);
   SetIsTemporaryEnemy(oPC,oGrdA);
   SetIsTemporaryEnemy(oPC,oGrdB);
   SetIsTemporaryEnemy(oPC,oGrdC);
   SetIsTemporaryEnemy(oPC,oGrdD);
   AssignCommand(oGrdA,DetermineCombatRound());
   AssignCommand(oGrdB,DetermineCombatRound());
   AssignCommand(oGrdC,DetermineCombatRound());
   AssignCommand(oGrdD,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }
}
