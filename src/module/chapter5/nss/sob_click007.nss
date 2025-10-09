void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");

 if (GetIsInCombat(oPC))
  SpeakString("You need to resolve combat here before departing.");

 else if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should have Zarala with you before proceeding further.");

 else if (GetAssociateType(oGar) != ASSOCIATE_TYPE_HENCHMAN)
  SpeakString("You should make sure to have Garad with you before proceeding further.");

 else
  {
   //SetTime(GetTimeHour()+4,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
