void main()
{
 object oPC=GetPCSpeaker();
 object oHam=GetObjectByTag("hamad001");
 object oZar=GetObjectByTag("zarala001");
 location lJumpA=GetLocation(GetObjectByTag("hamfinalpt001"));
 location lJumpB=GetLocation(GetObjectByTag("zarfinalpt001"));
 location lPointA=GetLocation(GetObjectByTag("ruincutway001"));
 location lPointB=GetLocation(GetObjectByTag("ruincutway002"));
 object oFam=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oDom=GetAssociate(ASSOCIATE_TYPE_DOMINATED,oPC);
 //object oHench=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC);
 location lAssociate=GetLocation(GetObjectByTag("associatecutpt002"));

 SetModuleXPScale(4);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 AssignCommand(OBJECT_SELF,ActionMoveToLocation(lPointA));
 AssignCommand(oZar,ActionMoveToLocation(lPointB));
 DelayCommand(15.0,AssignCommand(oHam,JumpToLocation(lJumpA)));
 DelayCommand(15.0,AssignCommand(oZar,JumpToLocation(lJumpB)));

 if (GetIsObjectValid(oFam))
  {
   AssignCommand(oFam,JumpToLocation(lAssociate));
  }

  if (GetIsObjectValid(oAnimal))
  {
   AssignCommand(oAnimal,JumpToLocation(lAssociate));
  }

  if (GetIsObjectValid(oSummon))
  {
   AssignCommand(oSummon,JumpToLocation(lAssociate));
  }

  if (GetIsObjectValid(oDom))
  {
   AssignCommand(oDom,JumpToLocation(lAssociate));
  }

  /*if (GetIsObjectValid(oHench) && GetTag(oHench) != "zarala001")
  {
   AssignCommand(oDom,JumpToLocation(lAssociate));
  }*/
}
