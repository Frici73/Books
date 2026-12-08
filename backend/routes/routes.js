const controller = require("../controller/controller")
const express = require("express")
const router = express.Router()

router.get("/search/book/:book", controller.searchingBook)
router.get("/search/book/:book/:genres", controller.searchingBookByGenres)
router.get("/search/creator/:creator", controller.searchingCreator)
router.get("/search/creator/:creator/:genres", controller.searchingCreatorByGenres)
router.get("/genres", controller.genres)

module.exports = router
