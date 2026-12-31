import funkin.options.Options;
import flixel.text.FlxTextAlign;

var stageZoom = 0.58*1.15;
var shaderTime = 0.0;
var waterShader = null;
var vigShader = null;
var camSwirl = null;
var scoreText:FlxText;
var healthBarScript = importScript("data/scripts/Healthbar");
var morpho = new FlxSprite(1650, 0);
var DM = new FlxSprite(-968, -873 * 3);
var spawned = false;
var fall = false;
var animationPlayed = false;

function create() {
	defaultCamZoom = stageZoom;
	trace(":)");
}

function postCreate() {
	try { setupShaders(); } catch (e:Dynamic) {}
	try { addOverlay(); } catch (e:Dynamic) {}
	try { healthBarScript.call("setupHealthbar"); } catch (e:Dynamic) {}

	DM.loadGraphic(Paths.image("stages/dreamland/transition/DM"), true);
	DM.scale.set(0.25, 0.25);
	DM.frames = Paths.getFrames("stages/dreamland/transition/DM");
	DM.animation.addByPrefix("idle", "idle", 11, false);
	DM.animation.play("idle");
	add(DM);
}


function onStartCountdown(event) {
	dad.playAnim('turns', true);
}

//functions
function addOverlay() {
	var ov = new FlxSprite(-450, -520);
	ov.loadGraphic(Paths.image("stages/dreamland/overlay"));
	ov.antialiasing = true;
	ov.scrollFactor.set(1, 1);
	ov.cameras = [camGame];
	ov.scale.set(0.95, 0.95);
	ov.updateHitbox();
	PlayState.instance.add(ov);

	scoreText = new FlxText(0, 670, FlxG.width, "01234", 16);
	scoreText.setFormat(Paths.font("dream.ttf"), 64, 0xFFF8E800, "center");
	scoreText.color = 0xFFFFD700;
	PlayState.instance.add(scoreText);
	positionScoreText(0, 670);
}

function positionScoreText(x:Float, y:Float) {
	scoreText.cameras = [camHUD];
	scoreText.scrollFactor.set(0, 0);
	scoreText.setPosition(x, y);
}


function beatHit(curBeat) {
	healthBarScript.call("beatHit");

	if (curBeat == 170 && !spawned) {
		morpho.loadGraphic(Paths.image("stages/dreamland/morpho/morpho"), true, 0, 0);
		morpho.scale.set(0.5, 0.5);
		morpho.frames = Paths.getFrames("stages/dreamland/morpho/morpho");
		morpho.animation.addByPrefix("idle", "idle", 11, true);
		morpho.animation.play("idle");
		add(morpho);
		spawned = true;
	}

	if (curBeat >= 354 && !fall) {
		fall = true;
	}
}

function stepHit(step) {
	if (step >= 1539){
		vigShader.amount = FlxMath.lerp(vigShader.amount, 1.0, 0.0025);
		if (!(step > 1550))
		{
			camSwirl.uStrength = 0.0025;
		}
	}
	if (step >= 2752){
		camSwirl.uStrength = FlxMath.lerp(camSwirl.uStrength,  0.005, 0.005);
	}
	trace(camSwirl.uStrength+ " " + step);
}

function update(elapsed) {
	shaderTime += elapsed;
	if (waterShader != null) waterShader.uTime = shaderTime;
	if (camSwirl != null) camSwirl.uTime = FlxMath.roundDecimal(shaderTime,1);
	healthBarScript.call("updateIconBop", [elapsed]);
	scoreText.text = "" + Math.round(PlayState.instance.songScore/100);
	scoreText.alignment = FlxTextAlign.CENTER;
	scoreText.setFormat(Paths.font("dream.ttf"), 64, 0xFFF8E800, "center");

	if (spawned) {
		morpho.y = -200 + Math.cos(shaderTime * 2) * 50;
		morpho.x -= shaderTime / 35;
	}
	if (fall) {
		if (!animationPlayed) {
			DM.animation.play("idle");
			animationPlayed = true;
		}
		DM.y = FlxMath.lerp(DM.y, -873, 0.5);
	}

}

function setupShaders() {
	try {
		if (Options.gameplayShaders == false)
			return;
	} catch (e:Dynamic) {}

	waterShader = new CustomShader("dreamWater");
	waterShader.uTime = 0.0;
	waterShader.uStrength = 0.006;
	waterShader.uSpeed = 1.7;

	stage.getSprite("water").shader = waterShader;

	vigShader = new CustomShader("dreamVignette");
	vigShader.amount = 0.45;


	camSwirl = new CustomShader("dreamWind");
	camSwirl.uTime = 0.0;
	camSwirl.uStrength = 0.0;

	camGame.addShader(vigShader);
	camGame.addShader(camSwirl);
}