void main()
{
 object oPC=GetEnteringObject();
 object oZar=GetObjectByTag("zarala001");
 object oChel=GetObjectByTag("chelys001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oDoor=GetObjectByTag("dr_sewerdoor505");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oZar) && !GetIsDead(oZar) && GetAssociateType(oZar)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oZar,SpeakString("The rooms along this corridor are supposed to be guest bedrooms. I can't remember anyone ever staying in them though."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
