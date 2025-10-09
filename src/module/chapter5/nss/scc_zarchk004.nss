int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 float fDist=GetDistanceBetween(oPC,oZar);

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (fDist > 10.0)
  return FALSE;

 return TRUE;
}
