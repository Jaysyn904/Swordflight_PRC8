int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oMap=GetItemPossessedBy(oPC,"swampmap001");
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest != 2)
  return FALSE;

 if (GetIsObjectValid(oMap))
  return FALSE;

 return TRUE;
}
