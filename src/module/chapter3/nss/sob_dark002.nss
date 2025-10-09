void main()
{
 int nUser=GetUserDefinedEventNumber();
 effect eDark=ExtraordinaryEffect(EffectAreaOfEffect(AOE_PER_DARKNESS,"ss_dark004","ss_dark003","ss_dark002"));
 effect eInvis=EffectVisualEffect(VFX_DUR_CUTSCENE_INVISIBILITY);

 if (nUser==100)
  {
   ApplyEffectAtLocation(DURATION_TYPE_PERMANENT,eDark,GetLocation(OBJECT_SELF));
   ApplyEffectToObject(DURATION_TYPE_PERMANENT,eInvis,OBJECT_SELF);
  }
}
