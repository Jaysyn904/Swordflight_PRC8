void main()
{
 object oMod=GetModule();
 int nCountA=GetLocalInt(oMod,"SYLENDACOUNT");
 int nCountB=GetLocalInt(OBJECT_SELF,"PCTALK");


 if (nCountB < 1)
  {
   SetLocalInt(OBJECT_SELF,"PCTALK",nCountA+1);
   SetLocalInt(oMod,"SYLENDACOUNT",nCountA+1);
  }
}
