void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oSelf=OBJECT_SELF;
 int nState=GetLocalInt(oSelf,"PUZZLESTATE");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nXP=0;

 if (GetIsPC(oPC))
  {
   nXP=200;
  }

 if (!GetLocked(oSelf))
  return;

 if (nSpell==SPELL_ACID_SPLASH && nState==0)
  {
   SpeakString("You sense a weakening in the magical energies warding the door. This seems to have been the correct spell to cast at this point.");
   SetLocalInt(oSelf,"PUZZLESTATE",nState+1);
  }

 else if (nSpell==SPELL_RAY_OF_FROST && nState==1)
  {
   SpeakString("You sense a weakening in the magical energies warding the door. This seems to have been the correct spell to cast at this point.");
   SetLocalInt(oSelf,"PUZZLESTATE",nState+1);
  }

 else if (nSpell==SPELL_FLARE && nState==2)
  {
   SpeakString("You sense a weakening in the magical energies warding the door. This seems to have been the correct spell to cast at this point.");
   SetLocalInt(oSelf,"PUZZLESTATE",nState+1);
  }

 else if (nSpell==SPELL_ELECTRIC_JOLT && nState==3)
  {
   SetLocked(OBJECT_SELF,FALSE);
   PlaySound("gui_picklockopen");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oSelf);
   SpeakString("As you cast the final spell, the door is unlocked.");
   SetLocalInt(oSelf,"PUZZLESTATE",nState+1);
   GiveXPToCreature(oPC,nXP);
  }

 else
  {
   if (nState > 0)
    {
     SpeakString("Not only does this spell do nothing to weaken the magical energies warding the door, it seems to have actually restored them to full strength. You will have to start the casting sequence from the beginning.");
     SetLocalInt(oSelf,"PUZZLESTATE",0);
    }
   else
    {
     SpeakString("This spell seems to have no effect on the door.");
    }
  }
}
