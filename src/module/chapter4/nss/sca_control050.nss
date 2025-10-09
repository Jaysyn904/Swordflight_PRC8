void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"SUMMONCOUNT");
 int nReward=15-nCount;
 location lSpwnA=GetLocation(GetNearestObjectByTag("wp_mfspwn001"));
 location lSpwnB=GetLocation(GetNearestObjectByTag("wp_mfspwn002"));
 location lSpwnC=GetLocation(GetNearestObjectByTag("wp_mfspwn003"));
 location lSpwnD=GetLocation(GetNearestObjectByTag("wp_mfspwn004"));
 location lSpwnE=GetLocation(GetNearestObjectByTag("wp_mfspwn005"));
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer001",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer002",lSpwnA,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer001",lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer002",lSpwnB,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer003",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer003",lSpwnC,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnD);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer001",lSpwnD,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer002",lSpwnD,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnE);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer001",lSpwnE,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"devourer002",lSpwnE,TRUE);

 if (d2() > 1)
  CreateObject(OBJECT_TYPE_CREATURE,"devourer00"+IntToString(d3()),lSpwnA,TRUE);

 if (d2() > 1)
  CreateObject(OBJECT_TYPE_CREATURE,"devourer00"+IntToString(d3()),lSpwnB,TRUE);

 if (d2() > 1)
  CreateObject(OBJECT_TYPE_CREATURE,"devourer00"+IntToString(d3()),lSpwnD,TRUE);

 if (d2() > 1)
  CreateObject(OBJECT_TYPE_CREATURE,"devourer00"+IntToString(d3()),lSpwnE,TRUE);

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"SUMMONCOUNT",nCount+1);
}
