int StartingConditional()
{
 object oPC=GetPCSpeaker();
 //int nBat=GetLocalInt(GetModule(),"BATCOUNT");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bat");

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
