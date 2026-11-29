/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.media.image.analysis;

import java.awt.*;
import java.awt.image.BufferedImage;
import org.allbinary.graphics.color.ColorCacheFactory;
import org.allbinary.graphics.color.ColorCacheable;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonLabels;
import org.allbinary.string.CommonStrings;

public class ImageAnalysis {
    private static final ImageAnalysis instance = new ImageAnalysis();

    /**      * @return the instance      */
    public static ImageAnalysis getInstance() {
        return ImageAnalysis.instance;
    }

    protected final LogUtil logUtil = LogUtil.getInstance();

    private ImageAnalysis() {
    }

    public ImageAnalysisResults[] process(BufferedImage[] bufferedImageArray, ColorRangeInterface colorRangeInterface) throws Exception {
        final CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(CommonLabels.getInstance().START + colorRangeInterface.toString(), this, commonStrings.PROCESS);
        ImageAnalysisResults[] imageAnalysisResultsArray = new ImageAnalysisResults[bufferedImageArray.length];
        for (int index = 0; index < bufferedImageArray.length; index++) {
            imageAnalysisResultsArray[index] = ImageAnalysis.process(bufferedImageArray[index], colorRangeInterface);
        }
        return imageAnalysisResultsArray;
    }

    public static ImageAnalysisResults process(BufferedImage bufferedImage, ColorRangeInterface colorRangeInterface) throws Exception {
        ImageAnalysisResults imageAnalysisResults = new ImageAnalysisResults();
        long redTotal = 0;
        long greenTotal = 0;
        long blueTotal = 0;
        for (int indexY = 0; indexY < bufferedImage.getHeight(); indexY++) {
            for (int indexX = 0; indexX < bufferedImage.getWidth(); indexX++) {
                Integer keyInteger = Integer.valueOf(bufferedImage.getRGB(indexX, indexY));
                ColorCacheable colorCacheable = ((ColorCacheable) ColorCacheFactory.getInstance().get(keyInteger));
                Color color_ = colorCacheable.getColor();
                ImageAnalysis.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color_);
                ImageAnalysis.processImageColorResults(imageAnalysisResults.getImageColorResults(), colorRangeInterface, color_);
                redTotal += color_.getRed();
                greenTotal += color_.getGreen();
                blueTotal += color_.getBlue();
            }
        }
        long totalPixels = imageAnalysisResults.getImageColorRangeResults().getTotalPixelsChecked();
        final ColorAverage colorAverage = imageAnalysisResults.getImageColorResults().getColorAverage();
        colorAverage.setAvgRed(((float) redTotal) / totalPixels);
        colorAverage.setAvgGreen(((float) greenTotal) / totalPixels);
        colorAverage.setAvgBlue(((float) blueTotal) / totalPixels);
        return imageAnalysisResults;
    }

    private static void processColorRangeResults(ImageAnalysisResults imageAnalysisResults, ColorRangeInterface colorRangeInterface, Color color_) {
        if (colorRangeInterface.isInRange(color_)) {
            imageAnalysisResults.getImageColorRangeResults().addMatchingPixelsChecked();
        } else {
        }
        imageAnalysisResults.getImageColorRangeResults().addTotalPixelsChecked();
    }

    private static void processImageColorResults(ImageColorResults imageColorResults, ColorRangeInterface colorRangeInterface, Color color_) {
        if (color_.getRed() < imageColorResults.getColorRange().getMinRed()) {
            imageColorResults.getColorRange().setMinRed(color_.getRed());
        }
        if (color_.getGreen() < imageColorResults.getColorRange().getMinGreen()) {
            imageColorResults.getColorRange().setMinGreen(color_.getGreen());
        }
        if (color_.getBlue() < imageColorResults.getColorRange().getMinBlue()) {
            imageColorResults.getColorRange().setMinBlue(color_.getBlue());
        }
        if (color_.getRed() > imageColorResults.getColorRange().getMaxRed()) {
            imageColorResults.getColorRange().setMaxRed(color_.getRed());
        }
        if (color_.getGreen() > imageColorResults.getColorRange().getMaxGreen()) {
            imageColorResults.getColorRange().setMaxGreen(color_.getGreen());
        }
        if (color_.getBlue() > imageColorResults.getColorRange().getMaxBlue()) {
            imageColorResults.getColorRange().setMaxBlue(color_.getBlue());
        }
    }

}


