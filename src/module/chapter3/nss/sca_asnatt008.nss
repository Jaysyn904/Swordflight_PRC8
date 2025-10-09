#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oAsnA=OBJECT_SELF;
 object oAsnB=GetObjectByTag("assassin202");
 object oAsnC=GetObjectByTag("assassin203");
 object oAsnD=GetObjectByTag("assassin204");
 //object oAsnE=GetObjectByTag("assassin205");
 object oTrig=GetObjectByTag("tg_asnspeak001");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount==2)
  {
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
   SetIsTemporaryEnemy(oPC,oAsnB);
   AssignCommand(oAsnB,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oAsnC);
   AssignCommand(oAsnC,DetermineCombatRound());
   SetIsTemporaryEnemy(oPC,oAsnD);
   AssignCommand(oAsnD,DetermineCombatRound());
   //SetIsTemporaryEnemy(oPC,oAsnE);
   //AssignCommand(oAsnE,DetermineCombatRound());
   SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
