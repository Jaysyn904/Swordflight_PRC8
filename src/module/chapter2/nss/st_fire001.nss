void main()
{
 object oPC=GetEnteringObject();
 int nSet=GetLocalInt(OBJECT_SELF,"FIRESET");

 if (!GetIsPC(oPC))
  return;

 if (nSet==TRUE)
  {
   AssignCommand(oPC,PlaySound("al_na_firelarge1"));
  }
}
