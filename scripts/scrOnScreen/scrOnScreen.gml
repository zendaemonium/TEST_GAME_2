function scrOnScreen(_offSet = 0){
    return scrOnScreen2D(_offSet, _offSet);
}

function scrOnScreen2D(_xOffset = 0, _yOffset = 0){
	var _viewX = camera_get_view_x(view_camera[0]);
    var _viewY = camera_get_view_y(view_camera[0]);
    var _viewW = camera_get_view_width(view_camera[0]) ;
    var _viewH = camera_get_view_height(view_camera[0]) ;
    
    if bbox_right < (_viewX - _xOffset){
        return false;    
    }
    
    if bbox_left > (_viewX + _viewW +_xOffset){
        return false;    
    }
    
    if bbox_bottom < (_viewY - _yOffset) {
        return 0;    
    }
    
    if bbox_top > (_viewY + _viewH + _yOffset) {
        return 0;    
    }
    
    return 1;
}

function scrInstanceOnScreen(_instance, _offset = 0){
    with _instance{
        return scrOnScreen(_offset)
    }
}