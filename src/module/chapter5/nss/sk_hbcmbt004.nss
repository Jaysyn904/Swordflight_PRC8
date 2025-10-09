void main()
{
 object oFoe=GetNearestCreature(CREATURE_TYPE_REPUTATION,REPUTATION_TYPE_ENEMY);
 vector vFoe=GetPosition(oFoe);
 float fSpwnA=vFoe.x+10.0;
 float fSpwnB=vFoe.x-10.0;
 float fSpwnC=vFoe.y+10.0;
 float fSpwnD=vFoe.y-10.0;
 location lSpwnA=Location(GetArea(OBJECT_SELF),Vector(fSpwnA,vFoe.y,vFoe.z),180.0);
 location lSpwnB=Location(GetArea(OBJECT_SELF),Vector(fSpwnB,vFoe.y,vFoe.z),0.0);
 location lSpwnC=Location(GetArea(OBJECT_SELF),Vector(vFoe.x,fSpwnC,vFoe.z),270.0);
 location lSpwnD=Location(GetArea(OBJECT_SELF),Vector(vFoe.x,fSpwnD,vFoe.z),90.0);
 int nCount=GetLocalInt(OBJECT_SELF,"CAVCOUNT");
 int nRnd=Random(2)+2;
 int nSpawn;

 if (!GetIsDead(OBJECT_SELF) && GetIsInCombat(OBJECT_SELF))
   {
    if (nCount < 1)
     {
      SpeakString("I've called for cavalry support. Hold on as long as you can.",TALKVOLUME_SHOUT);
      SetLocalInt(OBJECT_SELF,"CAVCOUNT",nCount+1);
     }

    else if (nCount==5 || nCount==11 || nCount==18)
     {
      for (nSpawn=1; nSpawn <= nRnd; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"goblin020",lSpwnA);
        }

     for (nSpawn=1; nSpawn <= nRnd; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"goblin015",lSpwnB);
        }

     for (nSpawn=1; nSpawn <= nRnd; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"goblin015",lSpwnC);
        }

     for (nSpawn=1; nSpawn <= nRnd; nSpawn++)
        {
         CreateObject(OBJECT_TYPE_CREATURE,"goblin015",lSpwnD);
        }

      if (nCount < 12)
        SpeakString("There are more patrols nearby I can still call in. We can win this!",TALKVOLUME_SHOUT);

      FloatingTextStringOnCreature("A group of goblin worg-riders suddenly appears!",OBJECT_SELF,FALSE);
      SetLocalInt(OBJECT_SELF,"CAVCOUNT",nCount+1);
     }

    else
     {
      SetLocalInt(OBJECT_SELF,"CAVCOUNT",nCount+1);
     }
   }

 ExecuteScript("nw_c2_default1", OBJECT_SELF);
}
