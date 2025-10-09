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
   AssignCommand(oKel,SpeakString("Consuming Fire Monks here? Are the aranea, wererats and monks all part of one great alliance?"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oChel,SpeakString("Lizards, spiders, wererats and now these monks? We're certainly finding a variety of enemies to cut our way through."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
