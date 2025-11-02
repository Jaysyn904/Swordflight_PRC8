//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 object oMar=GetNearestObjectByTag("marilith101");

 SetPlotFlag(OBJECT_SELF,FALSE);

 if (GetIsObjectValid(oMar))
  {
   SetIsTemporaryEnemy(oMar);
   SetIsTemporaryEnemy(oPC,oMar);
   AssignCommand(oMar,ActionAttack(OBJECT_SELF));
  }

 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 //NOT a good idea to use the Shout below. Potential for serious faction bugs.
 //SpeakString("NW_ATTACK_MY_TARGET",TALKVOLUME_SILENT_TALK);
}
