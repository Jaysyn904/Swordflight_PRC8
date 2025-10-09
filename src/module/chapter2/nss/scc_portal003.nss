int StartingConditional()
{
 object oDeviceA=GetObjectByTag("pl_device101");
 object oDeviceB=GetObjectByTag("pl_device102");
 int nSetA=GetLocalInt(oDeviceA,"SET");
 int nSetB=GetLocalInt(oDeviceB,"SET");

 if (nSetA==TRUE && nSetB==TRUE)
  return TRUE;

 return FALSE;
}
