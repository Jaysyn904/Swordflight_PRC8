void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_kozquest");

 if (nQuest < 1)
  SpeakString("Nashkel lies in this direction, but you have decided to attempt heading directly to Candlekeep.");

 else if (nQuest < 4)
  SpeakString("Nashkel lies in this direction, but you should first acquire the idol of Kozah before heading there.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you when you depart.");

 else
  {
   SetTime(GetTimeHour()+16,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
