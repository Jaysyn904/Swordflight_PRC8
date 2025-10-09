//Setup Caravan Area for player's return after cutscene
void main()
{
 object oPC=GetExitingObject();
 object oZar=GetObjectByTag("zarala001");
 object oSaman=GetObjectByTag("Saman01");
 object oReference=GetObjectByTag("caravanjump001");
 int nPlaceA;
 int nPlaceB=1;
 location lPlacePoint=GetLocation(GetNearestObjectByTag("flameplace001",oReference,nPlaceB));
 location lKadath=GetLocation(GetObjectByTag("cutway002"));

 if (GetIsPC(oPC) && GetLocalInt(GetModule(),"CARAVAN") < 2)
  {
   SetModuleXPScale(4);
   SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
   AssignCommand(oZar,JumpToObject(GetObjectByTag("zarjump002")));
   AssignCommand(oSaman,JumpToObject(GetObjectByTag("samanjump002")));

   for (nPlaceA=1; nPlaceA<=20; nPlaceA++)
    {
     CreateObject(OBJECT_TYPE_PLACEABLE,"plc_flamelarge",lPlacePoint);
     nPlaceB++;
     lPlacePoint=GetLocation(GetNearestObjectByTag("flameplace001",oReference,nPlaceB));
    }

   /*int nKillA;
   int nKillB=1;
   object oDoomed=GetNearestCreature(CREATURE_TYPE_IS_ALIVE,TRUE,oReference,nKillB);

   for (nKillA=1; nKillA<=38; nKillA++)
    {
     if (oDoomed != OBJECT_INVALID)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oDoomed);
      }

     nKillB++;
     oDoomed=GetNearestCreature(CREATURE_TYPE_IS_ALIVE,TRUE,oReference,nKillB);
    }*/

   SetLocalInt(GetModule(),"CARAVAN",2);
   CreateObject(OBJECT_TYPE_CREATURE,"kadath001",lKadath);
  }
}
