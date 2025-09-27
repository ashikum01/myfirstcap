const cds =require('@sap/cds');
const { date } = require('@sap/cds/lib/core/classes');

class AdminService extends cds.ApplicationService{

    init(){

    const {Authors} = this.entities;

    this.before(['CREATE'|'UPDATE'],Authors,this.validateLideData);

    return super.init();
    }

    validateLideData(req){

        const {dateOfBirth,dateOfDeath} = req.data;

        if(!dateOfBirth || !dateOfDeath)
            
            {return;}

    const birth = new Date(dateOfBirth);
    const dead= new Date(dateOfDeath);

    if (dead < birth)
    {
               req.error('The date of death (${dateOfBirth}) is before the date of birth (${dateOfDeath})');
        
    }
    }

}

module.exports = AdminService;