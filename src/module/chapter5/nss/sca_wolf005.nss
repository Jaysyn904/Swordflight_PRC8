#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oWolfA=GetObjectByTag("prisoner201");
 object oWolfB=GetObjectByTag("prisoner202");
 object oWolfC=GetObjectByTag("prisoner203");
 object oWolfD=GetObjectByTag("prisoner204");
 object oWolfE=GetObjectByTag("prisoner205");
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nXP=145;

 if (nAlign==0)
  nXP=nXP+d6();

 SetIsTemporaryEnemy(oPC,oWolfA);
 SetIsTemporaryEnemy(oPC,oWolfB);
 SetIsTemporaryEnemy(oPC,oWolfC);
 SetIsTemporaryEnemy(oPC,oWolfD);
 SetIsTemporaryEnemy(oPC,oWolfE);
 DelayCommand(0.2,AssignCommand(oWolfA,DetermineCombatRound()));
 DelayCommand(0.2,AssignCommand(oWolfB,DetermineCombatRound()));
 DelayCommand(0.2,AssignCommand(oWolfC,DetermineCombatRound()));
 DelayCommand(0.2,AssignCommand(oWolfD,DetermineCombatRound()));
 DelayCommand(0.2,AssignCommand(oWolfE,DetermineCombatRound()));
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 GiveXPToCreature(oPC,nXP);
}
