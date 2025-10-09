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
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_GATE);

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSpwnA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"cornugon00"+IntToString(d2()),lSpwnA,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lSpwnB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"cornugon00"+IntToString(d2()),lSpwnB,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"cornugon001",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSpwnC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lSpwnC,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnD);
 CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lSpwnD,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"cornugon00"+IntToString(d2()),lSpwnD,TRUE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnE);
 CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSpwnE,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"cornugon00"+IntToString(d2()),lSpwnE,TRUE);

 if (d10() < 9)
  CreateObject(OBJECT_TYPE_CREATURE,"cornugon002",lSpwnC,TRUE);

 else
  CreateObject(OBJECT_TYPE_CREATURE,"pitfiend001",lSpwnC,TRUE);

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"SUMMONCOUNT",nCount+1);
}
