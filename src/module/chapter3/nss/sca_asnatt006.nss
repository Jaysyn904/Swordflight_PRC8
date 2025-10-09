void main()
{
 object oPC=GetPCSpeaker();
 location lSpwnA=GetLocation(GetObjectByTag("wp_return_guard004"));
 location lSpwnB=GetLocation(GetObjectByTag("wp_gatea006"));
 location lSpwnC=GetLocation(GetObjectByTag("wp_gatea007"));

 FadeToBlack(oPC,FADE_SPEED_SLOW);
 SendMessageToPC(oPC,"You have discovered the bodies of the real guards the assassins slew and impersonated.");
 GiveXPToCreature(oPC,100);
 CreateObject(OBJECT_TYPE_CREATURE,"guard004",lSpwnA);
 CreateObject(OBJECT_TYPE_CREATURE,"guard005",lSpwnB);
 CreateObject(OBJECT_TYPE_CREATURE,"guard005",lSpwnC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 DelayCommand(1.5,FadeFromBlack(oPC));
}
