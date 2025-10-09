int StartingConditional()
{
 object oPC=GetPCSpeaker();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 //object oStone=GetItemPossessedBy(OBJECT_SELF,"gobrecall001");

 if (nTalk > 1)
  return FALSE;

 //if (GetIsObjectValid(oStone))
  //return FALSE;

 if (fQuest==1.9)
  return TRUE;

 return FALSE;
}
