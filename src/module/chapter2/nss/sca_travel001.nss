#include "prc_inc_util"

void main()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(OBJECT_SELF));
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 int nAmbush=GetLocalInt(GetModule(),"AMBUSHC");
 int nRnd=d2();
 object oTrigA=GetObjectByTag("tg_transition301");
 object oTrigB=GetObjectByTag("tg_transition302");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oZag=GetObjectByTag("zagash001");
 int nHench=GetLocalInt(GetModule(),"HENCHQUESTA");
 object oShan=GetObjectByTag("shandar001");
 object oShanpt=GetObjectByTag("wp_shandar001");

 if (nAmbush >= 5)
  {
   nRnd=d6();
  }

 if (GetIsObjectValid(oShan) && !GetIsDead(oShan) && GetLocalInt(oShan,"PCTALK")==1)
  {
   SetLocalInt(GetObjectByTag("dashar001"),"SHANDAR",1);
   SetLocalInt(oShan,"PCTALK",2);
   AssignCommand(oShan,JumpToObject(oShanpt));
  }

 if (nHench==FALSE && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oTalu))
  {
   CreateObject(OBJECT_TYPE_CREATURE,"yuanti005",GetLocation(GetObjectByTag("wp_hnchambush002")));
   CreateObject(OBJECT_TYPE_CREATURE,"yuanti004",GetLocation(GetObjectByTag("wp_hnchambush003")));
   CreateObject(OBJECT_TYPE_CREATURE,"yuanti003",GetLocation(GetObjectByTag("wp_hnchambush004")));
   CreateObject(OBJECT_TYPE_CREATURE,"yuanti002",GetLocation(GetObjectByTag("wp_hnchambush005")));
   CreateObject(OBJECT_TYPE_CREATURE,"yuanti001",GetLocation(GetObjectByTag("wp_hnchambush006")));
   SetLocalString(GetObjectByTag("tg_hnchambush001"),"MYSPEAKER","yuanti005");
   SetLocalInt(GetModule(),"HENCHQUESTA",TRUE);
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_hnchambush001")));
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
  }

 else if (nHench==FALSE && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oSnaj))
  {
   CreateObject(OBJECT_TYPE_CREATURE,"hunter001",GetLocation(GetObjectByTag("wp_hnchambush002")));
   CreateObject(OBJECT_TYPE_CREATURE,"hunter002",GetLocation(GetObjectByTag("wp_hnchambush003")));
   CreateObject(OBJECT_TYPE_CREATURE,"hunter003",GetLocation(GetObjectByTag("wp_hnchambush004")));
   CreateObject(OBJECT_TYPE_CREATURE,"hirekill001",GetLocation(GetObjectByTag("wp_hnchambush005")));
   CreateObject(OBJECT_TYPE_CREATURE,"hirekill001",GetLocation(GetObjectByTag("wp_hnchambush006")));
   SetLocalString(GetObjectByTag("tg_hnchambush001"),"MYSPEAKER","hunter001");
   SetLocalInt(GetModule(),"HENCHQUESTA",TRUE);
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_hnchambush001")));
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
  }

 else if (sArea != "ambushzone006" && nRnd == 2 && nDir == 1)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance005")));
   SetLocalInt(oTrigA,"NOGO",TRUE);
   SetLocalInt(oTrigB,"NOGO",FALSE);
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
  }

 else if (sArea != "ambushzone006" && nRnd == 2 && nDir == 2)
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance006")));
   SetLocalInt(oTrigB,"NOGO",TRUE);
   SetLocalInt(oTrigA,"NOGO",FALSE);
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
  }

 else
  {
   AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_gateexit002")));
   SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+7);
   DelayCommand(3.0,FloatingTextStringOnCreature("After about a week of travel, you eventually reach your destination.",oPC));
   PRCForceRest(oPC);

   if (GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oTalu))
    PRCForceRest(oTalu);

   if (GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oSnaj))
    PRCForceRest(oSnaj);

   if (GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oBar))
    PRCForceRest(oBar);

   if (GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel))
    PRCForceRest(oKel);

   if (GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oChel))
    PRCForceRest(oChel);

   if (GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oZag))
    PRCForceRest(oZag);
  }
}
