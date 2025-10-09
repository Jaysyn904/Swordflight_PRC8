void main()
{
 object oPC=GetEnteringObject();
 int nSpawn=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");
 int nRemove=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zarala");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSpawn=GetObjectByTag("monkspawn001");
 location lSpawn=GetLocation(oSpawn);
 object oFlame=GetNearestObjectByTag("FlameMedium",oSpawn);

 if (GetIsPC(oPC) && nSpawn >= 9 && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"firemonk001",lSpawn);
   MusicBattleChange(OBJECT_SELF,TRACK_BATTLE_LIZARDBOSS);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 else if (GetIsPC(oPC) && nRemove >= 5)
  {
   DestroyObject(oFlame);
   MusicBattleChange(OBJECT_SELF,TRACK_BATTLE_DESERT);
  }
}
