int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oJalk=GetObjectByTag("jalkesi001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_yuanti");

 if (nQuest != 6)
  return FALSE;

 if (GetAssociateType(oJalk) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
