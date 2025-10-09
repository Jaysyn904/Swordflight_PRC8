int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBugle=GetLocalInt(OBJECT_SELF,"BUGLERESPOND");
 object oBugle=GetItemPossessedBy(oPC,"henchbugle001");

 if (!GetIsObjectValid(oBugle))
  return FALSE;

 if (nBugle==TRUE)
  return TRUE;

 return FALSE;
}
