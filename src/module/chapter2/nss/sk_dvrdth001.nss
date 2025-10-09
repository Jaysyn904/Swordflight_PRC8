//Spawn Intellect Devourer upon death
void main()
{
 effect eVis=EffectVisualEffect(VFX_IMP_POLYMORPH);
 location lSpawn = GetLocation(OBJECT_SELF);
 object oKob=GetNearestObjectByTag("kobold801");

 SetLocalInt(oKob,"PCTALK",1);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,OBJECT_SELF);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer001",lSpawn);
 SpeakString("An intellect devourer tears free of this body as it falls!");
 
	ExecuteScript("prc_npc_death", OBJECT_SELF);
	ExecuteScript("prc_pwondeath", OBJECT_SELF);
}
