#include "nw_i0_generic"

void main()
{
 object oPC=GetPCSpeaker();
 object oOrc=GetNearestObjectByTag("orc003");
 object oKob=GetNearestObjectByTag("kobold002");
 object oGobA=GetNearestObjectByTag("goblin002");
 object oGobB=GetNearestObjectByTag("goblin003");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  {
   AdjustReputation(oPC,oOrc,-100);
   AdjustReputation(OBJECT_SELF,oOrc,-100);
   AssignCommand(oOrc,DetermineCombatRound());
   AssignCommand(oKob,DetermineCombatRound());
   AssignCommand(oGobA,DetermineCombatRound());
   AssignCommand(oGobB,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"PCTALK",1);
  }

 else if (nTalk < 2)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
  }
}
