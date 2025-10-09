//Heavily modified version of NW_S0_AcidFogB.nss (On Exit)
//Debug Note: On exit scripts in custom AOEs seem not to work? (does not really matter in this case)

void main()
{
 object oTarget=GetExitingObject();
 int nRnd=d10();

 if (nRnd > 7 && GetIsPC(oTarget))
  FloatingTextStringOnCreature("You pass through a cloud of burning acid.",oTarget);
}

