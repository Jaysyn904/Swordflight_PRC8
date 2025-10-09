void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oKel=GetObjectByTag("ishadin001");
 object oSnaj=GetObjectByTag("snajagh001");

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oSnaj,SpeakString("*Snarl* Many dead. We should say a prayer for their souls, if we have time. *Growl*"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("Many lie dead here. Perhaps we could spare a moment to pray for their souls?"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 FloatingTextStringOnCreature("It would seem from the number of bodies about that this was the center of the battle fought and lost by the 8th Regiment.",oPC);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
