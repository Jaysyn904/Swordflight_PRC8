#include "x0_i0_henchman"

void main()
{
 object oPC=GetClickingObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 //int nScale=GetModuleXPScale()-1;
 object oHenchA=GetObjectByTag("zarala001");
 object oHenchB=GetObjectByTag("garad001");
 object oHenchC=GetObjectByTag("chelys001");
 object oHenchD=GetObjectByTag("korzob001");
 object oHenchE=GetObjectByTag("broadfoot002");
 object oJump=GetObjectByTag("wp_sunkhome002");
 location lJump=GetLocation(oJump);

 if (nDone==FALSE)
  {
   if (GetAssociateType(oHenchA)==ASSOCIATE_TYPE_HENCHMAN)
    {
     SetLocalInt(oHenchA,"X2_HENCH_STEALTH_MODE",0);
     AssignCommand(oHenchA,ClearAllActions());
     FireHenchman(oPC,oHenchA);
     SetPlotFlag(oHenchA,TRUE);
     SetLocalInt(GetModule(),"ZARALA",FALSE);
    }

   if (GetAssociateType(oHenchB)==ASSOCIATE_TYPE_HENCHMAN)
    {
     SetLocalInt(oHenchB,"X2_HENCH_STEALTH_MODE",0);
     AssignCommand(oHenchB,ClearAllActions());
     FireHenchman(oPC,oHenchB);
     SetPlotFlag(oHenchB,TRUE);
    }

   if (GetAssociateType(oHenchC)==ASSOCIATE_TYPE_HENCHMAN)
    {
     SetLocalInt(oHenchC,"X2_HENCH_STEALTH_MODE",0);
     AssignCommand(oHenchC,ClearAllActions());
     FireHenchman(oPC,oHenchC);
     SetPlotFlag(oHenchC,TRUE);
    }

   if (GetAssociateType(oHenchD)==ASSOCIATE_TYPE_HENCHMAN)
    {
     SetLocalInt(oHenchD,"X2_HENCH_STEALTH_MODE",0);
     AssignCommand(oHenchD,ClearAllActions());
     FireHenchman(oPC,oHenchD);
     SetPlotFlag(oHenchD,TRUE);
    }

   if (GetAssociateType(oHenchE)==ASSOCIATE_TYPE_HENCHMAN)
    {
     SetLocalInt(oHenchE,"X2_HENCH_STEALTH_MODE",0);
     AssignCommand(oHenchE,ClearAllActions());
     FireHenchman(oPC,oHenchE);
     SetPlotFlag(oHenchE,TRUE);
    }

   SetModuleXPScale(2);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchmen");
   DelayCommand(1.0,AssignCommand(oPC,JumpToLocation(lJump)));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
