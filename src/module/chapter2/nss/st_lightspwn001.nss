//
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"LIGHTDONE");
 object oSpwn=GetObjectByTag("wp_mmlightshaft001");
 location lSpwn=GetLocation(oSpwn);

 if (!GetIsPC(oPC))
  return;

 if (!GetIsNight() && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"x3_plc_ylightl",lSpwn);
   SetLocalInt(OBJECT_SELF,"LIGHTDONE",TRUE);
  }

 else if (GetIsNight() && nDone==TRUE)
  {
   DestroyObject(GetNearestObjectByTag("x3_plc_ylightl",oSpwn));
   SetLocalInt(OBJECT_SELF,"LIGHTDONE",FALSE);
  }
}
