#include "x2_inc_toollib"

void main()
{
 object oPC=GetLastOpenedBy();
 object oReference=GetObjectByTag("wp_krakinnpt001");
 object oArea=GetArea(oReference);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nClass=GetLevelByClass(CLASS_TYPE_DRUID,oPC)+GetLevelByClass(CLASS_TYPE_RANGER,oPC);
 object oSharkA=GetObjectByTag("shark101");
 object oSharkB=GetObjectByTag("shark102");
 object oSharkC=GetObjectByTag("shark103");
 object oSharkD=GetObjectByTag("shark104");
 //object oSharkE=GetObjectByTag("shark105");

 if (nDone==FALSE)
  {
   TLChangeAreaGroundTiles(oArea,X2_TL_GROUNDTILE_WATER,5,5,1.9);

   if (nClass < 1)
    {
     SetIsTemporaryEnemy(oPC,oSharkA);
     SetIsTemporaryEnemy(oPC,oSharkB);
     SetIsTemporaryEnemy(oPC,oSharkC);
     SetIsTemporaryEnemy(oPC,oSharkD);
     //SetIsTemporaryEnemy(oPC,oSharkE);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
