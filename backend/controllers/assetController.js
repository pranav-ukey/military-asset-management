const prisma = require("../config/prisma");

const getDashboardMetrics = async (req, res) => {
  try {
    const { baseId, equipmentTypeId, startDate, endDate } = req.query;

    const baseFilter = baseId ? Number(baseId) : undefined;
    const equipmentFilter = equipmentTypeId
      ? Number(equipmentTypeId)
      : undefined;

    const dateStart = startDate ? new Date(`${startDate}T00:00:00`) : null;
    const dateEnd = endDate ? new Date(`${endDate}T23:59:59.999`) : null;

    const baseCondition = baseFilter ? { baseId: baseFilter } : {};
    const equipmentCondition = equipmentFilter
      ? { equipmentTypeId: equipmentFilter }
      : {};

    const purchaseBase = {
      ...baseCondition,
      ...equipmentCondition,
    };

    const transferInBase = {
      ...equipmentCondition,
      ...(baseFilter ? { destinationBaseId: baseFilter } : {}),
    };

    const transferOutBase = {
      ...equipmentCondition,
      ...(baseFilter ? { sourceBaseId: baseFilter } : {}),
    };

    const assignmentBase = {
      ...baseCondition,
      ...equipmentCondition,
    };

    const expenditureBase = {
      ...baseCondition,
      ...equipmentCondition,
    };

    const periodDate = dateStart && dateEnd
      ? { gte: dateStart, lte: dateEnd }
      : undefined;

    const beforeDate = dateStart
      ? { lt: dateStart }
      : undefined;

    const [
      purchases,
      transfersIn,
      transfersOut,
      assigned,
      expended,
      openingPurchases,
      openingTransfersIn,
      openingTransfersOut,
      openingAssigned,
      openingExpended,
    ] = await Promise.all([
      prisma.purchase.aggregate({
        where: {
          ...purchaseBase,
          ...(periodDate ? { date: periodDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.transfer.aggregate({
        where: {
          ...transferInBase,
          ...(periodDate ? { timestamp: periodDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.transfer.aggregate({
        where: {
          ...transferOutBase,
          ...(periodDate ? { timestamp: periodDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.assignment.aggregate({
        where: {
          ...assignmentBase,
          ...(periodDate ? { date: periodDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.expenditure.aggregate({
        where: {
          ...expenditureBase,
          ...(periodDate ? { date: periodDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.purchase.aggregate({
        where: {
          ...purchaseBase,
          ...(beforeDate ? { date: beforeDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.transfer.aggregate({
        where: {
          ...transferInBase,
          ...(beforeDate ? { timestamp: beforeDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.transfer.aggregate({
        where: {
          ...transferOutBase,
          ...(beforeDate ? { timestamp: beforeDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.assignment.aggregate({
        where: {
          ...assignmentBase,
          ...(beforeDate ? { date: beforeDate } : {}),
        },
        _sum: { quantity: true },
      }),

      prisma.expenditure.aggregate({
        where: {
          ...expenditureBase,
          ...(beforeDate ? { date: beforeDate } : {}),
        },
        _sum: { quantity: true },
      }),
    ]);

    const totalPurchases = purchases._sum.quantity || 0;
    const totalTransfersIn = transfersIn._sum.quantity || 0;
    const totalTransfersOut = transfersOut._sum.quantity || 0;
    const totalAssigned = assigned._sum.quantity || 0;
    const totalExpended = expended._sum.quantity || 0;

    const openingBalance = dateStart
      ? (openingPurchases._sum.quantity || 0) +
        (openingTransfersIn._sum.quantity || 0) -
        (openingTransfersOut._sum.quantity || 0) -
        (openingAssigned._sum.quantity || 0) -
        (openingExpended._sum.quantity || 0)
      : 0;

    const netMovement =
      totalPurchases +
      totalTransfersIn -
      totalTransfersOut;

    const closingBalance =
      openingBalance +
      netMovement -
      totalAssigned -
      totalExpended;

    res.json({
      openingBalance,
      purchases: totalPurchases,
      transfersIn: totalTransfersIn,
      transfersOut: totalTransfersOut,
      netMovement,
      assigned: totalAssigned,
      expended: totalExpended,
      closingBalance,
    });
  } catch (error) {
    res.status(500).json({
      error: error.message,
    });
  }
};

module.exports = { getDashboardMetrics };