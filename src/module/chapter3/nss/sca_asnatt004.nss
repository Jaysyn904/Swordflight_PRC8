void main()
{
 object oPC=GetPCSpeaker();
 object oAsn=GetObjectByTag("assassin003");
 object oEncA=GetObjectByTag("enc_elem201");
 object oEncB=GetObjectByTag("enc_elem207");
 location lSpwnA=GetLocation(GetObjectByTag("wp_assassin003"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_assassin004"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_assassin005"));
 object oDoorA=GetObjectByTag("dr_home027");
 object oDoorB=GetObjectByTag("dr_home028");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 effect eVis=EffectVisualEffect(VFX_FNF_GAS_EXPLOSION_ACID);

 if (nTalk >= 1)
  return;

 AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
 SetLocked(oDoorA,TRUE);
 AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
 SetLocked(oDoorB,TRUE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkblue001",GetLocation(oDoorA),FALSE,"sparkblue103");
 CreateObject(OBJECT_TYPE_PLACEABLE,"sparkblue001",GetLocation(oDoorB),FALSE,"sparkblue104");
 SetEncounterActive(TRUE,oEncA);
 SetEncounterActive(TRUE,oEncB);
 SetImmortal(oAsn,FALSE);
 SetIsTemporaryEnemy(oPC,oAsn);
 SetLocalInt(oAsn,"PCTALK",2);
 SetLocalInt(GetObjectByTag("ar_sewer002"),"ORBSTATUS",1);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnA);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnB);
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eVis,lSpwnC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_hole001",lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze002",lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze002",lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"oozempht001",lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"oozempht001",lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze002",lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze002",lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"oozempht001",lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"oozempht001",lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze004",lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"elemooze002",lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"oozempht001",lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"oozempht001",lSpwnC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
