void main()
{
 object oPC=GetEnteringObject();
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oDoor=GetObjectByTag("dr_sewerdoor505");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SetLocalInt(oDoor,"PCTALK",1);

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oKel,SpeakString("A trek through sewage adds a nice touch of unpleasantness to our task. It will please Ilmater that we endure such things for the sake of our duty."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Great, tramping through sewer water. Just what was needed to make this day complete."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
