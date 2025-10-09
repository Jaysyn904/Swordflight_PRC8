int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oWand=GetItemPossessedBy(oZar,"NW_WMGWN006"); //Wand of Negative Energy
 object oScrollA=GetItemPossessedBy(oZar,"nw_it_sparscr113"); //Negative Energy Ray
 object oScrollB=GetItemPossessedBy(oZar,"nw_it_sparscr315"); //Negative Energy Burst
 object oScrollC=GetItemPossessedBy(oZar,"NW_IT_SPARSCR311"); //Vampiric Touch

 if (GetIsObjectValid(oWand))
  return TRUE;

 if (GetIsObjectValid(oScrollA))
  return TRUE;

 if (GetIsObjectValid(oScrollB))
  return TRUE;

 if (GetIsObjectValid(oScrollC))
  return TRUE;

 return FALSE;
}
