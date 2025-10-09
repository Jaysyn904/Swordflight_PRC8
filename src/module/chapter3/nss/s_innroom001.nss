void main()
{
 object oPC=GetFirstPC();
 object oJump=GetObjectByTag("wp_innport001");
 int nRest=GetLocalInt(GetModule(),"RESTYES");
 string sArea=GetTag(GetArea(oPC));
 object oZar=GetObjectByTag("zarala001");

 if (nRest==TRUE && sArea=="ar_wrinn002")
  {
   AssignCommand(oPC,JumpToObject(oJump));

   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oZar,JumpToObject(oJump));
  }

 SetLocked(OBJECT_SELF,TRUE);
 ActionCloseDoor(OBJECT_SELF);
}
