const model = require("../model/model")

function getGenresArray(genresText) {
    let arr = genresText.split(",")
    return arr
}

exports.searchingBook = async(req, res) => {
    res.json(await model.searchingBook(req.params.searchBook))
}
exports.searchingBookByGenres = async(req, res)=> {
    res.json(await model.searchingBookByGenres(req.params.book, getGenresArray(req.params.genres)))
}

exports.searchingCreator = async(req, res) => {
    res.json(await model.searchingCreator(req.params.creator))
}
exports.searchingCreatorByGenres = async(req, res)=> {
    res.json(await model.searchingCreatorByGenres(req.params.creator, getGenresArray(req.params.genres)))
}

exports.genres = async(req, res) => {
    res.json(await model.genres())
}
/*
exports.titleSearcherWithType = async(req, res) => {
    const title = req.params.title
    const type = req.params.type
    res.json(await model.titleSearch(title, type))
}

exports.titleSearcher = async(req, res) => {
    const title = req.params.title
    res.json(await model.titleSearch(title, ""))
}
*/
