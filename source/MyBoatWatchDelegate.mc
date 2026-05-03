import Toybox.Lang;
import Toybox.WatchUi;

class MyBoatWatchDelegate extends WatchUi.BehaviorDelegate {

    function initialize() {
        BehaviorDelegate.initialize();
    }

    function onMenu() as Boolean {
        WatchUi.pushView(new Rez.Menus.MainMenu(), new MyBoatWatchMenuDelegate(), WatchUi.SLIDE_UP);
        return true;
    }

    function onPreviousPage() as Boolean {
        return changeDay(-1);
    }

    function onNextPage() as Boolean {
        return changeDay(1);
    }

    function changeDay(delta) {
        if (getApp().changeSelectedTideIndex(delta)) {
            WatchUi.requestUpdate();
        }

        return true;
    }

}