void main ()
{
 object oSchnel=GetObjectByTag("schnella001");
 object oScrollA=GetItemPossessedBy(oSchnel,"NW_IT_SPARSCR202"); //Melf's Acid Arrow
 object oScrollB=GetItemPossessedBy(oSchnel,"X2_IT_SPARSCR301"); //Mestil's Acid Breath
 object oScrollC=GetItemPossessedBy(oSchnel,"NW_IT_SPARSCR502"); //Cloudkill
 object oScrollD=GetItemPossessedBy(oSchnel,"NW_IT_SPARSCR603"); //Acid Fog
 object oRod=GetItemPossessedBy(oSchnel,"acidrod001"); //Rod of Acid
 int nCharge=GetItemCharges(oRod);
 object oSelf=OBJECT_SELF;

 if (!GetIsObjectValid(oScrollA) && !GetIsObjectValid(oScrollB) && !GetIsObjectValid(oScrollC)
     && !GetIsObjectValid(oScrollD) && !GetIsObjectValid(oRod))
  {
   ActionPauseConversation();
   AssignCommand(oSchnel,SpeakString("I need a scroll or something."));
  }

 else
  {
   if (GetIsObjectValid(oScrollA))
    {
     DestroyObject(oScrollA);
     AssignCommand(oSchnel,ActionCastSpellAtObject(SPELL_MELFS_ACID_ARROW,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oRod))
    {
     SetItemCharges(oRod,nCharge-1);
     AssignCommand(oSchnel,ActionCastSpellAtObject(SPELL_MELFS_ACID_ARROW,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollB))
    {
     DestroyObject(oScrollB);
     AssignCommand(oSchnel,ActionCastSpellAtObject(SPELL_MESTILS_ACID_BREATH,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollC))
    {
     DestroyObject(oScrollC);
     AssignCommand(oSchnel,ActionCastSpellAtObject(SPELL_CLOUDKILL,oSelf,METAMAGIC_NONE,TRUE));
    }

   else if (GetIsObjectValid(oScrollD))
    {
     DestroyObject(oScrollD);
     AssignCommand(oSchnel,ActionCastSpellAtObject(SPELL_ACID_FOG,oSelf,METAMAGIC_NONE,TRUE));
    }

   SetLocked(oSelf,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The chest is unlocked by this spell.");
  }
}
