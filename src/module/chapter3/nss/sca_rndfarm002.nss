void main()
{
 object oPC=GetPCSpeaker();
 string sDest=GetLocalString(OBJECT_SELF,"MYJUMP");
 location lDest=GetLocation(GetObjectByTag(sDest));
 location lSpwn=GetLocation(GetObjectByTag("wp_thorl005"));
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oServant=GetObjectByTag("thorlservant101");
 object oChest=GetObjectByTag("pl_rndfarmchest001");
 int nReady=GetLocalInt(oChest,"READY");
 int nCount=GetLocalInt(OBJECT_SELF,"COUNT")+1;
 int nRnd=d10()+nCount;
 int nDoneB=GetLocalInt(OBJECT_SELF,"RESTOCK");


 if (nDoneA==FALSE)
  {
   DestroyObject(oServant);
   CreateObject(OBJECT_TYPE_CREATURE,"servant003",lSpwn);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 if (nReady==FALSE && nRnd > 8 && nDoneB < 3)
  {
   SetLocalInt(oChest,"READY",TRUE);
   SetLocalInt(OBJECT_SELF,"RESTOCK",nDoneB+1);
  }

 SetLocalInt(OBJECT_SELF,"COUNT",nCount);
 AssignCommand(oPC,JumpToLocation(lDest));
}
