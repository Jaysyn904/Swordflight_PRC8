#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oAsnA=OBJECT_SELF;
 object oAsnB=GetObjectByTag("assassin102");
 object oAsnC=GetObjectByTag("assassin103");
 object oAsnD=GetObjectByTag("assassin104");
 object oAsnE=GetObjectByTag("assassin105");
 object oTrig=GetObjectByTag("tg_asnspeak001");

 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetIsTemporaryEnemy(oPC,oAsnB);
 AssignCommand(oAsnB,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oAsnC);
 AssignCommand(oAsnC,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oAsnD);
 AssignCommand(oAsnD,DetermineCombatRound());
 SetIsTemporaryEnemy(oPC,oAsnE);
 AssignCommand(oAsnE,DetermineCombatRound());
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalString(oTrig,"MYSPEAKER","X");
}
