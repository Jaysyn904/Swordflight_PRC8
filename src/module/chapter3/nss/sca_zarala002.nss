void main ()
{
 object oZar=GetObjectByTag("zarala001");
 object oScrollA=GetItemPossessedBy(oZar,"nw_it_sparscr113"); //Negative Energy Ray
 object oScrollB=GetItemPossessedBy(oZar,"nw_it_sparscr315"); //Negative Energy Burst
 object oScrollC=GetItemPossessedBy(oZar,"NW_IT_SPARSCR311"); //Vampiric Touch
 object oWand=GetItemPossessedBy(oZar,"NW_WMGWN006"); //Wand of Negative Energy
 int nCharge=GetItemCharges(oWand)-1;
 object oSelf=OBJECT_SELF;

 if (!GetIsObjectValid(oScrollA) && !GetIsObjectValid(oScrollB) && !GetIsObjectValid(oScrollC) && !GetIsObjectValid(oWand))
  {
   ActionPauseConversation();
   AssignCommand(oZar,SpeakString("I need a scroll or wand."));
  }

 else
  {
   if (GetIsObjectValid(oScrollA))
    {
     DestroyObject(oScrollA);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_RAY,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oWand))
    {
     SetItemCharges(oWand,nCharge);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_RAY,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollB))
    {
     DestroyObject(oScrollB);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_BURST,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollC))
    {
     DestroyObject(oScrollC);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_VAMPIRIC_TOUCH,oSelf,METAMAGIC_NONE,TRUE));
    }

   SetLocked(oSelf,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The chest is unlocked by this spell.");
  }
}
