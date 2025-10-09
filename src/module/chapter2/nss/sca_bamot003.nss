void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_tmplqst002");
 location lWatchA=GetLocation(GetObjectByTag("wp_tqguard001"));
 location lWatchB=GetLocation(GetObjectByTag("wp_tqguard002"));
 location lWatchC=GetLocation(GetObjectByTag("wp_tqguard003"));

 BlackScreen(oPC);

 if (!GetIsOpen(oDoor))
  AssignCommand(oDoor,ActionOpenDoor(oDoor));

 CreateObject(OBJECT_TYPE_CREATURE,"sivad001",lWatchA);
 CreateObject(OBJECT_TYPE_CREATURE,"tqguard001",lWatchB);
 CreateObject(OBJECT_TYPE_CREATURE,"tqguard001",lWatchC);
 DelayCommand(1.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
