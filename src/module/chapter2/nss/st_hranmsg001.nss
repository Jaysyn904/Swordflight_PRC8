void main()
{
 object oPC=GetEnteringObject();
 object oHran=GetObjectByTag("hrangarak001");
 int nAsc=GetAssociateType(oHran);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nAsc==ASSOCIATE_TYPE_HENCHMAN && nDone==FALSE)
  {
   PlaySound("vs_nsuccf_help");
   AssignCommand(oHran,SpeakString("I hear cries ahead! Hurry!"));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
