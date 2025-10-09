void main()
{
 object oPC=GetEnteringObject();
 object oZag=GetObjectByTag("zagash001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  {
   AssignCommand(oZag,SpeakString("Ah, my old torture chamber. Happily it seems not to be greatly damaged. Perhaps I shall soon put it to use again for there are many upon whom I must bring vengeance."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
