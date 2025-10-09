void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 location lDeviceA=GetLocation(GetObjectByTag("pl_device101"));
 location lDeviceB=GetLocation(GetObjectByTag("pl_device102"));

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(oPC,"PLANETRAP",TRUE);
 SetLocalInt(OBJECT_SELF,"MSGDONE",FALSE);

 if (nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"x3_plc_slightr",lDeviceA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"x3_plc_slightr",lDeviceB);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
