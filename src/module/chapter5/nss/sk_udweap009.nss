//Applies Random Enhancements to Weapon & possibility of some randomized loot
const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND);
 int nLevel=GetHitDice(OBJECT_SELF);
 effect eUvis=ExtraordinaryEffect(EffectUltravision());
 string sID=GetTag(OBJECT_SELF);
 int nRndA=Random(4)+1;
 int nRndB=Random(5)+1;
 int nRndC=Random(15)+1;
 int nRndD=Random(7)+1;
 int nRndE=Random(3)+1;
 object oPouch;
 //string sArea=GetTag(GetArea(OBJECT_SELF));
 string sWine="alcwine00"+IntToString(nRndD);
 string sAle="alcale00"+IntToString(d4());
 string sLiq="alcliq00"+IntToString(d3());
 string sGemA="nw_it_gem00"+IntToString(Random(9)+1);
 string sGemB="nw_it_gem0"+IntToString(Random(5)+10);

 if (nLevel > 20)
  nRndA=nRndA+d2();


 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eUvis,OBJECT_SELF);

 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nRndA),oWeapon);
 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(nRndB),oWeapon);
 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,d3()),oWeapon);

 if (nRndD > 3)
  {
   CreateItemOnObject("nw_it_msmlmisc19"); //Fairy Dust
  }

   switch (nRndC)
    {
     case 1:
     oPouch=CreateItemOnObject("goldpouch001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 2:
     oPouch=CreateItemOnObject("goldpouch002");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 3:
     oPouch=CreateItemOnObject("goldpouch003");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 4:
     oPouch=CreateItemOnObject(sLiq,OBJECT_SELF,nRndE); //Spirits Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 5:
     oPouch=CreateItemOnObject(sAle,OBJECT_SELF,nRndE); //Ale Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 6:
     oPouch=CreateItemOnObject(sWine,OBJECT_SELF,nRndE); //Wine Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 7:
     oPouch=CreateItemOnObject(sGemA,OBJECT_SELF,nRndE); //Random Gem
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 8:
     oPouch=CreateItemOnObject(sGemB,OBJECT_SELF,nRndE); //Random Gem
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 9:
     oPouch=CreateItemOnObject("opal001",OBJECT_SELF,nRndE); //Black Opal
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 10:
     oPouch=CreateItemOnObject("NW_IT_MPOTION002",OBJECT_SELF,nRndE); //Cure Serious Wounds Potion
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 11:
     oPouch=CreateItemOnObject("talsgoodring001"); //Talisman of Pure Good
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 12:
     oPouch=CreateItemOnObject("nw_it_mring033"); //Ring of Resistance +3
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 13:
     oPouch=CreateItemOnObject("commandring002"); //Commander's Ring +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 14:
     oPouch=CreateItemOnObject("royalwillring002"); //Ring of the Royal Will +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 15:
     oPouch=CreateItemOnObject("beastsummon002"); //Greater Totem
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;
    }
}
