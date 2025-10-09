void main()
{
 object oPC=GetPCSpeaker();
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oJump=GetObjectByTag("wp_dumppt001");
 int nKhach=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 object oAgent=GetObjectByTag("khachagent001");

 if (nKhach==1)
  {
   SetLocalInt(oAgent,"REPORT",FALSE);
  }

 AssignCommand(oTalu,JumpToObject(oJump));
 AssignCommand(oSnaj,JumpToObject(oJump));
 SetLocalInt(GetModule(),"GATEAREA",TRUE);
 SendMessageToPC(oPC,"You now have access to the City Gates area.");
 AddJournalQuestEntry("j_evilarmy",1,oPC);
}
