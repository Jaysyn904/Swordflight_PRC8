void main()
{
 object oRockA=GetNearestObjectByTag("pl_rockstrblk001");
 object oRockB=GetNearestObjectByTag("pl_rockstrblk002");

 SetLocalInt(oRockA,"PCTALK",1);
 SetLocalInt(oRockB,"PCTALK",1);
}
