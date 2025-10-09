void main()
{
 object oPC=GetLastOpenedBy();
 object oDoorA=GetObjectByTag("dr_sewerexit102");
 object oDoorB=GetObjectByTag("dr_serkhad101");
 object oSpawn=GetObjectByTag("wp_serkgrd001");
 object oCarpet=GetObjectByTag("serkcarpet001");
 object oArea=GetArea(OBJECT_SELF);

 SetLocalInt(oArea,"VAULTENTER",1);
 SetLocalInt(oCarpet,"PCTALK",1);
 CreateObject(OBJECT_TYPE_CREATURE,"guard301",GetLocation(oSpawn));
 AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
 AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
 SetLocked(oDoorA,TRUE);
 SetLocked(oDoorB,TRUE);
 FloatingTextStringOnCreature("This door will automatically close and relock in one minute.",oPC);
 DelayCommand(15.0,ExecuteScript("s_autolock001",OBJECT_SELF));
}
