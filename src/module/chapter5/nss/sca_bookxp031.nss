void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nClassA=GetLevelByClass(CLASS_TYPE_FIGHTER,oPC);
 int nClassB=GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
 int nClassC=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nClassD=GetLevelByClass(CLASS_TYPE_RANGER,oPC);
 int nClassE=GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
 int nClassF=GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC);
 int nClassG=GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC);
 int nClassH=GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC);
 int nClassI=GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC);
 int nClassJ=GetLevelByClass(CLASS_TYPE_MONK,oPC);
 int nClassK=GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER,oPC);
 int nClassL=GetLevelByClass(CLASS_TYPE_ROGUE,oPC);
 int nClassM=GetLevelByClass(CLASS_TYPE_ASSASSIN,oPC);
 int nClassN=GetLevelByClass(CLASS_TYPE_SHADOWDANCER,oPC);
 int nClassO=GetLevelByClass(CLASS_TYPE_HARPER,oPC);
 int nClassP=GetLevelByClass(CLASS_TYPE_DRAGON_DISCIPLE,oPC);
 int nDisc=GetSkillRank(SKILL_DISCIPLINE,oPC);
 int nRide=GetSkillRank(SKILL_RIDE,oPC);
 int nTmbl=GetSkillRank(SKILL_TUMBLE,oPC);
 int nCncn=GetSkillRank(SKILL_CONCENTRATION,oPC);
 int nXPA=(nDisc*18)+(nRide*18)+(nTmbl*6)+(nCncn*6)+(1000/nLevel)+d10(2);
 int nXPB=(nClassA*8)+(nClassB*8)+(nClassC*8) +(nClassD*8)+(nClassE*8)+(nClassF*8)+(nClassG*8)+(nClassH*8)+(nClassI*8)+(nClassJ*8)+(nClassK*8)
            +(nClassL*4)+(nClassM*4)+(nClassN*4)+(nClassO*4)+(nClassP*4);
 int nReward=nXPA+nXPB;

 GiveXPToCreature(oPC,nReward);
 SetTime(GetTimeHour()+2,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
