//triggers combat on end of conversation
//removes plog flag if called for
//adjusts alignment for pointless slaughter

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==50 && nAlignB==50)
  {
   GiveXPToCreature(oPC,16);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly neutral alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_NEUTRAL,2);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 FloatingTextStringOnCreature("You kill to restore balance.",oPC);
}

