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

 if (nSpell==SPELL_ELECTRIC_JOLT || nSpell==SPELL_GEDLEES_ELECTRIC_LOOP || nSpell==SPELL_LIGHTNING_BOLT
     || nSpell==SPELL_SCINTILLATING_SPHERE || nSpell==SPELL_BALL_LIGHTNING || nSpell==SPELL_CALL_LIGHTNING)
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
