console.log('Simple test running...');

async function test() {
  console.log('Test function started');

  try {
    const prisma = require('@prisma/client');
    console.log('Prisma imported');

    const client = new prisma.PrismaClient();
    console.log('Prisma client created');

    const symptoms = await client.symptom.findMany();
    console.log(`Found ${symptoms.length} symptoms`);

    await client.$disconnect();
    console.log('Disconnected');
  } catch (error) {
    console.error('Error:', error.message);
  }
}

test();
