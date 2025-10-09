//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount >= 1)
  {
   SetPlotFlag(OBJECT_SELF,FALSE);
   SetIsTemporaryEnemy(oPC);
   DetermineCombatRound();
   SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK);
  }
}
