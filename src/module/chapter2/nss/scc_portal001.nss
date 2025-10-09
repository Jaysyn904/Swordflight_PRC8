int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oDom=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 string sDom=GetStringLeft(GetTag(oDom),5);

 if (!GetIsObjectValid(oDom))
  return FALSE;

 if (sDom=="shark")
  return TRUE;

 return FALSE;
}
