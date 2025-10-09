void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 object oCirc=GetNearestObjectByTag("pl_arccircle001");
 location lCirc=GetLocation(oCirc);
 float fDist=GetDistanceBetween(oPC,OBJECT_SELF);
 int nCount=GetLocalInt(OBJECT_SELF,"SUMMONCOUNT");
 int nStatus=GetLocalInt(OBJECT_SELF,"READY");
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_2);
 object oAreaA=GetArea(OBJECT_SELF);
 object oAreaB=GetArea(oPC);

 if (oAreaA != oAreaB)
  return;

 if (nCount > 20)
  return;

 else if (fDist > 32.00)
  return;

 else if (nStatus < 5)
  SetLocalInt(OBJECT_SELF,"READY",nStatus+1);

 else
  {
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lCirc);
   CreateObject(OBJECT_TYPE_CREATURE,"beardire003",lCirc,TRUE);
   SetLocalInt(OBJECT_SELF,"SUMMONCOUNT",nCount+1);
   SetLocalInt(OBJECT_SELF,"READY",0);
  }
}
