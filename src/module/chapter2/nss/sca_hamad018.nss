void main()
{
 object oPC=GetPCSpeaker();
 object oZarA=GetObjectByTag("zarala001");
 object oZarB=GetObjectByTag("zarala002");
 object oJal=GetObjectByTag("jalar001");
 object oDoorA=GetObjectByTag("dr_zekar001");
 object oDoorB=GetObjectByTag("dr_zekar002");
 location lJump=GetLocation(GetObjectByTag("wp_zarpt001"));
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");
 object oNote=GetItemPossessedBy(oPC,"cfirenote001");

 if (GetIsObjectValid(oNote))
  DestroyObject(oNote);

 SetLocalInt(oJal,"PCTALK",4);
 DestroyObject(oZarB);
 AssignCommand(oZarA,JumpToLocation(lJump));
 AssignCommand(oDoorA,ActionCloseDoor(oDoorA));
 AssignCommand(oDoorB,ActionCloseDoor(oDoorB));
 SetLocked(oDoorA,TRUE);
 SetLocked(oDoorB,TRUE);
 SetLocalInt(oDoorA,"PCTALK",1);
 SetLocalInt(GetModule(),"MAINQUEST",4);

 if (nKhach==1)
  {
   SetLocalInt(oAgent,"PCTALK",5);
  }
}
