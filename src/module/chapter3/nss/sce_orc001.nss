#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oOrcA=GetObjectByTag("orc202");
 object oOrcB=GetObjectByTag("orc203");
 object oOrcC=GetObjectByTag("orc204");
 object oOrcD=GetObjectByTag("orc205");
 object oOrcE=GetObjectByTag("orc206");
 object oOrcF=GetObjectByTag("orc207");
 object oMove=GetObjectByTag("wp_orc201");
 object oTrig=GetObjectByTag("tg_orcspeak001");

 if (nCount < 1)
  {
   SetIsTemporaryEnemy(oPC,oOrcA);
   AssignCommand(oOrcA,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oOrcB);
   AssignCommand(oOrcB,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oOrcC);
   AssignCommand(oOrcC,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oOrcD);
   AssignCommand(oOrcD,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oOrcE);
   AssignCommand(oOrcE,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oOrcF);
   AssignCommand(oOrcF,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalString(oTrig,"MYSPEAKER","X");
   ActionMoveToObject(oMove,TRUE);
   DelayCommand(6.0,SetFacing(270.0));
  }

 else
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  }
}
