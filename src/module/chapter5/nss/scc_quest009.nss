int StartingConditional()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 int nGold=GetGold(oPC);
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (fQuest < 2.2)
  return FALSE;

 if (nGold < nPrice)
  return FALSE;

 return TRUE;
}
