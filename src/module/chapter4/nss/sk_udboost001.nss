//Imbue equipped weapon with random type of elemental damage
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 int nLevel=GetHitDice(oPC);
 int nRndA=Random(3)+2;
 effect eBoostA=ExtraordinaryEffect(EffectAttackIncrease(nRndA));
 effect eBoostB=ExtraordinaryEffect(EffectACIncrease(nRndA));
 effect eBoostC=ExtraordinaryEffect(EffectAbilityIncrease(ABILITY_CONSTITUTION,nRndA));
 string sID=GetTag(OBJECT_SELF);
 int nRndB=Random(3)+1;
 object oLoot;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nLevel > 28)
    {
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBoostA,OBJECT_SELF);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBoostB,OBJECT_SELF);
     ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBoostC,OBJECT_SELF);
    }

   if (sID=="kuotoa005")
    {
     switch (nRndB)
      {
       case 1:
       oLoot=CreateItemOnObject("nw_it_mneck009");
       SetDroppableFlag(oLoot,TRUE);
       SetIdentified(oLoot,FALSE);
       break;

       case 2:
       oLoot=CreateItemOnObject("sunsoulboot002");
       SetDroppableFlag(oLoot,TRUE);
       break;

       case 3:
       oLoot=CreateItemOnObject("nw_it_mneck008");
       SetDroppableFlag(oLoot,TRUE);
       SetIdentified(oLoot,FALSE);
       break;
      }
    }
  }
}
