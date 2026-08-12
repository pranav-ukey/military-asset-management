const prisma = require("../config/prisma");
const bcrypt = require("bcryptjs");

async function main() {
  const base1 = await prisma.base.create({
    data: {
      name: "Fort Alpha",
      location: "Location Alpha",
    },
  });

  const base2 = await prisma.base.create({
    data: {
      name: "Fort Bravo",
      location: "Location Bravo",
    },
  });

  await prisma.equipmentType.createMany({
    data: [
      {
        name: "M4 Carbine",
        category: "WEAPON",
      },
      {
        name: "Humvee",
        category: "VEHICLE",
      },
      {
        name: "5.56mm Ammo",
        category: "AMMUNITION",
      },
    ],
  });

  const passwordHash = await bcrypt.hash("AdminPass123!", 10);
  const commanderHash = await bcrypt.hash("CommandPass123!", 10);
  const logisticsHash = await bcrypt.hash("LogisticsPass123!", 10);

  await prisma.user.createMany({
    data: [
      {
        username: "admin_user",
        passwordHash,
        role: "ADMIN",
        baseId: null,
      },
      {
        username: "commander_alpha",
        passwordHash: commanderHash,
        role: "BASE_COMMANDER",
        baseId: base1.id,
      },
      {
        username: "logistics_officer",
        passwordHash: logisticsHash,
        role: "LOGISTICS_OFFICER",
        baseId: base1.id,
      },
    ],
  });

  console.log("Seed data created successfully");
}

main()
  .catch((error) => {
    console.error(error);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });