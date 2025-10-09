#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==0 && nAlignB==0)
  {
   GiveXPToCreature(oPC,10);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);

 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 FloatingTextStringOnCreature("You have a touch of homicidal mania.",oPC);
 AddJournalQuestEntry("j_sharslave",1,oPC);
}

