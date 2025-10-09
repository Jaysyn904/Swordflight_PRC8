void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oGund=GetObjectByTag("gund001");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 /*if (GetIsInCombat(oPC))
  SpeakString("You need to resolve combat here before departing.");*/



 if (GetAssociateType(oGund)==ASSOCIATE_TYPE_HENCHMAN)
  {
   if (fQuest==1.7 || fQuest==1.9)
    AssignCommand(oGund,SpeakString("We should head back to the Harper camp now. I'm just sticking around to tell you where to find that dragon, not to help you randomly explore every part of the wood."));

   else
    AssignCommand(oGund,SpeakString("We should be heading for the goblin camp. I'm not going to go with you while you explore every bit of the woods first. No time for that."));
  }

 else if (fQuest < 2.1)
  SpeakString("More of the wood lies to the east, but you can hardly explore all of it, and at this time there seems no particular reason to continue in this direction.");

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
