void ActivateSelf (object oPC, int nXP, int nCount)
 {
  PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
  SendMessageToPC(oPC,"The device has been activated.");
  GiveXPToCreature(oPC,nXP);
  SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
  SetLocalInt(OBJECT_SELF,"PCTALK",3);
 }

void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nCount=GetLocalInt(OBJECT_SELF,"SPELLCOUNT")+1;
 int nAcid=GetLocalInt(OBJECT_SELF,"ACIDDONE");
 int nCold=GetLocalInt(OBJECT_SELF,"COLDDONE");
 int nElec=GetLocalInt(OBJECT_SELF,"ELECDONE");
 int nFire=GetLocalInt(OBJECT_SELF,"FIREDONE");
 int nNeg=GetLocalInt(OBJECT_SELF,"NEGDONE");
 string sFail="This spell seems to have no effect. Perhaps you should try something else.";
 string sSucceed="This spell appears to have had some effect on the device.";
 object oOrbB=GetObjectByTag("pl_arcquest003");
 int nCountB=GetLocalInt(oOrbB,"PCTALK");
 effect eVis=EffectVisualEffect(VFX_COM_HIT_SONIC);
 int nCountC=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCountC==3)
  return;

 if (!GetIsPC(oPC))
  {
   nXP=0;
  }

 if (nSpell==SPELL_MELFS_ACID_ARROW || nSpell==SPELL_MESTILS_ACID_BREATH || nSpell==SPELL_GREATER_SHADOW_CONJURATION_ACID_ARROW
     || nSpell==SPELL_ACID_FOG || nSpell==SPELL_CLOUDKILL)
     //nSpell==SPELL_ACID_SPLASH
     //|| SPELL_STORM_OF_VENGEANCE) for some reason Storm of Vengeance bugs the script and causes any spell to work
   {
    if (nAcid==TRUE)
     {
      SpeakString(sFail);

      if (nXP > 15)
       SetLocalInt(OBJECT_SELF,"MYXP",nXP-15);
     }

    else if (nCount==5)
     {
      ActivateSelf(oPC,nXP,nCount);
      SetLocalInt(OBJECT_SELF,"ACIDDONE",TRUE);

      if (nCountB==3)
       {
        SignalEvent(OBJECT_SELF,EventUserDefined(100));
       }
     }

    else
     {
      SpeakString(sSucceed);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
      SetLocalInt(OBJECT_SELF,"ACIDDONE",TRUE);
     }
   }

 else if (nSpell==SPELL_ICE_DAGGER || nSpell==SPELL_ICE_STORM
     || nSpell==SPELL_CONE_OF_COLD || nSpell==SPELL_SHADES_CONE_OF_COLD) //(nSpell==SPELL_RAY_OF_FROST

   {
    if (nCold==TRUE)
     {
      SpeakString(sFail);

      if (nXP > 15)
       SetLocalInt(OBJECT_SELF,"MYXP",nXP-15);
     }

    else if (nCount==5)
     {
      ActivateSelf(oPC,nXP,nCount);
      SetLocalInt(OBJECT_SELF,"COLDDONE",TRUE);

      if (nCountB==3)
       {
        SignalEvent(OBJECT_SELF,EventUserDefined(100));
       }
     }

    else
     {
      SpeakString(sSucceed);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
      SetLocalInt(OBJECT_SELF,"COLDDONE",TRUE);
     }
   }

 else if (nSpell==SPELL_GEDLEES_ELECTRIC_LOOP || nSpell==SPELL_LIGHTNING_BOLT
     || nSpell==SPELL_SCINTILLATING_SPHERE || nSpell==SPELL_BALL_LIGHTNING || nSpell==SPELL_CHAIN_LIGHTNING ||nSpell==SPELL_CALL_LIGHTNING)
     //nSpell==SPELL_ELECTRIC_JOLT
  {
    if (nElec==TRUE)
     {
      SpeakString(sFail);

      if (nXP > 15)
       SetLocalInt(OBJECT_SELF,"MYXP",nXP-15);
     }

    else if (nCount==5)
     {
      ActivateSelf(oPC,nXP,nCount);
      SetLocalInt(OBJECT_SELF,"ELECDONE",TRUE);

      if (nCountB==3)
       {
        SignalEvent(OBJECT_SELF,EventUserDefined(100));
       }
     }

    else
     {
      SpeakString(sSucceed);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
      SetLocalInt(OBJECT_SELF,"ELECDONE",TRUE);
     }
   }

 else if (nSpell==SPELL_BURNING_HANDS || nSpell==SPELL_COMBUST || nSpell==SPELL_FIREBALL || nSpell==SPELL_FLAME_ARROW
     || nSpell==SPELL_WALL_OF_FIRE || nSpell==SPELL_FIREBRAND || nSpell==SPELL_DELAYED_BLAST_FIREBALL
     || nSpell==SPELL_INCENDIARY_CLOUD || nSpell==SPELL_METEOR_SWARM || nSpell==SPELL_FLAME_LASH || nSpell==SPELL_INFERNO
     || nSpell==SPELL_FLAME_STRIKE || nSpell==SPELL_FIRE_STORM || nSpell==SPELL_SHADES_FIREBALL || nSpell==SPELL_SHADES_WALL_OF_FIRE)

  {
    if (nFire==TRUE)
     {
      SpeakString(sFail);

      if (nXP > 15)
       SetLocalInt(OBJECT_SELF,"MYXP",nXP-15);
     }

    else if (nCount==5)
     {
      ActivateSelf(oPC,nXP,nCount);
      SetLocalInt(OBJECT_SELF,"FIREDONE",TRUE);

      if (nCountB==3)
       {
        SignalEvent(OBJECT_SELF,EventUserDefined(100));
       }
     }

    else
     {
      SpeakString(sSucceed);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
      SetLocalInt(OBJECT_SELF,"FIREDONE",TRUE);
     }
   }

 else if (nSpell==SPELL_NEGATIVE_ENERGY_RAY || nSpell==SPELL_NEGATIVE_ENERGY_BURST || nSpell==SPELL_VAMPIRIC_TOUCH
     || nSpell==SPELL_CIRCLE_OF_DEATH || nSpell==SPELL_CIRCLE_OF_DOOM || nSpell==SPELL_SLAY_LIVING
     || nSpell==SPELL_HARM || nSpell==SPELL_INFLICT_LIGHT_WOUNDS || nSpell==SPELL_INFLICT_MODERATE_WOUNDS || nSpell==SPELL_INFLICT_SERIOUS_WOUNDS
     || nSpell==SPELL_INFLICT_CRITICAL_WOUNDS) //nSpell==SPELL_INFLICT_MNOR_WOUNDS
  {
    if (nNeg==TRUE)
     {
      SpeakString(sFail);

      if (nXP > 15)
       SetLocalInt(OBJECT_SELF,"MYXP",nXP-15);
     }

    else if (nCount==5)
     {
      ActivateSelf(oPC,nXP,nCount);
      SetLocalInt(OBJECT_SELF,"NEGDONE",TRUE);

      if (nCountB==3)
       {
        SignalEvent(OBJECT_SELF,EventUserDefined(100));
       }
     }

    else
     {
      SpeakString(sSucceed);
      ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
      SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
      SetLocalInt(OBJECT_SELF,"NEGDONE",TRUE);
     }
   }

 else
  {
   SpeakString(sFail);

   if (nXP > 15)
    SetLocalInt(OBJECT_SELF,"MYXP",nXP-15);
  }
}
