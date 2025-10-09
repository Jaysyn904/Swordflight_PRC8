void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nClass=GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC);
 int nClassB=GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
 int nClassC=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nClassD=GetLevelByClass(CLASS_TYPE_RANGER,oPC);
 int nClassE=GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
 int nClassF=GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC);
 int nClassG=GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC);
 int nClassH=GetLevelByClass(CLASS_TYPE_FIGHTER,oPC);
 int nClassI=GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC);
 int nXPA=120*nClass;
 int nXPB=(4000/nLevel)+d10(5);
 int nXPC=(nClassB*25)+(nClassC*25) +(nClassD*25)+(nClassE*25)+(nClassF*25)+(nClassG*25)+(nClassH*25)+(nClassI*25);
 int nReward=nXPA+nXPB+nXPC;

 GiveXPToCreature(oPC,nReward);
 SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
