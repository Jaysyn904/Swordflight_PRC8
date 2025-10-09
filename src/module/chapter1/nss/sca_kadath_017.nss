void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"doornote001");

 BlackScreen(oPC);
 SetTime(GetTimeHour(),GetTimeMinute()+15,GetTimeSecond(),GetTimeMillisecond());
 DestroyObject(oItem);
 CreateItemOnObject("doornote002",oPC,1);
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
}
