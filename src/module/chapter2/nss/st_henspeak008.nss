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
   AssignCommand(oZar,SpeakString("I think this was once part of a sewer system serving the ruins above when they were part of an active city. Sewers are a lot less disgusting when they're not in use, if you ask me...though it's probably monster-infested like everything else down here."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
