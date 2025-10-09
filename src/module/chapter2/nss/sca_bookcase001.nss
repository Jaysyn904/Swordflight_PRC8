void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nCount=GetLocalInt(OBJECT_SELF,"READCOUNT")+1;
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK")+1;
 int nBase=GetLocalInt(OBJECT_SELF,"BASEXP");
 int nXP=(nBase/nCount)/nLevel;

 SetLocalInt(OBJECT_SELF,"READCOUNT",nCount);
 SetLocalInt(OBJECT_SELF,"PCTALK",nTalk);
 SetLocalInt(OBJECT_SELF,"READDONE",TRUE);
 SetTime(GetTimeHour()+3,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 GiveXPToCreature(oPC,nXP);
}
