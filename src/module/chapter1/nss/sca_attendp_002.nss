//triggers combat on end of conversation
//removes plog flag if called for
//adjusts alignment for pointless slaughter

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 FloatingTextStringOnCreature("You have a touch of homicidal mania.",oPC);
}

