int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sTag);
 object oArea=GetArea(OBJECT_SELF);
 string sID=GetStringRight(GetTag(OBJECT_SELF),1);
 int nID=StringToInt(sID);
 int nRnd=GetLocalInt(oArea,"RANDOMID");

 if (!GetIsObjectValid(oItem))
  return FALSE;

 if (nID==nRnd)
  return TRUE;

 return FALSE;
}
