void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_tyrt009");
 object oNote=GetObjectByTag("wp_tyrnote001");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");

 SetMapPinEnabled(oNote,1);
 SetLocked(oDoor,FALSE);

 if (nKhach==1)
  {
   SetLocalInt(oAgent,"REPORT",FALSE);
  }
}
