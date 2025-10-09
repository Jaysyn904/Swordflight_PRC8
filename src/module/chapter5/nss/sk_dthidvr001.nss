//Spawn Intellect Devourer upon death
void main()
{
 effect eVis=EffectVisualEffect(VFX_IMP_POLYMORPH);
 location lSpawn = GetLocation(OBJECT_SELF);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer001",lSpawn);
 SpeakString("An intellect devourer tears free of this body as it falls!");
 ExecuteScript("nw_c2_default7", OBJECT_SELF);
}
