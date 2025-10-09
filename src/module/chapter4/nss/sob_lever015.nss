//1:Cold 2:Acid 3:Fire 4:Electric CAFE
void main()
{
 object oPC=GetLastUsedBy();
 object oDoor=GetObjectByTag("dr_udarke011");
 int nID=StringToInt(GetStringRight(GetTag(OBJECT_SELF),1));
 int nSet=GetLocalInt(OBJECT_SELF,"SETTOGO");
 int nLock=GetLocalInt(oDoor,"LOCK")+1;
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 int nRnd=Random(5)+1;
 effect eHitA=EffectDamage(nRnd,DAMAGE_TYPE_FIRE);
 effect eHitB=EffectDamage(nRnd,DAMAGE_TYPE_ACID);
 effect eHitC=EffectDamage(nRnd,DAMAGE_TYPE_COLD);
 effect eHitD=EffectDamage(nRnd,DAMAGE_TYPE_ELECTRICAL);
 effect eVisA=EffectVisualEffect(VFX_IMP_FLAME_S);
 effect eVisB=EffectVisualEffect(VFX_IMP_ACID_S);
 effect eVisC=EffectVisualEffect(VFX_IMP_FROST_S);
 effect eVisD=EffectVisualEffect(VFX_IMP_LIGHTNING_S);
 effect eBeamA=EffectBeam(VFX_BEAM_FIRE_W,OBJECT_SELF,BODY_NODE_CHEST);
 effect eBeamB=EffectBeam(VFX_BEAM_DISINTEGRATE,OBJECT_SELF,BODY_NODE_CHEST);
 effect eBeamC=EffectBeam(VFX_BEAM_COLD,OBJECT_SELF,BODY_NODE_CHEST);
 effect eBeamD=EffectBeam(VFX_BEAM_LIGHTNING,OBJECT_SELF,BODY_NODE_CHEST);

 if (nSet==2)
  {
   SpeakString("This lever has already made its contribution to unlocking the door. There is nothing more to do be done with it.");
  }

 else if (nSet==1)
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

   if (nLock==4)
    {
     SetLocked(oDoor,FALSE);
     DelayCommand(0.5,PlaySound("gui_picklockopen"));
     DelayCommand(0.5,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
     SpeakString("You have unlocked this door!");
     GiveXPToCreature(oPC,250);
    }

   else
    {
     SpeakString("You hear gears moving beneath you. You have made progress in unlocking the door.");
     GiveXPToCreature(oPC,25);
    }

   SetLocalInt(oDoor,"LOCK",nLock);
   SetLocalInt(OBJECT_SELF,"SETTOGO",2);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }

 else
  {
   if (nID==1)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitC,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisC,oPC);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamC,oPC,1.0);
     SpeakString("The lever shoots a freezing cold beam at you when you attempt to use it! Clearly some condition must be met before it will work properly.");
    }

   else if (nID==2)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitB,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamB,oPC,1.0);
     SpeakString("The lever shoots acid at you when you attempt to use it! Clearly some condition must be met before it will work properly.");
    }

   else if (nID==3)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitA,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamA,oPC,1.0);
     SpeakString("The lever shoots fire at you when you attempt to use it! Clearly some condition must be met before it will work properly.");
    }

   else if (nID==4)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHitD,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisD,oPC);
     ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeamD,oPC,1.0);
     SpeakString("The lever shoots an electrical bolt at you when you attempt to use it! Clearly some condition must be met before it will work properly.");
    }
  }
}
