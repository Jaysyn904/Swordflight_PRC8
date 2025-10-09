void main()
{
 object oPC=GetPCSpeaker();
 object oRockA=GetObjectByTag("pl_rockstrblk001");
 object oRockB=GetObjectByTag("pl_rockstrblk002");
 object oRockC=GetObjectByTag("pl_rockstrblk003");
 object oRockD=GetObjectByTag("pl_rockstrblk004");
 object oRockE=GetObjectByTag("pl_rockstrblk005");
 object oRockF=GetObjectByTag("pl_rockstrblk006");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=80+d6();
 int nReward=nXP-nPenalty;
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);

 if (nReward < 1)
  {
   nReward=1;
  }

 GiveXPToCreature(oPC,nReward);

 if (sID=="001" || sID=="002")
  {
   DestroyObject(oRockA,0.25);
   DestroyObject(oRockB,0.25);
  }

 else if (sID=="003" || sID=="004")
  {
   DestroyObject(oRockC,0.25);
   DestroyObject(oRockD,0.25);
  }

 else if (sID=="005" || sID=="006")
  {
   DestroyObject(oRockE,0.25);
   DestroyObject(oRockF,0.25);
  }
}
