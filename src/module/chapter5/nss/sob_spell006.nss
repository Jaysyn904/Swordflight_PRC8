void main()
{
 int nSpell=GetLastSpell();
 object oPC=GetLastSpellCaster();
 object oDoor=OBJECT_SELF;
 int nXP=GetLocalInt(oDoor,"MYXP");
 int nCount=GetLocalInt(oDoor,"SPELLCOUNT")+1;
 string sFail="This spell seems to have no effect. Perhaps you should try something else.";
 string sSucceed="This spell appears to have had some effect on the door.";

 if (!GetLocked(oDoor))
  return;

 if (!GetIsPC(oPC))
  {
   nXP=0;
  }

 if (nSpell==SPELL_MAGIC_MISSILE && nCount==1)
  {
   SpeakString(sSucceed);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_COM_HIT_SONIC),oDoor);
   SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
  }

 else if (nSpell==SPELL_ACID_SPLASH && nCount==2)
  {
   SpeakString(sSucceed);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_COM_HIT_ACID),oDoor);
   SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
  }

 else if (nCount==3)
  {
   if (nSpell==SPELL_RAY_OF_FROST || nSpell==SPELL_ICE_DAGGER)
    {
     SpeakString(sSucceed);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_COM_HIT_FROST),oDoor);
     SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
    }

   else
    {
     SpeakString(sFail);

     if (nXP > 25)
      SetLocalInt(oDoor,"MYXP",nXP-25);
    }
  }

 else if (nSpell==SPELL_ELECTRIC_JOLT && nCount==4)
  {
   SpeakString(sSucceed);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_COM_HIT_ELECTRICAL),oDoor);
   SetLocalInt(OBJECT_SELF,"SPELLCOUNT",nCount);
  }

 else if (nSpell==SPELL_HORIZIKAULS_BOOM && nCount==5)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_COM_HIT_SONIC),oDoor);
   SetLocked(oDoor,FALSE);
   PlaySound("gui_picklockopen");
   SpeakString("The door is unlocked by this spell.");
   GiveXPToCreature(oPC,nXP);
   //SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }

 else
  {
   SpeakString(sFail);

   if (nXP > 25)
    SetLocalInt(oDoor,"MYXP",nXP-25);
  }
}
