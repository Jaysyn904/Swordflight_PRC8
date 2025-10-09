#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetImmortal(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 AddJournalQuestEntry("j_hrbrship",6,oPC);
 SetLocalInt(GetNearestObjectByTag("senther001"),"PCTALK",4);
 //NOT a good idea to use the Shout below. Potential for serious faction bugs.
 //SpeakString("NW_ATTACK_MY_TARGET",TALKVOLUME_SILENT_TALK);
}
