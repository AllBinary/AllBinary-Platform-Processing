/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.image.gui;

import java.awt.*;
import java.awt.image.BufferedImage;
import java.awt.image.RenderedImage;
import java.io.File;
import java.io.IOException;
import javax.imageio.ImageIO;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.media.image.ImageArrayRotationUtil;
import org.allbinary.media.image.ImageProcessedVisitor;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import javax.swing.DefaultComboBoxModel;
import javax.swing.JButton;
import javax.swing.JCheckBox;
import javax.swing.JComboBox;
import javax.swing.JLabel;
import javax.swing.JPanel;

public class RotationImageJPanel extends JPanel implements ImageProcessedVisitor {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private final CommonStrings commonStrings = CommonStrings.getInstance();

    private final ImageStrings imageStrings = ImageStrings.getInstance();

    private ImageProcessorInput imageProcessorInput;

    private BufferedImage result;

    public RotationImageJPanel(ImageProcessorInput imageProcessorInput) throws Exception {
        super();
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
    }

    public void process() {
        new Thread() {
                public void run() {
                    final LogUtil logUtil = LogUtil.getInstance();
                    try {
                        final String angleAsString = ((String) RotationImageJPanel.this.totalAngleJComboBox.getSelectedItem());
                        ImageArrayRotationUtil.getInstance().process(RotationImageJPanel.this.getImageProcessorInput(), angleAsString, RotationImageJPanel.this);
                    } catch (Exception e) {
                        logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                    }
                }

            }.start();
    }

    // <editor-fold defaultstate="collapsed" desc="Generated Code">//GEN-BEGIN:initComponents
    private void initComponents() {
        this.jPanel1 = new JPanel() {
                public void paint(Graphics graphics) {
                    if (RotationImageJPanel.this.result != null) {
                        graphics.drawImage(RotationImageJPanel.this.result, 0, 0, RotationImageJPanel.this.result.getWidth(null), RotationImageJPanel.this.result.getHeight(null), null);
                    }
                }

            };
        this.jPanel2 = new JPanel();
        this.jLabel1 = new JLabel();
        this.generateJButton = new JButton();
        this.totalAngleJComboBox = new JComboBox();
        this.jLabel3 = new JLabel();
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.jPanel3 = new JPanel();
        this.jLabel2 = new JLabel();
        org.jdesktop.layout.GroupLayout jPanel1Layout = new org.jdesktop.layout.GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 436, Short.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(0, 227, Short.MAX_VALUE));
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new ActionListener() {
                public void actionPerformed(ActionEvent evt) {
                    generateJButtonActionPerformed(evt);
                }

            });
        this.totalAngleJComboBox.setModel(new DefaultComboBoxModel(new String[] {this.commonStrings.UP, this.commonStrings.DOWN, "-90", "90"}));
        this.totalAngleJComboBox.addActionListener(new ActionListener() {
                public void actionPerformed(ActionEvent evt) {
                    totalAngleJComboBoxActionPerformed(evt);
                }

            });
        this.jLabel3.setText("Total Angle:");
        //writeOverOriginalJCheckBox.setSelected(true);
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        org.jdesktop.layout.GroupLayout jPanel2Layout = new org.jdesktop.layout.GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(8, 8, 8).add(jLabel1).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(jLabel3).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(writeOverOriginalJCheckBox).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(generateJButton).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel2Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.BASELINE).add(jLabel1).add(generateJButton).add(totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add(jLabel3).add(writeOverOriginalJCheckBox)));
        this.jLabel2.setText("Results:");
        org.jdesktop.layout.GroupLayout jPanel3Layout = new org.jdesktop.layout.GroupLayout(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(jLabel2).addContainerGap(377, Short.MAX_VALUE)));
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(jLabel2));
        org.jdesktop.layout.GroupLayout layout = new org.jdesktop.layout.GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, jPanel2, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().addContainerGap().add(jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().add(jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.UNRELATED).add(jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap(org.jdesktop.layout.LayoutStyle.RELATED).add(jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
    }

    // </editor-fold>//GEN-END:initComponents
    private void generateJButtonActionPerformed(ActionEvent evt) {
        // TODO add your handling code here:
        this.process();
    }

    //GEN-LAST:event_generateJButtonActionPerformed
    private void totalAngleJComboBoxActionPerformed(ActionEvent evt) {
    }

    // Variables declaration - do not modify//GEN-BEGIN:variables
    private JButton generateJButton;

    private JLabel jLabel1;

    private JLabel jLabel2;

    private JLabel jLabel3;

    private JPanel jPanel1;

    private JPanel jPanel2;

    private JPanel jPanel3;

    private JComboBox totalAngleJComboBox;

    private JCheckBox writeOverOriginalJCheckBox;

    // End of variables declaration//GEN-END:variables
    public ImageProcessorInput getImageProcessorInput() {
        return this.imageProcessorInput;
    }

    public void setImageProcessorInput(ImageProcessorInput imageProcessorInput) {
        this.imageProcessorInput = imageProcessorInput;
    }

    public void visit(final BufferedImage generatedBufferedImage, final String name, final int index) throws IOException {
        this.result = generatedBufferedImage;
        //);
        this.getParent().repaint();
        File file = this.imageProcessorInput.getFiles()[index];
        if (!this.writeOverOriginalJCheckBox.isSelected()) {
            String filePath = file.getAbsolutePath();
            int extensionIndex = filePath.indexOf(this.imageStrings.PNG_EXTENSION);
            filePath = new StringMaker().append(filePath.substring(0, extensionIndex)).append(CommonSeps.getInstance().UNDERSCORE).append(name).append(this.imageStrings.PNG_EXTENSION).toString();
            file = new File(filePath);
        }
        final boolean isWritten = ImageIO.write(((RenderedImage) RotationImageJPanel.this.result), imageStrings.PNG, file);
        this.logUtil.putF("File: " + file + " Wrote: " + isWritten, this, this.commonStrings.RUN);
    }

}


