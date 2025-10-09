//triggers combat on end of conversation
//removes plog flag if called for
//adjusts alignment for unjustified killing

#include "NW_I0_GENERIC"

void main()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetLawChaosValue(oPC);
 object oKel=GetObjectByTag("ishadin001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");

 if (nAlignA==0)
  {
   GiveXPToCreature(oPC,6);
   SendMessageToPC(oPC,"XP Boost for reinforcing a perfectly chaotic alignment.");
  }

 AdjustAlignment(oPC,ALIGNMENT_CHAOTIC,2);
 SetPlotFlag(OBJECT_SELF,FALSE);
 SetIsTemporaryEnemy(oPC);
 DetermineCombatRound();
 SetLocalInt(OBJECT_SELF,"COMBAT",TRUE);
 FloatingTextStringOnCreature("You take the law into your own hands.",oPC);

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("Though the conduct that provokes your wrath is indeed despicable, I am not sure it is our place to mete out justice here. But I will defer to your judgment."));
  }

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oTalu,SpeakString("Is it really our task to slay this particular evil-doer? Granted, I doubt anyone else will if we do not."));
  }

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oSnaj,SpeakString("*Growl* This coward offends Tyr and should die, but maybe should not be our task to do it...though I see you already start fight. So be it."));
  }
}

