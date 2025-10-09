//::///////////////////////////////////////////////
//:: PRC Petrification wrapper
//:: prc_pw_petrific
//:: 
//:://////////////////////////////////////////////
#include "x3_inc_horse"

void main()
{
	object oTarget 	= OBJECT_SELF;
	int nRspwn		= GetLocalInt(GetModule(),"RESPAWN");
    int nLimit		= GetLocalInt(GetModule(),"BASERSPWNLIMIT");

    if (nRspwn < nLimit)
    {
		DelayCommand(2.75,PopUpDeathGUIPanel(oTarget,TRUE,FALSE,0,"You have fallen. Use the respawn button to escape to the Plane of Air."));
    }
    else
	{
		DelayCommand(2.75,PopUpDeathGUIPanel(oTarget,FALSE,FALSE,0,"You have died one time too many."));
	}

//Handle removing Henchman from party.
	if (GetAssociateType(oTarget) == ASSOCIATE_TYPE_HENCHMAN)
	{
		int nScale=GetModuleXPScale()-2;

		FireHenchman(GetMaster(oTarget),oTarget);
		SetLocalInt(oTarget,"PETRHENCH",TRUE);

         if (!HorseGetIsAMount(oTarget))
          {
           SetModuleXPScale(nScale);
           SendMessageToPC(GetFirstPC(),"XP Scale Adjusted for Removed Henchman");
          }
	}

     AssignCommand(oTarget, ClearAllActions(TRUE));	 
}