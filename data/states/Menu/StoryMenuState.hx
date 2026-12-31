var menuScale:Float;
var follow:Array<Float> = [0, 0];
var bg:FlxSprite;

var worldNames:Array<String> = ["DREAM LAND", "locked", "locked", "locked", "locked"];
var worldSongs:Array<Array<String>> = [["tutorial"], [], [], [], []];
var positions:Array<Array<Float>> = [[466.5, 194.8], [645.3, 198.3], [819.2, 195.8], [529.5, 368.6], [729.2, 364.6]];
var scale:Array<Array<Float>> = [[119.9,113.9], [119.9,112.9], [121.9,113.9], [115.9,111.9], [117.9,115.9]];
var menuItems:Array<Dynamic> = [];
var optionStart:Array<Array<Float>> = [];

var lsImgW = 1292.0;
var lsImgH = 584.0;

function create() {

    var canvasW = 1024;
	var canvasH = 657;
	menuScale = Math.max(FlxG.width / canvasW, FlxG.height / canvasH);
	var offsetX = (FlxG.width - canvasW * menuScale) / 2;
	var offsetY = (FlxG.height - canvasH * menuScale) / 2;

    bg = new FlxSprite();
	bg.loadGraphic(Paths.image("menus/storymode/levelselectbg"));
	bg.antialiasing = true;
	bg.scrollFactor.set();
	bg.scale.set(menuScale * 1.08, menuScale * 1.08);
	bg.updateHitbox();
	bgStartX = offsetX - (bg.width - canvasW * menuScale) / 2;
	bgStartY = offsetY - (bg.height - canvasH * menuScale) / 2;
	bg.setPosition(bgStartX, bgStartY);
	add(bg);

    for (i in 0...worldNames.length) {
        var name = worldNames[i];
        var option = createOption(name, offsetX + positions[i][0] * menuScale, offsetY + positions[i][1] * menuScale, i);
        menuItems.push({
            sprite: option,
            xIndex: 0,
            yIndex: i
        });
        optionStart.push([option.x, option.y]);
    }

}

function update(elapsed:Float) {
    if (FlxG.keys.justPressed.ESCAPE || FlxG.keys.justPressed.BACKSPACE) {
      FlxG.switchState(new ModState("Menu/CustomMainMenu"));
    }

    updateCameraFollow(elapsed);
    //updateOptions(elapsed);
}

function updateCameraFollow(elapsed) {
	var tx = ((FlxG.mouse.screenX / FlxG.width) - 0.5) * 42;
	var ty = ((FlxG.mouse.screenY / FlxG.height) - 0.5) * 28;
	follow[0] = FlxMath.lerp(follow[0], tx, Math.min(1, elapsed * 5.5));
	follow[1] = FlxMath.lerp(follow[1], ty, Math.min(1, elapsed * 5.5));
	bg.x = bgStartX + follow[0] * 0.45;
	bg.y = bgStartY + follow[1] * 0.45;
}

function createOption(name:String, x:Float, y:Float, i:Float):FlxSprite {
    var option = new FlxSprite(x, y);
    option.loadGraphic(Paths.image("menus/storymode/"+name));
    option.antialiasing = true;
    option.scrollFactor.set();
    option.scale.set(menuScale, menuScale);
    var bw = bg.width;
	var bh = bg.height;
    var sw = scale[i][0] * bw / lsImgW;
	var sh = scale[i][1] * bh / lsImgH;
    option.setGraphicSize(Math.floor(sw), Math.floor(sh));
    option.updateHitbox();
    option.x = option.x -260;
    add(option);
    return option;
}

function updateOptions(elapsed) {
    var i = 0;
    while (i < menuItems.length) {
        var option = menuItems[i].sprite;
        option.x = optionStart[i][0] + follow[0];
        option.y = optionStart[i][1] + follow[1];
        i++;
    }
}