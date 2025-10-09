//Check if PC has an animal companion present and if companion is capable of flight
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 int nType=GetAnimalCompanionCreatureType(oPC);

 if (!GetIsObjectValid(oAnimal))
  return FALSE;

 if (nType==ANIMAL_COMPANION_CREATURE_TYPE_HAWK)
  return TRUE;

 return FALSE;
}
