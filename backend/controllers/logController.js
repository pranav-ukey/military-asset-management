const prisma = require("../config/prisma");

const getLogs = async (req, res) => {
  try {
    const [purchases, transfers] = await Promise.all([
      prisma.purchase.findMany({
        include: {
          base: true,
          equipmentType: true,
        },
        orderBy: {
          date: "desc",
        },
      }),

      prisma.transfer.findMany({
        include: {
          sourceBase: true,
          destinationBase: true,
          equipmentType: true,
        },
        orderBy: {
          timestamp: "desc",
        },
      }),
    ]);

    res.json({
      purchases,
      transfers,
    });
  } catch (error) {
    res.status(500).json({
      error: error.message,
    });
  }
};

module.exports = { getLogs };