/*  * AllBinary Open License Version 1  * Copyright (c) 2022 AllBinary  *   * By agreeing to this license you and any business entity you represent are  * legally bound to the AllBinary Open License Version 1 legal agreement.  *   * You may obtain the AllBinary Open License Version 1 legal agreement from  * AllBinary or the root directory of AllBinary's AllBinary Platform repository.  *   * Created By: Travis Berthelot  *   */
/* Generated Code Do Not Modify */
package org.allbinary.graphics.color;

import java.awt.*;

/**  *  * @author User  */
public class ColorUtil {
    private static final ColorUtil instance = new ColorUtil();

    /**      * @return the instance      */
    public static ColorUtil getInstance() {
        return ColorUtil.instance;
    }

    public boolean isGreyishOrWhiteLike(final Color color_) {
        //Grey/Black and Pastel/White do not have large deltas between RGB
        if (Math.abs(color_.getRed() - color_.getGreen()) > 20 || Math.abs(color_.getRed() - color_.getBlue()) > 20 || Math.abs(color_.getGreen() - color_.getBlue()) > 20) {
            return false;
        }
        return true;
    }

    public boolean isDark(final Color color_) {
        if (color_.getRed() < 0x77 && color_.getRed() < 0x77 && color_.getRed() < 0x77) {
            return true;
        }
        return false;
    }

}


