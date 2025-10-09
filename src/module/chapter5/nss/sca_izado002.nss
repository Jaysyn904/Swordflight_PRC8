void main()
{
 object oPC=GetPCSpeaker();
 location lSpwnA=GetLocation(GetObjectByTag("wp_introspwn002"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_introspwn003"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_introspwn004"));
 location lSpwnD=GetLocation(GetObjectByTag("wp_introspwn005"));

 FadeToBlack(oPC,FADE_SPEED_FASTEST);
 CreateObject(OBJECT_TYPE_CREATURE,"talsham001",lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"maras001",lSpwnC);
 CreateObject(OBJECT_TYPE_CREATURE,"vitiare001",lSpwnD);
 object oGarad=CreateObject(OBJECT_TYPE_CREATURE,"garad001",lSpwnB);
 object oPotion=GetItemPossessedBy(oGarad,"curesevpot001");
 SetItemStackSize(oPotion,10);
 DelayCommand(1.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
 SetLocalInt(OBJECT_SELF,"INITIALCONV",1);
}
