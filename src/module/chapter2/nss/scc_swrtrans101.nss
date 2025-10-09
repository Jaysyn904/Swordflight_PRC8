int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SWRHIDEOUTAREA");

 if (sTag=="sewerhideout001")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"rajarnote001")))
  return TRUE;

 return FALSE;
}
