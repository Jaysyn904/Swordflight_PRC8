void main()
{
 object oPC=GetPCSpeaker();
 object oTrig=GetObjectByTag("tg_orcburn001");
 object oFireA=GetObjectByTag("wp_orcburn001");
 object oFireB=GetObjectByTag("wp_orcburn002");

 AssignCommand(oPC,ActionInteractObject(OBJECT_SELF));
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_flamelarge",GetLocation(oFireA));  //CreateObject(OBJECT_TYPE_PLACEABLE,"plc_flamemedium",lSelf);
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_flamelarge",GetLocation(oFireB));
 AssignCommand(oPC,PlaySound("al_na_firelarge1"));
 SetLocalInt(oTrig,"FIRESET",TRUE);
 SendMessageToPC(oPC,"You have disrupted the orcish supply lines.");
 GiveXPToCreature(oPC,100);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetUseableFlag(OBJECT_SELF,FALSE);
}
