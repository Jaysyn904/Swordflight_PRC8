void UnlockSelf(object oSelf,object oPC, int nXP)
 {
  ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_KNOCK),oSelf);
  SetLocked(oSelf,FALSE);
  PlaySound("gui_picklockopen");
  SpeakString("The chest is unlocked when this spell is cast upon it.");
  GiveXPToCreature(oPC,nXP);
 }

void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=0;
 object oSelf=OBJECT_SELF;
 int nCount=GetLocalInt(oSelf,"SPELLCOUNT");
 effect eVis=EffectVisualEffect(VFX_FNF_DISPEL);

 if (!GetLocked(oSelf))
  return;

 if (GetIsPC(oPC))
  {
   nXP=225;
  }

 if (nSpell==SPELL_BULLS_STRENGTH || nSpell==SPELL_CATS_GRACE || nSpell==SPELL_OWLS_WISDOM || nSpell==SPELL_ENDURANCE)
  {
   if (nCount==2)
    {
     UnlockSelf(oSelf,oPC,nXP);
    }

   else if (GetLocalInt(OBJECT_SELF,"SPELL1")==FALSE)
     {
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
      SpeakString("The magical wards locking this chest have been weakened by this spell.");
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount+1);
      SetLocalInt(OBJECT_SELF,"SPELL1",TRUE);
     }

    else
     SpeakString("You have already cast a spell of this type.");
  }

 else if (nSpell==SPELL_ENDURE_ELEMENTS || nSpell==SPELL_RESIST_ELEMENTS || nSpell==SPELL_PROTECTION_FROM_ELEMENTS)
  {
   if (nCount==2)
    {
     UnlockSelf(oSelf,oPC,nXP);
    }

   else if (GetLocalInt(OBJECT_SELF,"SPELL2")==FALSE)
     {
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
      SpeakString("The magical wards locking this chest have been weakened by this spell.");
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount+1);
      SetLocalInt(OBJECT_SELF,"SPELL2",TRUE);
     }

    else
     SpeakString("You have already cast a spell of this type.");
  }

 else if (nSpell==SPELL_CURE_MINOR_WOUNDS || nSpell==SPELL_CURE_LIGHT_WOUNDS || nSpell==SPELL_CURE_MODERATE_WOUNDS
     || nSpell==SPELL_CURE_SERIOUS_WOUNDS || nSpell==SPELL_CURE_CRITICAL_WOUNDS || nSpell==SPELL_HEAL)
  {
   if (nCount==2)
    {
     UnlockSelf(oSelf,oPC,nXP);
    }

   else if (GetLocalInt(OBJECT_SELF,"SPELL3")==FALSE)
     {
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
      SpeakString("The magical wards locking this chest have been weakened by this spell.");
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount+1);
      SetLocalInt(OBJECT_SELF,"SPELL3",TRUE);
     }

   else
     SpeakString("You have already cast a spell of this type.");
  }

 else
  {
   SpeakString("This spell seems to have no effect on the chest. Perhaps you should try something else.");
  }
}
