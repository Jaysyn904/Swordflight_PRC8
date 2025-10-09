void main ()
{
 object oZar=GetObjectByTag("zarala001");
 object oScrollA=GetItemPossessedBy(oZar,"NW_IT_SPARSCR202"); //Melf's Acid Arrow
 object oScrollB=GetItemPossessedBy(oZar,"X2_IT_SPARSCR301"); //Mestil's Acid Breath
 object oScrollC=GetItemPossessedBy(oZar,"NW_IT_SPARSCR502"); //Cloudkill
 object oScrollD=GetItemPossessedBy(oZar,"NW_IT_SPARSCR603"); //Acid Fog
 object oRod=GetItemPossessedBy(oZar,"acidrod001"); //Rod of Acid
 int nCharge=GetItemCharges(oRod);
 object oSelf=OBJECT_SELF;

 if (!GetIsObjectValid(oScrollA) && !GetIsObjectValid(oScrollB) && !GetIsObjectValid(oScrollC)
     && !GetIsObjectValid(oScrollD) && !GetIsObjectValid(oRod))
  {
   ActionPauseConversation();
   AssignCommand(oZar,SpeakString("I need a scroll or something."));
  }

 else
  {
   if (GetIsObjectValid(oScrollA))
    {
     DestroyObject(oScrollA);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_MELFS_ACID_ARROW,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oRod))
    {
     SetItemCharges(oRod,nCharge-1);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_MELFS_ACID_ARROW,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollB))
    {
     DestroyObject(oScrollB);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_MESTILS_ACID_BREATH,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollC))
    {
     DestroyObject(oScrollC);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_CLOUDKILL,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollD))
    {
     DestroyObject(oScrollD);
     AssignCommand(oZar,ActionCastSpellAtObject(SPELL_ACID_FOG,oSelf,METAMAGIC_NONE,TRUE));
    }

   SetLocked(oSelf,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The chest is unlocked by this spell.");
  }
}
