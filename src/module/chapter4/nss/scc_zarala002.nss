int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oScrollA=GetItemPossessedBy(oZar,"NW_IT_SPARSCR202"); //Melf's Acid Arrow
 object oScrollB=GetItemPossessedBy(oZar,"X2_IT_SPARSCR301"); //Mestil's Acid Breath
 object oScrollC=GetItemPossessedBy(oZar,"NW_IT_SPARSCR502"); //Cloudkill
 object oScrollD=GetItemPossessedBy(oZar,"NW_IT_SPARSCR603"); //Acid Fog
 object oRod=GetItemPossessedBy(oZar,"acidrod001"); //Rod of Acid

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
