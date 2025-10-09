void main()
{
 object oPC=GetPCSpeaker();
 int nOpen=GetLocalInt(GetModule(),"SLUMAREA");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");

 if (nOpen <= 0)
  {
   SetLocalInt(GetModule(),"SLUMAREA",1);
   SendMessageToPC(oPC,"You now have access to the Slums area.");
  }

 if (nKhach==1)
  {
   SetLocalInt(oAgent,"REPORT",FALSE);
  }

 GiveGoldToCreature(oPC,500);
}
