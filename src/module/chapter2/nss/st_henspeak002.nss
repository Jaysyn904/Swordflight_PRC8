void main()
{
 object oPC=GetEnteringObject();
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("It appears the soldiers set up a rearguard position here blocking approaches to the village, and died defending it. I shall pray that their valiant heroism earns their souls a suitable reward."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Looks like the soldiers set up a rearguard position here blocking approaches to the village, but were too incompetent to actually hold them off. Bunch of losers."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oBar,SpeakString("Guess the soldiers set up a rearguard position here blocking approaches to the village. Seems it wasn't good enough to stop them."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
