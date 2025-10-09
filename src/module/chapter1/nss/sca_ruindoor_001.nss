void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 effect eFear=ExtraordinaryEffect(EffectFrightened());
 effect eVis=ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_MIND_AFFECTING_FEAR));

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFear,oZar,45.0);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oZar,45.0);
 AssignCommand(oZar,ActionMoveAwayFromObject(oPC,TRUE,8.0));
}
