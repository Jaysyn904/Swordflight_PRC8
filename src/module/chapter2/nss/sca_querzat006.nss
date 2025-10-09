void ActionCreate(string sCreation, location lLoc)
{
 object oCreation=CreateObject(OBJECT_TYPE_PLACEABLE, sCreation, lLoc);
}

void main()
{
 object oPC=GetPCSpeaker();
 object oTable=GetObjectByTag("pl_qrzttable001");
 location lSpawn=GetLocation(GetObjectByTag("wp_qrzttable001"));

 BlackScreen(oPC);
 SetPlotFlag(oTable,FALSE);
 DestroyObject(oTable);
 DelayCommand(2.0,ActionCreate("pl_qrzttable002",lSpawn));
 DelayCommand(2.0,FadeFromBlack(oPC,FADE_SPEED_MEDIUM));
}
