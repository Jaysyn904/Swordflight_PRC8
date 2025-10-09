void main()
{
 location lDoorpt=GetLocation(GetObjectByTag("wp_drspwn301"));
 object oEnc=GetObjectByTag("enc_wererat301");

 CreateObject(OBJECT_TYPE_PLACEABLE,"dr_swrscrtdr301",lDoorpt);
 SetEncounterActive(TRUE,oEnc);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
