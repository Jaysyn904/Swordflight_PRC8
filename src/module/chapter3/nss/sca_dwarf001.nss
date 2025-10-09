void main()
{
 object oPC=GetPCSpeaker();
 object oFoe=GetObjectByTag("dwarfmummy001");
 object oDoorA=GetObjectByTag("dr_dhalle010");
 object oDoorB=GetObjectByTag("dr_dhalle011");
 location lSpwnA=GetLocation(GetObjectByTag("wp_dwarfchest002"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_dwarfchest004"));

 SetPlotFlag(oFoe,FALSE);
 SetLocked(oDoorA,FALSE);
 SetLocked(oDoorB,FALSE);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest004",lSpwnA);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_treaschest005",lSpwnB);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(GetModule(),"DWARFFACTION",1);
 DelayCommand(0.5,AdjustReputation(oPC,oFoe,-100));
}
