void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oGund=GetObjectByTag("gund001");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 /*if (GetIsInCombat(oPC))
  SpeakString("You need to resolve combat here before departing.");*/

 if (fQuest < 1.4)
  SpeakString("You should talk to the Harpers before proceeding further.");

 /*else if (fQuest==1.4 && GetAssociateType(oGund) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Gund with you when you depart.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else if (GetAssociateType(oGar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Garad with you before proceeding further.");*/

 else
  {
   //SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
