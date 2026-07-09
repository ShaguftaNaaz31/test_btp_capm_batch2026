const cds = require('@sap/cds')

module.exports = class MyService extends cds.ApplicationService { init() {



  this.on ('anubhav', async (req) => {
    console.log('On anubhav', req.data)

    let myName = req.data.name;

    return `Welcome to CAP service, ${myName}!`
  })

  return super.init()
}}
