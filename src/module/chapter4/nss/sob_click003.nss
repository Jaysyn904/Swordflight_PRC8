void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_kozquest");

 if (nQuest < 1)
  SpeakString("You probably need to learn more about what is going on here before proceeding.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else
  {
   SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
