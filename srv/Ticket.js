const cds = require('@sap/cds');

module.exports = async (srv) => 
{        
    // Using CDS API      
    const Ticket = await cds.connect.to("Ticket"); 
      srv.on('READ', 'ServiceRequestCollection', req => Ticket.run(req.query)); 
}