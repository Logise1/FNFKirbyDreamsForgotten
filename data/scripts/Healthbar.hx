import funkin.options.Options;

var hbScale = 0.62;
var hbSlot:Array<Array<Float>> = [[300.0, 82.0], [418.0, 12.0]];
var hbWell:Array<Array<Float>> = [[65.0, 219.0, 738.0], [70.0]];
var hbWood:Array<Float> = [31.0, 175.0];
var hbText:Array<Float> = [0.0, 0.0, 0.0];
var downscroll:Int = 0;
var iconScale = 1.0;
var iconBopElapsed = -1.0;
var iconBopDuration = 0.16;

function setupHealthbar() {
	healthBarBG.loadGraphic(Paths.image("stages/dreamland/healthbar"));
	healthBarBG.antialiasing = true;
	downscroll = Options.downscroll;
	if (!downscroll)
		downscroll = -1;
	else
		downscroll = 1;
	healthBarBG.scale.set(hbScale, hbScale * -downscroll);
	trace(-downscroll);
	healthBarBG.updateHitbox();
	healthBarBG.offset.set(0, 0);
	healthBarBG.origin.set(0, 0);
	healthBarBG.x = (FlxG.width - healthBarBG.width) * 0.5;
	healthBarBG.y = FlxG.height - hbWood[1] * hbScale - 2 + Options.downscroll * -125 + !Options.downscroll * 3;

	var ps = PlayState.instance;
	ps.remove(healthBar, true);
	ps.remove(accuracyTxt, true);
	ps.remove(scoreTxt, true);
	ps.remove(missesTxt, true);

	iconScale = (120.0 / 1.25 * hbScale) / 150.0;
	iconP1.defaultScale = iconScale;
	iconP2.defaultScale = iconScale;
	iconP1.scale.set(iconScale, iconScale);
	iconP2.scale.set(iconScale, iconScale);
	iconP1.updateHitbox();
	iconP2.updateHitbox();

	try { PlayState.instance.updateIconPositions = placeHealthIcons; } catch (e:Dynamic) { trace(e); }
	try { updateIconPositions = placeHealthIcons; } catch (e:Dynamic) { trace(e); }
	placeHealthIcons();
}

function placeHealthIcons() {
	var well = hbWell[0][0] * hbScale;
	iconP2.x = healthBarBG.x + hbWell[0][1] * hbScale + (well - iconP2.width) * 0.5;
	iconP2.y = healthBarBG.y + hbWell[1][0] * hbScale + (well - iconP2.height) * 0.5 + Options.downscroll * 125;
	iconP1.x = healthBarBG.x + hbWell[0][2] * hbScale + (well - iconP1.width) * 0.5;
	iconP1.y = healthBarBG.y + hbWell[1][0] * hbScale + (well - iconP1.height) * 0.5 + Options.downscroll * 125;
	var p = healthBar.percent;
	iconP1.health = p / 100;
	iconP2.health = 1 - (p / 100);
}

function beatHit() {
	iconBopElapsed = 0.0;
}

function updateIconBop(elapsed) {
	var bopScale = 1.0;
	if (iconBopElapsed >= 0.0) {
		iconBopElapsed += elapsed;
		if (iconBopElapsed < iconBopDuration) {
			bopScale += 0.02 * Math.sin(Math.PI * iconBopElapsed / iconBopDuration);
		} else {
			iconBopElapsed = -1.0;
		}
	}
	iconP1.scale.set(iconScale * bopScale, iconScale * bopScale);
	iconP2.scale.set(iconScale * bopScale, iconScale * bopScale);
}
