void main()
{
 object oPC=GetPCSpeaker();
 object oWPa=GetObjectByTag("wp_cairn001");
 object oWPb=GetObjectByTag("wp_cairn002");
 object oWPc=GetObjectByTag("wp_cairn003");

 BlackScreen(oPC);
 CreateObject(OBJECT_TYPE_PLACEABLE,"pl_cairn001",GetLocation(oWPa));
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_rubble",GetLocation(oWPb));
 CreateObject(OBJECT_TYPE_PLACEABLE,"plc_rubble",GetLocation(oWPc));
 GiveXPToCreature(oPC,20);
 DelayCommand(1.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 DelayCommand(1.5,AssignCommand(GetObjectByTag("jalar001"),SpeakString("It's done.")));
 DestroyObject(OBJECT_SELF,2.0);
}
