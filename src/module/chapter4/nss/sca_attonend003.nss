//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 SendMessageToPC(oPC,"You may be a bloodthirsty maniac.");
 //NOT a good idea to use the Shout below. Potential for serious faction bugs.
 //SpeakString("NW_ATTACK_MY_TARGET",TALKVOLUME_SILENT_TALK);
}
