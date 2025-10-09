int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHench=GetObjectByTag("snajagh001");
 int nAsc=GetAssociateType(oHench);

 if (nAsc==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
