void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oTrans=GetNearestObjectByTag("pl_transport002");

 if (GetIsInCombat(oPC))
  SpeakString("You need to resolve combat here before departing.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else if (GetLocalInt(oTrans,"PCTALK") < 1)
  AssignCommand(oTrans,ActionStartConversation(oPC));

 else
  {
   //SetTime(GetTimeHour()+4,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
