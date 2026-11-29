/* * AllBinary Open License Version 1 * Copyright (c) 2011 AllBinary *  * By agreeing to this license you and any business entity you represent are * legally bound to the AllBinary Open License Version 1 legal agreement. *  * You may obtain the AllBinary Open License Version 1 legal agreement from * AllBinary or the root directory of AllBinary's AllBinary Platform repository. *  * Created By: Travis Berthelot *  */
/* Generated Code Do Not Modify */
package org.allbinary.business.user.commerce.inventory.order;

import org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntity;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

//Retrieves a single order for a user
public class OrderHistoryFactory {
    protected final LogUtil logUtil = LogUtil.getInstance();

    //private static final String CLASSNAME = "org.allbinary.data.tables.OrderHistoryEntity";
    private OrderHistoryFactory() {
    }

    public static OrderHistory getInstance(String id) {
        final LogUtil logUtil = LogUtil.getInstance();
        try {
            //   = (OrderHistoryEntityInterface) InterfaceCastProxy.newInstance(object);
            OrderHistoryEntity orderHistoryEntityInterface = new OrderHistoryEntity();
            return ((OrderHistory) orderHistoryEntityInterface.getOrder(id));
        } catch (Exception e) {
            final CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR)) {
                logUtil.put(commonStrings.EXCEPTION, "OrderHistoryFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
    }

}


