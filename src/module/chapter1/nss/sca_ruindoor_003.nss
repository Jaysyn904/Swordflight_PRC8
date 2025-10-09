void main()
{
 object oPC=GetPCSpeaker();

 BlackScreen(oPC);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 CreateItemOnObject("doornote001",oPC,1);
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
}
