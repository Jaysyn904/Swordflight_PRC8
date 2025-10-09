#include "x0_i0_henchman"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 object oIzad=GetObjectByTag("izado001");
 object oChel=GetObjectByTag("chelys001");
 object oShield=GetItemPossessedBy(oChel,"chelshield001");
 object oMace=GetItemPossessedBy(oChel,"chelmace001");
 object oKorz=GetObjectByTag("korzob001");
 object oBfoot=GetObjectByTag("broadfoot002");
 object oJump=GetObjectByTag("wp_henchmerc001");
 location lJump=GetLocation(oJump);
 int nRogue=GetLocalInt(GetModule(),"HENCHROGUE");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oAreaBase=GetObjectByTag("ar_candlekeep001");
 int nWeather=GetWeather(oAreaBase);

 if (!GetIsPC(oPC))
  return;

 if (nWeather==WEATHER_RAIN)
  {
   SetWeather(OBJECT_SELF,WEATHER_RAIN);
   SetSkyBox(SKYBOX_GRASS_STORM,OBJECT_SELF);
  }

 else
  {
   SetWeather(OBJECT_SELF,WEATHER_CLEAR);
   SetSkyBox(SKYBOX_GRASS_CLEAR,OBJECT_SELF);
  }

 if (nDone==FALSE)
  {
   LevelHenchmanUpTo(oChel,18,CLASS_TYPE_BLACKGUARD,30,PACKAGE_NPC_ROGUE,PACKAGE_NPC_ARIBETH_BLACKGUARD);
   DelayCommand(1.5,AssignCommand(oChel,ActionEquipItem(oShield,INVENTORY_SLOT_LEFTHAND)));
   DelayCommand(1.5,AssignCommand(oChel,ActionEquipItem(oMace,INVENTORY_SLOT_RIGHTHAND)));
   DelayCommand(2.5,SetLocalInt(oChel,"X0_L_LEVELRULES",0));
   SetLocalFloat(GetModule(),"MAINQUEST",2.4);
   SetLocalInt(oIzad,"PCTALK",4);

   if (nRogue==2)
    {
     AssignCommand(oChel,JumpToLocation(lJump));
     SetCustomToken(201,"she");
     SetCustomToken(202,"her");
     SetCustomToken(203,"her");
     SetCustomToken(205,"Chelys");
    }

   else if (GetHasFeat(FEAT_STONECUNNING,oPC) || GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC) || GetHasFeat(FEAT_GOOD_AIM,oPC))
    {
     AssignCommand(oBfoot,JumpToLocation(lJump));
     SetCustomToken(201,"she");
     SetCustomToken(202,"her");
     SetCustomToken(203,"her");
     SetCustomToken(205,"Brena");
    }

   else
    {
     AssignCommand(oKorz,JumpToLocation(lJump));
     SetCustomToken(201,"he");
     SetCustomToken(202,"him");
     SetCustomToken(203,"his");
     SetCustomToken(205,"Korzob");
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
