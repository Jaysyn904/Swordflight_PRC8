void main()
{
 object oPC=GetClickingObject();
 string sTrans=GetLocalString(OBJECT_SELF,"MYCONV");
 object oTrans=GetNearestObjectByTag(sTrans);
 object oKrzb=GetObjectByTag("korzob001");

 if (GetAssociateType(oKrzb)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKrzb,SpeakString("I doubt I would be welcome in a camp of humans."));
   FloatingTextStringOnCreature("It would not be wise to take Korzob with you there.",oPC);
  }

 else if (GetTag(OBJECT_SELF)=="tg_northcamp002")
  ExecuteScript("nw_g0_transition",OBJECT_SELF);

 else
  AssignCommand(oTrans,ActionStartConversation(oPC));
}
