void main()
{
 object oEnter=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lSpwnA=GetLocation(GetNearestObjectByTag("wp_portair001"));
 location lSpwnB=GetLocation(GetNearestObjectByTag("wp_portair002"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 if (GetIsEnemy(oEnter) && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"airelemz004",lSpwnA,TRUE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
   CreateObject(OBJECT_TYPE_CREATURE,"airelemz004",lSpwnB,TRUE);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
