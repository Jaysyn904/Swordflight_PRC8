void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;

 if (!GetLocked(OBJECT_SELF))
  return;

 if (GetIsPC(oPC))
  {
   nXP=75;
  }

 if (nSpell==SPELL_CURE_MINOR_WOUNDS || nSpell==SPELL_CURE_LIGHT_WOUNDS || nSpell==SPELL_CURE_MODERATE_WOUNDS
     || nSpell==SPELL_CURE_SERIOUS_WOUNDS || nSpell==SPELL_CURE_CRITICAL_WOUNDS || nSpell==SPELL_HEAL)
  {
   SetLocked(OBJECT_SELF,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The door is unlocked by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   SpeakString("This spell seems to have no effect on the door. Perhaps you should try something else.");
  }
}
