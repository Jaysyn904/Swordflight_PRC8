void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("pl_rogquest001");

 SendMessageToPC(oPC,"The ward on the main tower entrance will no longer bar your henchmen from entering with you.");
 SetLocalInt(oDoor,"PCTALK",1);
}
