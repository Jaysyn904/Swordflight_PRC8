int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oScroll=GetItemPossessedBy(oZar,"NW_IT_SPARSCR112");
 object oWand=GetItemPossessedBy(oZar,"NW_WMGWN002");

 if (GetIsObjectValid(oScroll))
  return TRUE;

 if (GetIsObjectValid(oWand))
  return TRUE;

 return FALSE;
}
