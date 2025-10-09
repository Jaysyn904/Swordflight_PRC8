void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nClass=GetLevelByClass(CLASS_TYPE_BARD,oPC);
 int nXPA=140*nClass;
 int nXPB=(4000/nLevel)+d10(5);
 int nReward=nXPA+nXPB;

 GiveXPToCreature(oPC,nReward);
 SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
