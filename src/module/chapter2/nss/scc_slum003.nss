int StartingConditional()
{
 object oRubbleA=GetObjectByTag("pl_slumrubble601");
 object oRubbleB=GetObjectByTag("pl_slumrubble602");

 if (GetIsObjectValid(oRubbleA))
  return TRUE;

 if (GetIsObjectValid(oRubbleB))
  return TRUE;

 return FALSE;
}
