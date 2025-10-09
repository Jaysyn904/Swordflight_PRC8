void main()
{
 object oPC=GetFirstPC();
 object oJump=GetObjectByTag("wp_blinkport202");
 int nRest=GetLocalInt(GetModule(),"RESTYES");
 string sArea=GetTag(GetArea(oPC));

 if (nRest==TRUE && sArea=="krakeninn002")
  {
   AssignCommand(oPC,JumpToObject(oJump));
  }

 else if (nRest==TRUE && sArea=="ddinn002")
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ddinnjump001")));
  }

 SetLocked(OBJECT_SELF,TRUE);
 ActionCloseDoor(OBJECT_SELF);
}
