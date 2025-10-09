void main()
{
 int nSpell=GetLastSpell();
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 object oPC=GetLastSpellCaster();
 object oPort=GetNearestObjectByTag("pl_lichport001");
 object oDoor=GetNearestObjectByTag("dr_lichlair006");
 int nReady=GetLocalInt(oPort,"PCTALK");
 int nCount=GetLocalInt(oPort,"PRTLCOUNT")+1;
 int nID=StringToInt(sID);
 effect eDest=EffectVisualEffect(VFX_FNF_GREATER_RUIN);
 effect eZap=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_EVIL);
 effect eHit=EffectVisualEffect(VFX_IMP_DESTRUCTION);
 location lSelf=GetLocation(OBJECT_SELF);
 int nXP=GetJournalQuestExperience("j_pirate");

 if (nReady < 2)
  return;

 if (GetAssociateType(oPC) != ASSOCIATE_TYPE_NONE)
  oPC=GetMaster(oPC);

 if (nSpell==SPELL_CURE_LIGHT_WOUNDS || nSpell==SPELL_CURE_MODERATE_WOUNDS || nSpell==SPELL_CURE_SERIOUS_WOUNDS
      || nSpell==SPELL_CURE_CRITICAL_WOUNDS || nSpell==SPELL_HEAL) //|| nSpell==SPELL_CURE_MINOR_WOUNDS
  {
   if (nCount==nID)
    {
     if (nID==5)
      {
       if (GetLocalInt(GetModule(),"MAZARA")==1)
        SetLocalInt(oDoor,"PCTALK",1);

       else
        SetLocked(oDoor,FALSE);

       SetLocalInt(oPort,"PCTALK",3);
       SpeakString("The portal closes!");
       GiveXPToCreature(oPC,nXP/2);
       AddJournalQuestEntry("j_pirate",8,oPC);
       SetLocalFloat(GetModule(),"MAINQUEST",0.5);
       DestroyObject(oPort,1.5);
       DestroyObject(GetObjectByTag("pl_lichport002"),1.5);
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDest,lSelf);
       DestroyObject(OBJECT_SELF,2.0);
      }

     else
      {
       SetLocalInt(oPort,"PRTLCOUNT",nCount);
       SpeakString("The pedestal vanishes as the magical energies it sustains are disrupted.");
       ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eDest,lSelf);
       DestroyObject(OBJECT_SELF,2.0);
      }
    }

   else
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(16+d8(4),DAMAGE_TYPE_NEGATIVE),oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(16+d8(4),DAMAGE_TYPE_MAGICAL),oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
     ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eZap,lSelf);
     SpeakString("You have attempted to disrupt the magic sustaining the portal in an incorrect order, causing a damaging blast of energies to be released.");
    }
  }

 else if (nSpell==SPELL_CURE_MINOR_WOUNDS)
  SpeakString("This healing spell is insufficiently powerful and has no noticeable effect.");

 else if (nSpell==SPELL_HEALING_CIRCLE || nSpell==SPELL_MASS_HEAL)
  SpeakString("You need to employ a more focused healing spell, that targets a single pedestal specifically.");

 else
  SpeakString("This spell seems to have no effect on the pedestal. Perhaps you should try something else.");
}
