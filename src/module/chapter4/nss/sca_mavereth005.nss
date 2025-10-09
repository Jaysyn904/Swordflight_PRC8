//triggers combat on end of conversation
//removes plog flag if called for
//adjusts alignment

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_mavitem");
 object oSchnel=GetObjectByTag("schnella001");

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 SendMessageToPC(oPC,"You are quick to resort to murderous violence.");
 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 GiveXPToCreature(oPC,nXP);

 if (GetAssociateType(oSchnel)==ASSOCIATE_TYPE_HENCHMAN)
  AssignCommand(oSchnel,SpeakString("Is it really necessary for us to engage in such gratuitous violence? I do not approve."));
}
