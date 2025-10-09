void main()
{
 object oPC=GetEnteringObject();
 effect eWebA=EffectEntangle();
 effect eWebB=EffectVisualEffect(VFX_DUR_WEB);
 effect eWeb=EffectLinkEffects(eWebA,eWebB);
 int nDC=26+d4(); //28
 int nSave=ReflexSave(oPC,nDC,SAVING_THROW_TYPE_TRAP);

 if (nSave < 1)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eWeb,oPC,RoundsToSeconds(4));
  }
}
