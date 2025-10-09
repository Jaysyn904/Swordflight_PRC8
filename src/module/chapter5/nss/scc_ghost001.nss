int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sTag);
 int nQuest=GetLocalInt(OBJECT_SELF,"NW_JOURNAL_ENTRYj_ghostread");

 if (nQuest > 3)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
