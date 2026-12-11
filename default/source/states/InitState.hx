package states;

import flixel.FlxG;
import flixel.FlxState;
import flixel.system.FlxSplash;
import flixel.util.FlxSignal;

class InitState extends FlxState
{
    public static var onPreload:FlxSignal = new FlxSignal();
    
    public override function create() {
        super.create();
        _onPreload();
        // Force the splash to play.
        #if (flixel >= "6.0.0")
        FlxG.switchState(() -> new FlxSplash(() -> new PlayState()));
        #else
        FlxSplash.nextState = PlayState;
        FlxG.switchState(new FlxSplash());
        #end
    }

    function _onPreload()
    {
        onPreload.dispatch();
        // Add preload code after this line!
    }
}