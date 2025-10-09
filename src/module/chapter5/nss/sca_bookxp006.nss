void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nXP=52000+d100(10); //24000 40000
 int nReward=nXP/nLevel;

 GiveXPToCreature(oPC,nReward);
 SetTime(GetTimeHour()+3,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
