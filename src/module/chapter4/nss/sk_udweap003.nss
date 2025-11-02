//Applies Random Enhancements & Elemental Damage Type to Weapon & possibility of some randomized loot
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
 int nRndC=Random(23)+1;
 int nRndD=Random(7)+1;
 int nRndE=(Random(33)+1)+nLevel;
 object oPouch;

 string sArea=GetTag(GetArea(OBJECT_SELF));

 if (nLevel > 20)
  nRndA=nRndA+d2();

 if (GetStringLeft(sID,4)=="drow" || GetStringLeft(sID,6)=="drider")
  {
    ApplyEffectToObject(DURATION_TYPE_PERMANENT,eUvis,OBJECT_SELF);
  }

 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nRndA),oWeapon);
 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(nRndB),oWeapon);
 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,d3()),oWeapon);

 /*
 int nCount=GetLocalInt(GetModule(),"UMAP");
 int nRndF=Random(11)+1+nCount;

 if (nRndF < 8 && nCount < 5 && sArea != "ar_duergar001" && sArea != "ar_rndcave004")
    {
     object oMap=CreateItemOnObject("umap002");
     SetDroppableFlag(oMap,TRUE);
     SetLocalInt(GetModule(),"UMAP",nCount+1);
    }*/

 if (nRndE > 50)
    {
     switch (d6())
      {
       case 1:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
       break;

       case 2:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
       break;

       case 3:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
       break;

       case 4:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
       break;

       case 5:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
       break;

       case 6:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_NEGATIVE,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
       break;
      }
    }

 else if (nRndE > 40)
    {
     switch (d6())
      {
       case 1:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
       break;

       case 2:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
       break;

       case 3:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
       break;

       case 4:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
       break;

       case 5:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
       break;

       case 6:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_NEGATIVE,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
       break;
      }
    }

 else
    {
     switch (d6())
      {
       case 1:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       break;

       case 2:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       break;

       case 3:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       break;

       case 4:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       break;

       case 5:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       break;

       case 6:
       AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_NEGATIVE,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
       break;
      }
    }

 if (nRndD > 2)
  {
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
     oPouch=CreateItemOnObject("potionpack001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 4:
     oPouch=CreateItemOnObject("nw_it_medkit001"); //Healer's Kit +1
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 5:
     oPouch=CreateItemOnObject("nw_it_medkit002"); //Healer's Kit +3
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 6:
     oPouch=CreateItemOnObject("nw_wswdg001"); //Dagger
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 7:
     oPouch=CreateItemOnObject("nw_wswmdg002"); //Dagger +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 8:
     oPouch=CreateItemOnObject("nw_wswmdg008"); //Dagger +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 9:
     oPouch=CreateItemOnObject("goldpouch003");
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 10:
     oPouch=CreateItemOnObject("nw_wblmml002"); //Mace +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 11:
     oPouch=CreateItemOnObject("nw_waxhn001"); //Handaxe
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 12:
     oPouch=CreateItemOnObject("nw_wblml001"); //Mace
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 13:
     oPouch=CreateItemOnObject("nw_it_mneck001"); //Amulet of Nat Armor +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 14:
     oPouch=CreateItemOnObject("nw_wswss001"); //Short Sword
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 15:
     oPouch=CreateItemOnObject("nw_it_mbracer002"); //Bracers +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 16:
     oPouch=CreateItemOnObject("nw_wblhl001"); //Light Hammer
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 17:
     oPouch=CreateItemOnObject("nw_waxmhn002"); //Handaxe +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 18:
     oPouch=CreateItemOnObject("nw_wblmhl002"); //Light Hammer +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 19:
     oPouch=CreateItemOnObject("nw_wswmss002"); //Short Sword +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 20:
     oPouch=CreateItemOnObject("alcliq001"); //Spirits Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 21:
     oPouch=CreateItemOnObject("alcale001"); //Ale Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 22:
     oPouch=CreateItemOnObject("nw_it_mboots001"); //Boots of Striding +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 23:
     oPouch=CreateItemOnObject("nw_it_mbracer012"); //Lesser Gauntlets of Ogre Power
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;
    }
  }
}
