void main()
{
 object oPC=GetEnteringObject();
 int nSewer=GetLocalInt(GetModule(),"SEWERAREA5");

 if (GetIsPC(oPC) && nSewer==FALSE)
  {
   SetLocalInt(GetModule(),"SEWERAREA5",TRUE);
  }
}
