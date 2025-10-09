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
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_CELESTIAL);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"archon003",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"archon002",lSpwnA,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"archon00"+IntToString(d3()+1),lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"archon00"+IntToString(d3()+1),lSpwnB,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"archon003",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"archon003",lSpwnC,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnD);
 CreateObject(OBJECT_TYPE_CREATURE,"archon00"+IntToString(d3()+1),lSpwnD,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"archon00"+IntToString(d3()+1),lSpwnD,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnE);
 CreateObject(OBJECT_TYPE_CREATURE,"archon003",lSpwnE,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"archon002",lSpwnE,TRUE);

 if (d10() < 9)
  CreateObject(OBJECT_TYPE_CREATURE,"archon004",lSpwnC,TRUE);

 else
  CreateObject(OBJECT_TYPE_CREATURE,"deva001",lSpwnC,TRUE);

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"SUMMONCOUNT",nCount+1);
}
