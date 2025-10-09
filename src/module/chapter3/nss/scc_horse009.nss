int StartingConditional()
{
 int nHorse=GetLocalInt(OBJECT_SELF,"ACTIVEHORSE");
 object oHorseA=GetObjectByTag("horsemount108");
 object oHorseB=GetObjectByTag("horsemount109");
 string sAreaA=GetTag(GetArea(oHorseA));
 string sAreaB=GetTag(GetArea(oHorseB));

 if (nHorse==FALSE)
  return FALSE;

 if (GetIsDead(oHorseA))
  return FALSE;

 if (GetIsDead(oHorseB))
  return FALSE;

 if (sAreaA != "ar_thorl001")
  return FALSE;

 if (sAreaB != "ar_thorl001")
  return FALSE;

 return TRUE;
}
