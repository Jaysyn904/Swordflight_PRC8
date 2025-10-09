void main()
{
 object oPC=GetEnteringObject();
 int nSewer=GetLocalInt(GetModule(),"SEWERAREA2");

 if (GetIsPC(oPC) && nSewer==FALSE)
  {
   SetLocalInt(GetModule(),"SEWERAREA2",TRUE);
  }
}
