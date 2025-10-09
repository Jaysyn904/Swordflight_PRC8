//Causes Slime to split into smaller slimes when physically attacked.
void main()
{
 int nRnd=Random(100)+1;
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 location lSelf=GetLocation(OBJECT_SELF);

 if (sID=="001" && nRnd < 81)
  {
   SpeakString("Striking the slime causes part of it to split off and become another dangerous slime.");
   CreateObject(OBJECT_TYPE_CREATURE,"regenooze002",lSelf,TRUE);
  }

 else if (sID=="002" && nRnd < 34)
  {
   SpeakString("Striking the slime causes part of it to split off and become another dangerous slime.");
   CreateObject(OBJECT_TYPE_CREATURE,"regenooze003",lSelf,TRUE);
  }

 else if (sID=="003" && nRnd < 6)
  {
   SpeakString("Striking the slime causes part of it to split off and become another dangerous slime.");
   CreateObject(OBJECT_TYPE_CREATURE,"regenooze003",lSelf,TRUE);
  }
}
