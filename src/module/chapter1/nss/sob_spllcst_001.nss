void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;

 if (!GetLocked(OBJECT_SELF))
  return;

 if (GetIsPC(oPC))
  {
   //Only give XP to PCs, not to henchmen or anyone else who somehow manages to cast something appropriate on the chest.
   nXP=10;
  }

 if (nSpell==SPELL_ELECTRIC_JOLT)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else if (nSpell==SPELL_GEDLEES_ELECTRIC_LOOP)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else if (nSpell==SPELL_LIGHTNING_BOLT)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else if (nSpell==SPELL_SCINTILLATING_SPHERE)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else if (nSpell==SPELL_BALL_LIGHTNING)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else if (nSpell==SPELL_CHAIN_LIGHTNING)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else if (nSpell==SPELL_CALL_LIGHTNING)
  {
   SetLocked(OBJECT_SELF,FALSE);
   SpeakString("The seal on the chest is broken by this spell.");
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   SpeakString("This spell seems to have no effect on the seal. Perhaps you should try something else.");
  }
}
