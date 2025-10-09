void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("pl_rogquest001");

 SendMessageToPC(oPC,"The ward on the main tower entrance is again preventing henchmen from entering with you.");
 SetLocalInt(oDoor,"PCTALK",0);
}
