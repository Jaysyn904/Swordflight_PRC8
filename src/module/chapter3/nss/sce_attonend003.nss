#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nCombat=GetLocalInt(OBJECT_SELF,"COMBAT");

 if (nCombat==FALSE)
  return;

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
}
