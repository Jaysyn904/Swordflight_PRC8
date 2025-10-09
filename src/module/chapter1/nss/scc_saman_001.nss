int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHench=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC);

 if (oHench != OBJECT_INVALID)
   return TRUE;

 return FALSE;
}
