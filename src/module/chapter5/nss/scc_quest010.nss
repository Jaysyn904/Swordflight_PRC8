int StartingConditional()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 int nGold=GetGold(oPC);

 //if (fQuest < 2.2)
  //return FALSE;

 if (nGold < 750000)
  return FALSE;

 return TRUE;
}
