void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;
 string sTag=GetTag(OBJECT_SELF);
 string sID=GetStringRight(sTag,3);
 object oDoor=GetObjectByTag("dr_clrquest"+sID);

 if (!GetLocked(oDoor))
  return;

 if (GetIsPC(oPC))
  {
   nXP=75;
  }

 if (nSpell==SPELL_ENDURE_ELEMENTS || nSpell==SPELL_RESIST_ELEMENTS || nSpell==SPELL_PROTECTION_FROM_ELEMENTS)
  {
   SetLocked(oDoor,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The door is unlocked by this spell.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }

 else
  {
   SpeakString("This spell seems to have no effect. Perhaps you should try something else.");
  }
}
