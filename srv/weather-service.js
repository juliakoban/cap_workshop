const cds = require('@sap/cds')

module.exports = class weatherService extends cds.ApplicationService {
  init() {

    const { Voivodeships } = cds.entities('weatherService')

    this.before('READ', Voivodeships, async (req) => {
      console.log('Before read')
    })

    this.after('READ', Voivodeships, async (voivodeships, req) => {
      console.log('After READ Voivodeships')
    })

    // this.before(['CREATE', 'UPDATE'], Cities, async (req) => {
    //   console.log('Before CREATE/UPDATE Cities', req.data)
    // })
    // this.after('READ', Cities, async (cities, req) => {
    //   console.log('After READ Cities', cities)
    // })
    // this.before(['CREATE', 'UPDATE'], Temperatures, async (req) => {
    //   console.log('Before CREATE/UPDATE Temperatures', req.data)
    // })
    // this.after('READ', Temperatures, async (temperatures, req) => {
    //   console.log('After READ Temperatures', temperatures)
    // })
    // this.before(['CREATE', 'UPDATE'], Sources, async (req) => {
    //   console.log('Before CREATE/UPDATE Sources', req.data)
    // })
    // this.after('READ', Sources, async (sources, req) => {
    //   console.log('After READ Sources', sources)
    // })

    return super.init()
  }
}
