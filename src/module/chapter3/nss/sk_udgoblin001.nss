//User-Defined Event for Hobgolin Chanter: % Chance to drop map pieces & other loot

#include "prc_class_const"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 int nCount=GetLocalInt(GetModule(),"GOBLINMAP");
 int nRndA=Random(11)+1+nCount; //10, 12
 int nRndB=Random(100)+1;
 int nRndC=Random(12)+11;
 object oPC=GetFirstPC();
 int nArc=0;
 int nRndD=Random(70)+1;
 int nRndE=Random(5)+1;
 object oKit;
 string sWand;

 switch (nRndE)
  {
   case 1:
   sWand="nw_wmgwn003"; //Wand of Fear
   break;

   case 2:
   sWand="nw_wmgwn005"; //Wand of Paralyzation
   break;

   case 3:
   sWand="nw_wmgwn007"; //Wand of Lightning
   break;

   case 4:
   sWand="nw_wmgwn002"; //Wand of Fire
   break;

   case 5:
   sWand="nw_wmgwn004"; //Wand of Missiles
   break;
  }

	if ((GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
		+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
		+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
		+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
		+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)) > 0)
			nArc=21;

	else if (GetLevelByClass(CLASS_TYPE_BARD,oPC)
			+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)		
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)		
			+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
			+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC) > 0)
				nArc=14;

 //Create Goblin map, probability decreases as more pieces found
 if (nUser==EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nRndA < 7 && nCount < 6)
    {
     object oMap=CreateItemOnObject("gobmap001");
     SetDroppableFlag(oMap,TRUE);
     SetLocalInt(GetModule(),"GOBLINMAP",nCount+1);
    }

  //Chance to create other random loot
   if (nRndB < 36)
    {
     object oPouchA=CreateItemOnObject("x0_it_mthnmisc15");
     SetDroppableFlag(oPouchA,TRUE);
    }

   else if (nRndB > 35 && nRndB < 56)
    {
     object oPouchB=CreateItemOnObject("goldpouch002");
     SetDroppableFlag(oPouchB,TRUE);
    }

   else if (nRndB > 55 && nRndB < 86)
    {
     object oPackA=CreateItemOnObject("potionpack001");
     SetDroppableFlag(oPackA,TRUE);
    }

   else if (nRndB > 85 && nRndB < 91)
    {
     object oPackB=CreateItemOnObject("nw_wammbu002",OBJECT_SELF,nRndC);
     SetDroppableFlag(oPackB,TRUE);
    }

   else if (nRndB > 90 && nRndB < 96)
    {
     object oRingA=CreateItemOnObject("nw_it_mring001");
     SetIdentified(oRingA,FALSE);
     SetDroppableFlag(oRingA,TRUE);
    }

    else if (nRndB > 95 && nRndB < 99)
     {
      object oRingB=CreateItemOnObject("nw_it_mring008");
      SetIdentified(oRingB,FALSE);
      SetDroppableFlag(oRingB,TRUE);
     }

    else if (nRndB==99)
     {
      object oRingC=CreateItemOnObject("nw_it_mring018");
      SetIdentified(oRingC,FALSE);
      SetDroppableFlag(oRingC,TRUE);
     }

    else if (nRndB==100)
     {
      object oHarp=CreateItemOnObject("nw_it_mmidmisc02"); //Harp of Haunting
      SetIdentified(oHarp,FALSE);
      SetDroppableFlag(oHarp,TRUE);
     }

    //Possibly create Wand, greately increased chance for Arcane Caster
    if (nRndD+nArc > 60)
     {
      object oWandE=CreateItemOnObject(sWand);
      SetIdentified(oWandE,FALSE);
      SetDroppableFlag(oWandE,TRUE);
     }

   //Chance to Create Medkit
   if (nRndE==5)
    {
     oKit=CreateItemOnObject("nw_it_medkit003");
     SetDroppableFlag(oKit,TRUE);
    }

   else if (nRndE==4)
    {
     oKit=CreateItemOnObject("nw_it_medkit002");
     SetDroppableFlag(oKit,TRUE);
    }

   else if (nRndE==3)
    {
     oKit=CreateItemOnObject("nw_it_medkit001");
     SetDroppableFlag(oKit,TRUE);
    }
  }
}
