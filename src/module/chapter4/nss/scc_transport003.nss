int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oMap=GetItemPossessedBy(oPC,"umap001");
 object oSchnel=GetObjectByTag("schnella001");

 object oZar=GetObjectByTag("zarala001");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oSchnel) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetIsObjectValid(oMap))
  return TRUE;

 return FALSE;
}
