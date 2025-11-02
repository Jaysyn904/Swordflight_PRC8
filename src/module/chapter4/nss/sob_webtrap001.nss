void main()
{
 object oPC=GetEnteringObject();
 effect eWebA=EffectEntangle();
 effect eWebB=EffectVisualEffect(VFX_DUR_WEB);
 effect eWeb=EffectLinkEffects(eWebA,eWebB);
 int nSave=ReflexSave(oPC,28,SAVING_THROW_TYPE_TRAP);

 if (nSave < 1)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eWeb,oPC,RoundsToSeconds(4));
  }
}
