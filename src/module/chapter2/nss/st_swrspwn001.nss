void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lSpawn=GetLocation(GetNearestObjectByTag("wp_sewerspwn001"));
 effect eSpawn=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_3);

 if (GetIsPC(oPC) && nDone==FALSE)
 {
  CreateObject(OBJECT_TYPE_CREATURE,"hellhound002",lSpawn,TRUE);
  ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpawn,lSpawn);
  SpeakString("As you approach this gate, a hellhound suddenly materializes behind you! You must have triggered some sort of magical defense.");
  SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
 }
}
