/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.data.tables.user.commerce.money.payment;

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

public class PaymentEntityFactory {
    protected final LogUtil logUtil = LogUtil.getInstance();

    private static final PaymentEntityFactory instance = new PaymentEntityFactory();

    /**      * @return the instance      */
    public static PaymentEntityFactory getInstance() {
        return PaymentEntityFactory.instance;
    }

    //private final String CLASSNAME = "org.allbinary.data.tables.PaymentEntity";
    private PaymentEntityFactory() {
    }

    public PaymentEntity getPaymentEntityInstance() {
        try {
            //return (PaymentEntityInterface) InterfaceCastProxy.newInstance(object);
            return new PaymentEntity();
        } catch (Exception e) {
            final CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
    }

}


