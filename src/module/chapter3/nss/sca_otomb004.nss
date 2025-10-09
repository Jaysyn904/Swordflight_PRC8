void main()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oPC=GetPCSpeaker();
 effect eVis=EffectVisualEffect(VFX_IMP_REDUCE_ABILITY_SCORE);
 effect eCurse=EffectCurse(2, 2, 0, 0, 0, 0);
 int nDamage=GetCurrentHitPoints(oPC)-d6(2);
 eCurse=SupernaturalEffect(eCurse);

 if (nDamage < 1)
  nDamage=1;

 effect eBlastA=EffectDamage(nDamage,DAMAGE_TYPE_DIVINE);
 effect eBlastB=EffectVisualEffect(VFX_IMP_HARM);
 effect eBlast=EffectLinkEffects(eBlastB,eBlastA);

 if (nTalk==2)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCurse,oPC);
   DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlast,oPC));
  }
}
