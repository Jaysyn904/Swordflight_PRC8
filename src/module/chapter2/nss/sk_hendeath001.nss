//Modified version of x2_hen_death
//Henchman Death Script
//Customized for Zarala

//#include "nw_i0_generic"
//#include "nw_i0_plot"
#include "x0_i0_henchman"


void main()
{
 if (GetAssociateType(OBJECT_SELF) == ASSOCIATE_TYPE_HENCHMAN)
    {
       SetLocalInt(OBJECT_SELF, "X2_L_IJUSTDIED", 10);
       SetKilled(GetMaster());
       SetDidDie();
       object oHench = OBJECT_SELF;
        // * Take them out of stealth mode too (Nov 1 - BK)
        SetActionMode(oHench, ACTION_MODE_STEALTH, FALSE);
        // * Remove invisibility type effects off of henchmen (Nov 7 - BK)
        RemoveSpellEffects(SPELL_INVISIBILITY, oHench, oHench);
        RemoveSpellEffects(SPELL_IMPROVED_INVISIBILITY, oHench, oHench);
        RemoveSpellEffects(SPELL_SANCTUARY, oHench, oHench);
        RemoveSpellEffects(SPELL_ETHEREALNESS, oHench, oHench);
    }
    RemoveHenchman(GetMaster(), OBJECT_SELF);

//Custom stuff begins here.

 string sTag=GetTag(OBJECT_SELF);
 object oPC=GetFirstPC();
 float fTime;
 int nRnd=d3();
 int nScale=GetModuleXPScale()-2;

 //Debug: Make sure this stuff doesn't happen if Henchman killed before joining
 if (!GetPlayerHasHired(oPC,OBJECT_SELF))
  return;

 if (GetLocalInt(OBJECT_SELF,"NORAISE")==TRUE)
  return;

 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");

 switch (nRnd)
  {
   case 1:
    fTime=360.0;
    break;

   case 2:
    fTime=540.0;
   break;

   case 3:
    fTime=720.0;
   break;
  }

 if (sTag=="zarala001")
  {
   FloatingTextStringOnCreature("Zarala has died. You have no more than one or two hours to restore her to life.",oPC);
   DelayCommand(fTime,ExecuteScript("s_zardeath001",GetModule()));
  }

	ExecuteScript("prc_npc_death", OBJECT_SELF);
	ExecuteScript("prc_pwondeath", OBJECT_SELF);

//Custom stuff ends here.
}

