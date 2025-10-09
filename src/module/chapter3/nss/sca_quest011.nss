#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oKrak=GetObjectByTag("krakach001");

 SetImmortal(oZar,TRUE);
 SetIsTemporaryEnemy(oPC,oKrak);
 SetIsTemporaryEnemy(oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("quord004"),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,1),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor002"),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor003"),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,2),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,3),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,4),oKrak);
 SetIsTemporaryEnemy(GetNearestObjectByTag("valksailor001",OBJECT_SELF,5),oKrak);
 AssignCommand(GetNearestObjectByTag("quord004"),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,1),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor002"),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor003"),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,2),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,3),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,4),DetermineCombatRound());
 AssignCommand(GetNearestObjectByTag("valksailor001",OBJECT_SELF,5),DetermineCombatRound());
 AssignCommand(oKrak,DetermineCombatRound());
 DetermineCombatRound();
 SetLocalInt(oKrak,"COMBAT",TRUE);
 ExecuteScript("sk_udkrak002",oKrak);
}
