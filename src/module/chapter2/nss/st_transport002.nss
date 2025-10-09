void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 int nCheck=GetLocalInt(OBJECT_SELF,"NOGO");

 if (nCheck==TRUE)
  {
   FloatingTextStringOnCreature("You are traveling in the opposite direction, and will need to deal with whatever lies ahead.",oPC);
  }

 else
  {
   AssignCommand(oTrans,ActionStartConversation(oPC));
  }
}
