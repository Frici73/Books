const sql = require("mysql2/promise")

const bookbiteDB = sql.createPool({
    host:'localhost',
    user:'root',
    password: '',
    database: 'bookbite'
})

module.exports = {
    /*
    titleSearch: async(title, type) => {
        if (type === "comic") {
            const [anything] = await bookbiteDB.query('SELECT u.userName AS "artist", c.title AS "title", c.audience AS "audience" FROM users AS u, comic as c WHERE (c.title LIKE CONCAT("%", ?, "%") AND u.id = c.creator);', [title])
            return anything
        }
        else if (type !== "") {
            const [anything] = await bookbiteDB.query('SELECT u.userName AS "artist", a.title AS "title", a.audience AS "audience" FROM users AS u, art AS a WHERE (a.title LIKE CONCAT("%", ?, "%") AND u.id = a.creator AND a.bookType = ?);', [title, type])
            return anything
        }
        else {
            let anything = []
            const [art] = await bookbiteDB.query('SELECT u.userName AS "artist", a.title AS "title", a.audience AS "audience", a.bookType AS "Type" FROM users AS u, art AS a WHERE (a.title LIKE CONCAT("%", ?, "%") AND u.id = a.creator);', [title]) 
            const [comic] = await bookbiteDB.query('SELECT u.userName AS "artist", c.title AS "title", c.audience AS "audience" FROM users AS u, comic as c WHERE (c.title LIKE CONCAT("%", ?, "%") AND u.id = c.creator);', [title])

            for (let i = 0; i < art.length; i++) {
                anything[anything.length] = art[i];
            }

            for (let i = 0; i < comic.length; i++) {
                let item = {};

                for (let key in comic[i]) {
                    item[key] = comic[i][key];
                }

                item.Type = "comic";

                anything[anything.length] = item;
            }
            return anything
        }
    }*/
}
