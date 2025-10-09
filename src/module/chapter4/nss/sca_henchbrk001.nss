#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 int nScale=GetModuleXPScale()-1;

 ClearAllActions();
 FireHenchman(oPC);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(oSelf,"NORAISE",TRUE);
 SetIsDestroyable(FALSE,FALSE,FALSE);
 SetLocalInt(oSelf,"HENCHBREAK",2);
 DelayCommand(0.5,SetIsTemporaryEnemy(oPC,oSelf));
 DelayCommand(0.6,DetermineCombatRound());
}
