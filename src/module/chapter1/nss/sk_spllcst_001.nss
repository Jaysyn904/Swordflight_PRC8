//Special OnSpellCastAt Script
//Adjusts PC's Alignment for attempting to charm or dominate innocent people
void AdjustCharmer(object oPC)
{
 FloatingTextStringOnCreature("You have atttempted to manipulate an innocent being with magic.",oPC);

      if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_GOOD)
       {
        AdjustAlignment(oPC,ALIGNMENT_EVIL,3);
       }
      else if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_NEUTRAL)
       {
        AdjustAlignment(oPC,ALIGNMENT_EVIL,2);
       }
      else if (GetAlignmentGoodEvil(oPC)==ALIGNMENT_EVIL)
       {
        AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
       }
}
void main()
{
    int nSpell=GetLastSpell();
    object oPC=GetLastSpellCaster();
    int nAsc=GetAssociateType(oPC);

   if (nAsc != ASSOCIATE_TYPE_NONE)
   {
    //The master is responsible for the actions of his associates.
    oPC=GetMaster(oPC);
   }

    if (nSpell==SPELL_CHARM_PERSON && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }

    else if (nSpell==SPELL_CHARM_MONSTER && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }

    else if (nSpell==SPELL_CHARM_PERSON_OR_ANIMAL && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }

    else if (nSpell==SPELL_MASS_CHARM && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }

    else if (nSpell==SPELL_DOMINATE_PERSON && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }

    else if (nSpell==SPELL_DOMINATE_ANIMAL && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }

    //For some inexplicable reason, it doesn't work for this spell.
    //A 9th Level spell is harldy going to be used in this module,
    //so I'll leave it and worry about it later.
    else if (nSpell==SPELL_DOMINATE_MONSTER && GetIsPC(oPC))
     {
      AdjustCharmer(oPC);
     }


    //--------------------------------------------------------------------------
    // GZ: 2003-10-16
    // Make Plot Creatures Ignore Attacks
    //--------------------------------------------------------------------------
    if (GetPlotFlag(OBJECT_SELF))
    {
        return;
    }

    //--------------------------------------------------------------------------
    // Execute old NWN default AI code
    //--------------------------------------------------------------------------
    ExecuteScript("nw_c2_defaultb", OBJECT_SELF);
}
