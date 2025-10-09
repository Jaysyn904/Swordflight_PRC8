void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_candlekeep");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else if (nQuest < 2)
  SpeakString("Candlekeep lies roughly in this direction, but you have decided to head to Nashkel first.");

 else
  {
   SetTime(GetTimeHour()+16,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
