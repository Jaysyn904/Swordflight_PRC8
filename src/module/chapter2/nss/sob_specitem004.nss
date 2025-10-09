//Determines what weapon to place based on race & feats.
//Place in OnDeath and OnOpen slots.
//For Reference:
//The Lucky One+2: luckysword202
//Shortsleep+2: namarra202
//Courtesan Blade: NW_WSWMDG003
//Kiss of Sune +2: sunemace001
//Sharpshadow Blade +2: sskuk001
//Kama of the Silent One +2: silentkama001
//Barbed Whip +2: barbwhip002
//Sleepwalker Kin: nw_wblmms004

#include "prc_inc_racial"

void main()
{
 object oPC=GetFirstPC();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRnd=d2();

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC))
  {
   CreateItemOnObject("namarra202");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_RAPIER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_RAPIER,oPC))
  {
   CreateItemOnObject("luckysword202");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
  {
   CreateItemOnObject("sunemace001");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DAGGER,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DAGGER,oPC))
  {
   CreateItemOnObject("nw_wswmdg003");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_WHIP,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_WHIP,oPC))
  {
   CreateItemOnObject("barbwhip002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KUKRI,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KUKRI,oPC))
  {
   CreateItemOnObject("sskuk001");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SCIMITAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCIMITAR,oPC))
  {
   CreateItemOnObject("shimscim001");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_MORNING_STAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_MORNING_STAR,oPC))
  {
   CreateItemOnObject("nw_wblmms004");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
  {
   CreateItemOnObject("silentkama001");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC) && GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   switch(nRnd)
    {
     case 1:
     CreateItemOnObject("barbwhip002");
     break;

     case 2:
     CreateItemOnObject("sskuk001");
     break;
    }
  }

 else if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_GNOME || MyPRCGetRacialType(oPC)==RACIAL_TYPE_HALFLING)
  {
   CreateItemOnObject("namarra202");
  }

 else
  {
   switch(nRnd)
    {
     case 1:
     CreateItemOnObject("luckysword202");
     break;

     case 2:
     CreateItemOnObject("namarra202");
     break;
    }
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
