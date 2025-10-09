void main()
{
 object oMal=GetObjectByTag("malathar001");
 object oCoffin=GetObjectByTag("ruincoffin501");
 location lMal=GetLocation(oMal);
 location lCoffin=GetLocation(oCoffin);
 effect eJump=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lMal);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eJump,lCoffin);
 SetPlotFlag(oMal,FALSE);
 SetPlotFlag(oCoffin,FALSE);
 DestroyObject(oMal);
 DestroyObject(oCoffin);
}
