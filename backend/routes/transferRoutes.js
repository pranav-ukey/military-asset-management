const express = require("express");
const authenticateToken = require("../middlewares/authMiddleware");
const { authorizeRoles } = require("../middlewares/rbacMiddleware");
const { createTransfer } = require("../controllers/transferController");

const router = express.Router();

router.post(
  "/",
  authenticateToken,
  authorizeRoles("ADMIN", "LOGISTICS_OFFICER"),
  createTransfer
);

module.exports = router;