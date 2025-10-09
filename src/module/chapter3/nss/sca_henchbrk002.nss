#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oMaz=GetObjectByTag("mazara001");
 int nScale=GetModuleXPScale()-2;

 SetLocked(OBJECT_SELF,FALSE);
 AssignCommand(oMaz,ClearAllActions());
 FireHenchman(oPC,oMaz);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(oMaz,"NORAISE",TRUE);
 AssignCommand(oMaz,SetIsDestroyable(FALSE,FALSE,FALSE));
 SetLocalInt(GetModule(),"MAZARA",3);
 DelayCommand(0.5,AssignCommand(oMaz,SetIsTemporaryEnemy(oPC,oMaz)));
 DelayCommand(0.6,AssignCommand(oMaz,DetermineCombatRound()));
}
