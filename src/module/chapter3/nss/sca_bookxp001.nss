void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nReward=2400/nLevel;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
