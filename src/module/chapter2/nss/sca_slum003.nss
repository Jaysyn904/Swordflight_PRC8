//triggers combat on end of conversation
//removes plog flag if called for
//adjusts alignment for unjustified killing

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtC");

 if (nJournal >= 1)
  {
   AddJournalQuestEntry("j_ilmtC",3,oPC);
  }

 SetLocalInt(GetModule(),"RATCAPTIVE",2);

 if (nAlignA==0)
  {
   GiveXPToCreature(oPC,10);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 FloatingTextStringOnCreature("You are a ruthless killer.",oPC);
}

