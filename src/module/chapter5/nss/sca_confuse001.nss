void main()
{
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_CONFUSION_S);
 effect eConfuse=EffectConfused();
 effect eMind=EffectVisualEffect(VFX_DUR_MIND_AFFECTING_DISABLED);
 effect eDur=EffectVisualEffect(VFX_DUR_CESSATE_NEGATIVE);
 effect eLink=EffectLinkEffects(eMind, eConfuse);
 eLink=EffectLinkEffects(eLink, eDur);
 float fDuration=15.0;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eLink,oPC,fDuration);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
}
