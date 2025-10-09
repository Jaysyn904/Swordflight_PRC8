void main()
{
 object oPC=GetEnteringObject();
 location lPC=GetLocation(oPC);
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nCount=GetLocalInt(oArea,"TREASURE")+1;
 int nSpot=GetSkillRank(SKILL_SPOT,oPC);
 int nSearch=GetSkillRank(SKILL_SEARCH,oPC);
 int nLevel=GetHitDice(oPC);
 float fAdjustA=IntToFloat(nLevel)/7.5;
 int nAdjustA=FloatToInt(fAdjustA)+1;
 int nDC=(nLevel+nAdjustA+10);
 int nBonus=(nSpot+nSearch)/2;
 string sCount=IntToString(nCount);

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (nBonus < 1)
  nBonus=1;

 if ((d20()+nBonus) >= nDC)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_elfbones00"+sCount,lPC);
   FloatingTextStringOnCreature("You spot some old bones poking out of the soil here.",oPC);
   PlayVoiceChat(VOICE_CHAT_LOOKHERE,oPC);
   GiveXPToCreature(oPC,33+(nDC*2));
   SetLocalInt(oArea,"TREASURE",nCount);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

}
