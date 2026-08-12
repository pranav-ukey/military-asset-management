import prisma from "./config/prisma.js";

try {
  await prisma.$connect();
  console.log("Prisma connected to PostgreSQL");
} catch (error) {
  console.error(error);
} finally {
  await prisma.$disconnect();
}