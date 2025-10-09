void main()
{
 object oPC=GetPCSpeaker();
 location lPC=GetLocation(oPC);
 effect eVis=EffectVisualEffect(VFX_FNF_SUMMON_MONSTER_1);
 location lSummonA=GetLocation(GetObjectByTag("wp_mfcamp001"));
 location lSummonB=GetLocation(GetObjectByTag("wp_mfcamp002"));
 location lSummonC=GetLocation(GetObjectByTag("wp_mfcamp003"));
 location lSummonD=GetLocation(GetObjectByTag("wp_mfcamp004"));
 location lSummonE=GetLocation(GetObjectByTag("wp_mfcamp005"));
 location lSummonF=GetLocation(GetObjectByTag("wp_mfcamp006"));
 location lSummonG=GetLocation(GetObjectByTag("wp_mfcamp007"));
 location lSummonH=GetLocation(GetObjectByTag("wp_mfcamp008"));
 location lSummonI=GetLocation(GetObjectByTag("wp_mfcamp009"));
 location lSummonJ=GetLocation(GetObjectByTag("wp_mfcamp010"));

 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonB);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonC);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonD);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonE);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonF);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonG);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonH);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonI);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSummonJ);
 CreateObject(OBJECT_TYPE_CREATURE,"erinyes001",lSummonA,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"halffiend001",lSummonB,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSummonC,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lSummonD,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"erinyes001",lSummonE,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"halffiend003",lSummonF,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"imp001",lSummonG,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"hellhound003",lSummonH,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"halffiend005",lSummonI,TRUE);
 CreateObject(OBJECT_TYPE_CREATURE,"halffiend001",lSummonJ,TRUE);
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
