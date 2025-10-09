void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");
 object oDoor=GetObjectByTag("dr_catcave009");
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);

 AssignCommand(oZar,JumpToObject(oPC));
 AssignCommand(oDoor,ActionCloseDoor(oDoor));
 SetLocked(oDoor,TRUE);

  if (oAnimal != OBJECT_INVALID)
      {
       AssignCommand(oAnimal, JumpToObject(oPC));
      }

  if (oFamiliar != OBJECT_INVALID)
      {
       AssignCommand(oFamiliar, JumpToObject(oPC));
      }

  if (oSummoned != OBJECT_INVALID)
      {
       AssignCommand(oSummoned, JumpToObject(oPC));
      }

  if (oDominated != OBJECT_INVALID)
      {
       AssignCommand(oDominated, JumpToObject(oPC));
      }
}
