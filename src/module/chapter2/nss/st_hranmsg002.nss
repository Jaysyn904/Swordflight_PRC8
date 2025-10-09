void main()
{
 object oPC=GetEnteringObject();
 object oHran=GetObjectByTag("hrangarak001");
 int nAsc=GetAssociateType(oHran);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nAsc==ASSOCIATE_TYPE_HENCHMAN && nDone==FALSE)
  {
   AssignCommand(oHran,SpeakString("Yes, Down this corridor. This leads to the Cultists."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
