//triggers combat on end of conversation
//removes plog flag if called for

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==0 && nAlignB==100)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful evil alignment.");
  }

 else if (nAlignA==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 else if (nAlignB==100)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly lawful alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 AdjustAlignment(oPC,ALIGNMENT_LAWFUL,1);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 DelayCommand(1.0,SpeakString("NW_I_WAS_ATTACKED", TALKVOLUME_SILENT_TALK));
 FloatingTextStringOnCreature("Your principles involve a commitment to ruthless killing.",oPC);
}
