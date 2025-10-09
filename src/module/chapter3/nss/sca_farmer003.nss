void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oJump=GetObjectByTag("wp_cow101");
 object oZar=GetObjectByTag("zarala001");
 object oArea=GetArea(oSelf);
 int nXP=GetJournalQuestExperience("j_orcraid");

 SetLocalInt(oArea,"COWFOUND",2);
 GiveXPToCreature(oPC,nXP/4);
 AssignCommand(oPC,JumpToObject(oJump));
 AssignCommand(oSelf,JumpToObject(oJump));

 if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  AssignCommand(oZar,JumpToObject(oJump));
}
