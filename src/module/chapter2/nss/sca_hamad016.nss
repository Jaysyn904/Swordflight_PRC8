void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 object oKalad=GetObjectByTag("kalad001");
 object oAide=GetObjectByTag("aide101");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");

 SetLocalInt(oMod,"SWAMPQUEST",2);

 if (GetIsObjectValid(oKalad) && !GetIsDead(oKalad))
  DestroyObject(oKalad);

 if (GetIsObjectValid(oAide) && !GetIsDead(oAide))
  DestroyObject(oAide);

 if (nKhach==1)
   SetLocalInt(oAgent,"REPORT",FALSE);
}
