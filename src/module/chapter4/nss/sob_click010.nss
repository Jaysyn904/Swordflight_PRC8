void main()
{
 object oPC=GetClickingObject();
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oGund=GetObjectByTag("gund001");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 /*if (GetIsInCombat(oPC))
  SpeakString("You need to resolve combat here before departing.");*/

 if (fQuest < 1.5)
  {
   if (GetAssociateType(oGund)==ASSOCIATE_TYPE_HENCHMAN)
    AssignCommand(oGund,SpeakString("The plan is to sneak in through the thicket of underbrush, remember? That takes us head on into the goblin camp's defenses."));

   else
    SpeakString("This leads directly to the goblin camp, but the current plan is to sneak in through the nearby thicket of underbrush.");
  }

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
