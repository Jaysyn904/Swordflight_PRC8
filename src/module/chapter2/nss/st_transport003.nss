void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 int nCheck=GetLocalInt(GetModule(),"WILDQUEST");

 if (nCheck < 3)
  {
   FloatingTextStringOnCreature("You should resolve matters here before continuing your travels.",oPC);
  }

 else
  {
   AssignCommand(oTrans,ActionStartConversation(oPC));
  }
}
