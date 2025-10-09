void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_candlekeep");

 if (nQuest==2)
  SpeakString("Nashkel lies in this direction, but you have decided to head directly to Candlekeep.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else
  {
   SetTime(GetTimeHour()+4,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
