void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 if (GetIsPC(oPC))
  {
   AssignCommand(oPC,SpeakString("This cave has been filled with barrels and crates, most containing supplies of preserved food."));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
