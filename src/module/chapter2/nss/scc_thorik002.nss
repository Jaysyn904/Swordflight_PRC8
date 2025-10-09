int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nSmith=GetLocalInt(OBJECT_SELF,"SMITHING");
 int nOpenA=GetLocalInt(oMod,"SLUMAREA");
 int nOpenB=GetLocalInt(oMod,"GATEAREA");
 int nOpenC=GetLocalInt(oMod,"MAINQUEST");
 int nOpenD=GetLocalInt(GetModule(),"DOCKAREA");

 if (nOpenC >= 2 && nSmith==3)
  return TRUE;

 if (nOpenB==TRUE && nSmith==2)
  return TRUE;

 if (nOpenA==TRUE && nOpenD==TRUE && nSmith==1)
  return TRUE;

 return FALSE;
}
