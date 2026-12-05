/* Generated Code Do Not Modify */
package org.allbinary.media.image;

import javax.microedition.lcdui.Image;
import org.allbinary.graphics.opengles.OpenGLUtil;
import org.allbinary.image.opengles.OpenGLESImage;
import org.allbinary.image.opengles.OpenGLESImageExclusionUtil;

/** Shares image operations between the SWT and OpenGL implementations. */
final class SwtOpenGLESImageBridge {
    private SwtOpenGLESImageBridge() {
    }

    protected static Image addImage(final OpenGLUtil util, final Image image) {
        return util.addImage(image);
    }

    protected static boolean isCustomScaling(final OpenGLESImageExclusionUtil util, final Image image) {
        return util.isCustomScaling(image);
    }

    protected static OpenGLESImage getOpenGLESImage(final Image image) {
        return ((OpenGLESImage) image);
    }

    protected static Image getBitmapImage(final OpenGLESImage image) {
        return image.openGLBitmap.getImage();
    }

    protected static Image asImage(final OpenGLESImage image) {
        return image;
    }

}


