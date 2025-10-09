void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString("The bed here seems to be remarkably well-preserved amidst the surrounding wreckage. This might be a good place to rest, if you need to refresh your spells."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
