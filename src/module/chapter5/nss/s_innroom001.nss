void main()
{
 object oPC=GetFirstPC();
 object oJumpA=GetObjectByTag("wp_innport001");
 object oJumpB=GetObjectByTag("wp_innport002");
 int nRest=GetLocalInt(GetModule(),"RESTYES");
 string sArea=GetTag(GetArea(oPC));
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oChel=GetObjectByTag("chelys001");
 object oKorz=GetObjectByTag("korzob001");
 object oBren=GetObjectByTag("broadfoot002");

 if (nRest==TRUE && sArea=="ar_nashkel005")
  {
   AssignCommand(oPC,JumpToObject(oJumpA));

   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oZar,JumpToObject(oJumpA));

   if (GetAssociateType(oGar)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oGar,JumpToObject(oJumpA));

   if (GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oChel,JumpToObject(oJumpA));

   if (GetAssociateType(oKorz)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oKorz,JumpToObject(oJumpA));

   if (GetAssociateType(oBren)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oBren,JumpToObject(oJumpA));
  }

 else if (nRest==TRUE && sArea=="ar_candlekeep004")
  {
   AssignCommand(oPC,JumpToObject(oJumpB));

   if (GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oZar,JumpToObject(oJumpB));

   if (GetAssociateType(oGar)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oGar,JumpToObject(oJumpB));

   if (GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oGar,JumpToObject(oJumpB));

   if (GetAssociateType(oKorz)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oGar,JumpToObject(oJumpB));

   if (GetAssociateType(oBren)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oGar,JumpToObject(oJumpB));
  }

 SetLocked(OBJECT_SELF,TRUE);
 ActionCloseDoor(OBJECT_SELF);
}
