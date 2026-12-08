const sql = require("mysql2/promise")
const { searching } = require("../controller/controller")

const booksDB = sql.createPool({
    host:'localhost',
    user:'root',
    password: '',
    database: 'books'
})

module.exports = {
    genres: async()=>{
        return [await booksDB.query("SELECT genrename AS genre FROM genres")]
    },
    searchingBook: async(title, genres) => {
        
    },
    searchingBookByGenres: async(title, genres) => {
        
    },
    searchingCreator: async(name, genres) => {
        
    },
    searchingCreatorByGenres: async(name, genres) => {
        
    }
}
