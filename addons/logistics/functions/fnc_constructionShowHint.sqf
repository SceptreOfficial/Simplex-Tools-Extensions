#include "..\script_component.hpp"

private _alignment = [LLSTRING(seaLevel),LLSTRING(terrain)] select GVAR(placementAlignTerrain);
private _clipping = [LLSTRING(off),LLSTRING(on)] select GVAR(placementAllowClipping);
private _heightOffset = (round (GVAR(objectHeightOffset) * 100)) / 100;

[
	LLSTRING(confirm),
	LLSTRING(cancel),
	LLSTRING(rotateZ),
	[
		["shift",LLSTRING(rotateX)],
		["control",LLSTRING(rotateY)],
		["alt",format [LLSTRING(adjustHeight),_heightOffset]],
		["T",format [LLSTRING(alignmentMode),_alignment]],
		["C",format [LLSTRING(groundClippingMode),_clipping]]
	]
] call ace_interaction_fnc_showMouseHint;
