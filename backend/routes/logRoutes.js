const express = require("express");
const authenticateToken = require("../middlewares/authMiddleware");
const { getLogs } = require("../controllers/logController");

const router = express.Router();

router.get("/", authenticateToken, getLogs);

module.exports = router;