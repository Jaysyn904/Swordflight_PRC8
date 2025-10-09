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
 int nRndB=Random(4)+1;
 int nRndC=Random(3)+1;
 object oMusic;

 if (nLevel > 20)
  nRndA=nRndA+d2();


 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nRndA),oWeapon);
 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(nRndB),oWeapon);
 AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,nRndB),oWeapon);

 if ((nRndB+nRndC) > 5)
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d10),oWeapon);

 else
  AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d6),oWeapon);

 switch (nRndC)
    {
     case 1:
     oMusic=CreateItemOnObject("blasthorn001");
     SetDroppableFlag(oMusic,TRUE);
     break;

     case 2:
     oMusic=CreateItemOnObject("doveharp001");
     SetDroppableFlag(oMusic,TRUE);
     break;

     case 3:
     oMusic=CreateItemOnObject("bardpipes001");
     SetDroppableFlag(oMusic,TRUE);
     break;
    }
}
