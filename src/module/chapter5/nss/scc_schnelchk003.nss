int StartingConditional()
{
 object oSchnel=GetObjectByTag("schnella001");
 object oScrollA=GetItemPossessedBy(oSchnel,"NW_IT_SPARSCR202"); //Melf's Acid Arrow
 object oScrollB=GetItemPossessedBy(oSchnel,"X2_IT_SPARSCR301"); //Mestil's Acid Breath
 object oScrollC=GetItemPossessedBy(oSchnel,"NW_IT_SPARSCR502"); //Cloudkill
 object oScrollD=GetItemPossessedBy(oSchnel,"NW_IT_SPARSCR603"); //Acid Fog
 object oRod=GetItemPossessedBy(oSchnel,"acidrod001"); //Rod of Acid

 if (GetIsObjectValid(oScrollA))
  return TRUE;

 if (GetIsObjectValid(oScrollB))
  return TRUE;

 if (GetIsObjectValid(oScrollC))
  return TRUE;

 if (GetIsObjectValid(oScrollD))
  return TRUE;

 if (GetIsObjectValid(oRod))
  return TRUE;

 return FALSE;
}
