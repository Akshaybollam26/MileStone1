const cds = require('@sap/cds');

module.exports = async (srv) => {
  // Using CDS API      
  const ZAPI_SALES_ORDER_SRV = await cds.connect.to("ZAPI_SALES_ORDER_SRV");

  srv.on('READ', 'A_SalesOrder', req => ZAPI_SALES_ORDER_SRV.run(req.query));
  srv.on('READ', 'A_SalesOrderItem', req => ZAPI_SALES_ORDER_SRV.run(req.query));
  srv.on('CREATE', 'A_SalesOrder', async (req) => {
    return ZAPI_SALES_ORDER_SRV.send({
      method: 'POST',
      path: 'A_SalesOrder',
      data: req.data,
      csrf: true,
      headers: {
        'X-Requested-With': 'XMLHttpRequest'
      }
    });
  });
  srv.on('READ', 'Configuration', async req => {
    req.reply({
      IsManager: req.user.is('IsManager') //admin is the role, which for example is also used in @requires annotation
    });
  });
  srv.on('READ', 'SalesOrderApproval', async (req, next) => {

    const SalesOrderApproval = await next();
    if (!SalesOrderApproval) return SalesOrderApproval;
    await Promise.all(
      (Array.isArray(SalesOrderApproval) ? SalesOrderApproval : [SalesOrderApproval])
        .map(async o =>
          o.salesOrderID &&
          (o.salesOrder = await ext
            .run(
              SELECT.one
                .from('ZAPI_SALES_ORDER_SRV.A_SalesOrder')
                .where({ SalesOrder: o.salesOrderID })
            )
            .catch(e => console.error(e)))
        )
    );

    return SalesOrderApproval;
  });
  // this.before('CREATE', SalesOrderApproval, async (req) => {
  //   req.data.createdBy = req.user.id;
  //   req.data.status = req.data.status || 'Pending';
  // });

  // this.on('Approve', SalesOrderApproval, async (req)=>{

  //   const {SalesOrderID} = req.params[0];
  //   console.log(SalesOrderID)
  // })

  srv.on('Approve', 'A_SalesOrder', async (req) => {
    const { SalesOrder } = req.params[0];

    const check = await SELECT.one
      .from('SalesOrderApproval')
      .where({ SalesOrderID: SalesOrder });
    await UPDATE('SalesOrderApproval')
      .set({ approvalStatus: 'Approved' })
      .where({ SalesOrderID: SalesOrder });

    return req.notify({ message: 'Approved successfully' });
  });
  srv.on('Reject', 'A_SalesOrder', async(req)=>{
    const{SalesOrder} = req.params[0];
        const check = await SELECT.one
      .from('SalesOrderApproval')
      .where({ SalesOrderID: SalesOrder });
    await UPDATE('SalesOrderApproval')
      .set({ approvalStatus: 'Rejected' })
      .where({ SalesOrderID: SalesOrder });
    return req.notify({ message: 'Rejected successfully' });
  })
}