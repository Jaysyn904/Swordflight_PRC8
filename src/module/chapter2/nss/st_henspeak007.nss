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
   AssignCommand(oZar,SpeakString("I'm glad we're almost out of these icky sewers. Going through ancient ruins should be more interesting."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
