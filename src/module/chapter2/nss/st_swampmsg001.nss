void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");

 if (nDone==TRUE)
  return;

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oBar,SpeakString("Worthless scouts seem to have wandered off. Guess we're expected to do all the work: as usual."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Those scouts we were supposed to meet here seem to be gone. We may have to do this on our own. Typical."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("The scouts we were to meet are not here. I fear they may have run afoul of the swamp's monsters."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 FloatingTextStringOnCreature("The scouts you were supposed to rendezvous with here are nowhere to be seen. They may have run into some trouble.",oPC);
 AddJournalQuestEntry("j_swamp",3,oPC);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
