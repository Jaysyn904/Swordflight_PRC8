//Check if PC has a pixie familiar
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 int nType=GetFamiliarCreatureType(oPC);

 //if (!GetIsObjectValid(oFamiliar))
  //return FALSE;

 if (nType==FAMILIAR_CREATURE_TYPE_PIXIE)
  return TRUE;

 return FALSE;
}
