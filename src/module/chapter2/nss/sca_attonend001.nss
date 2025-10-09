//triggers combat on end of conversation
//removes plog flag if called for
//adjusts alignment for pointless slaughter

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetGoodEvilValue(oPC);
 int nAlignB=GetLawChaosValue(oPC);

 if (nAlignA==0 && nAlignB==0)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic evil alignment.");
  }

 else if (nAlignA==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly evil alignment.");
  }

 else if (nAlignB==0)
  {
   GiveXPToCreature(oPC,3);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,1);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 FloatingTextStringOnCreature("You have a touch of homicidal mania.",oPC);
}

