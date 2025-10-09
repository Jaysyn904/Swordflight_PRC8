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

 if (nSpell==SPELL_ACID_SPLASH || nSpell==SPELL_MELFS_ACID_ARROW || nSpell==SPELL_MESTILS_ACID_BREATH
     || nSpell==SPELL_GREATER_SHADOW_CONJURATION_ACID_ARROW || nSpell==SPELL_ACID_FOG || nSpell==SPELL_CLOUDKILL)
     //|| SPELL_STORM_OF_VENGEANCE) for some reason Storm of Vengeance bugs the script and causes any spell to work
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
