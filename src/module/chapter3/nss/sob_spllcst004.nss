void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;

 if (!GetLocked(OBJECT_SELF))
  return;

 if (GetIsPC(oPC))
  {
   nXP=100;
  }

 if (nSpell==SPELL_NEGATIVE_ENERGY_RAY || nSpell==SPELL_NEGATIVE_ENERGY_BURST || nSpell==SPELL_VAMPIRIC_TOUCH
     || nSpell==SPELL_CIRCLE_OF_DEATH || nSpell==SPELL_CIRCLE_OF_DOOM || nSpell==SPELL_SLAY_LIVING
     || nSpell==SPELL_HARM)
  {
   SetLocked(OBJECT_SELF,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The chest is unlocked by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   SpeakString("This spell seems to have no effect on the chest. Perhaps you should try something else.");
  }
}
