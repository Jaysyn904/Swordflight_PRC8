void main()
{
 object oPC=GetEnteringObject();
 location lgolem=GetLocation(GetObjectByTag("POST_ruingolem201"));
 location lfire=GetLocation(GetObjectByTag("fireelempt001"));
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"ruinfireelem001",lfire);
   CreateObject(OBJECT_TYPE_CREATURE,"ruingolem201",lgolem);

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
