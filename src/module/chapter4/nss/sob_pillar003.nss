void main()
{
 object oPC=GetLastUsedBy();
 int nCount=GetLocalInt(OBJECT_SELF,"USECOUNT")+1;
 effect eFreeA=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_KNOCKDOWN));
 effect eFreeB=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_PARALYSIS));
 effect eFreeC=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_ENTANGLE));
 effect eFreeD=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_SLOW));
 effect eFreeE=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_MOVEMENT_SPEED_DECREASE));
 effect eVis=EffectVisualEffect(VFX_DUR_FREEDOM_OF_MOVEMENT);
 effect eDur=EffectVisualEffect(VFX_DUR_CESSATE_POSITIVE);
 int nXP=60/nCount;

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nCount < 4)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFreeA,oPC,5400.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFreeB,oPC,5400.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFreeC,oPC,5400.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFreeD,oPC,5400.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFreeE,oPC,5400.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oPC,5400.0);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDur,oPC,5400.0);
   SpeakString("Operating the Lever infuses you with magic temporarily providing Freedom of Movement and Immunity to Knockdown.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"USECOUNT",nCount);
  }

 else
  {
   SpeakString("Operating the Lever does nothing. It seems you have exhausted the charge of arcane energy it contained.");
  }

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
