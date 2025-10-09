#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oGobA=GetObjectByTag("goblin202");
 object oGobB=GetObjectByTag("goblin203");
 object oGobC=GetObjectByTag("goblin204");
 object oGobD=GetObjectByTag("goblin205");
 object oGobE=GetObjectByTag("goblin206");
 object oGobF=GetObjectByTag("goblin207");
 object oMove=GetObjectByTag("wp_goblin201");
 object oTrig=GetObjectByTag("tg_gobspeak001");

 if (nCount < 1)
  {
   SetIsTemporaryEnemy(oPC,oGobA);
   AssignCommand(oGobA,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oGobB);
   AssignCommand(oGobB,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oGobC);
   AssignCommand(oGobC,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oGobD);
   AssignCommand(oGobD,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oGobE);
   AssignCommand(oGobE,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oGobF);
   AssignCommand(oGobF,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
   SetLocalString(oTrig,"MYSPEAKER","X");
   ActionMoveToObject(oMove,TRUE);
   DelayCommand(6.0,SetFacing(180.0));
  }

 else
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
  }
}
