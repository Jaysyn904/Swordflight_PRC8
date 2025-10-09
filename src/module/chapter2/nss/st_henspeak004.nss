void main()
{
 object oPC=GetEnteringObject();
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("It appears these heavy doors are unlocked by solving a puzzle. The work of an ogre mage, I expect."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Seems these heavy doors are opened by solving a puzzle. An ogre mage's handiwork, I think."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
