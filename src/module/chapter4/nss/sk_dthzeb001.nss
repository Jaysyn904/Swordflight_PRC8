//Spawn creature upon death
void main()
{
 effect eVis=EffectVisualEffect(VFX_IMP_POLYMORPH);
 location lSpawn = GetLocation(OBJECT_SELF);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
 CreateObject(OBJECT_TYPE_CREATURE,"zeblip002",lSpawn);
 SpeakString("The mind-controlled gnome falls, only to rise again as an undead!");
 //ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
