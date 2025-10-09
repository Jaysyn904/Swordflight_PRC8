#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
 int nRnd=d2();
 int nClass = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)
				+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
				+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
				+GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL, oPC)
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);

 GiveXPToCreature(oPC,36+d8());

 if (nClass >=1 || GetHasFeat(FEAT_PLANT_DOMAIN_POWER,oPC))
  {
   nRnd=nRnd+1;
   CreateItemOnObject("nw_it_mpotion003",oPC,1);
  }

 CreateItemOnObject("nw_it_mpotion001",oPC,nRnd);
 CreateItemOnObject("nw_it_mpotion020",oPC,nRnd);
 CreateItemOnObject("nw_it_mpotion002",oPC,nRnd);
}
