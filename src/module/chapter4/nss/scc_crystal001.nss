int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"arcring001");
 string sName=GetName(oRing);
 string sID=GetStringLeft(sName,4);

 if (sID=="Bard")
  return FALSE;

 return TRUE;
}
