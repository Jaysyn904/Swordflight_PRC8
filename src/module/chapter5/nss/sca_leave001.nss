void main()
{
 string sName=GetName(OBJECT_SELF);
 location lSelf=GetLocation(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);

 SpeakString(sName+" teleports away.");
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSelf);
 DestroyObject(OBJECT_SELF,0.5);
}
