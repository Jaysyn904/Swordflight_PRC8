int StartingConditional()
{
 object oPC=GetPCSpeaker();

 object oArea=GetObjectByTag("ar_mflayer008");
 int nCount=GetLocalInt(oArea,"MFDEVICECOUNT")+1;

 if (nCount != 5)
  return FALSE;

 return TRUE;
}
