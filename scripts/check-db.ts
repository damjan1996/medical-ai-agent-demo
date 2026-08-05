import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient({
  datasources: {
    db: {
      url: process.env.DIRECT_URL || process.env.DATABASE_URL,
    },
  },
});

async function main() {
  console.log('Checking database contents...\n');

  const medications = await prisma.medication.count();
  const symptoms = await prisma.symptom.count();
  const interactions = await prisma.drugInteraction.count();
  const customers = await prisma.customer.count();
  const sessions = await prisma.session.count();
  const conversations = await prisma.conversation.count();
  const messages = await prisma.message.count();

  console.log('=== Database Status ===');
  console.log(`Medications:     ${medications}`);
  console.log(`Symptoms:        ${symptoms}`);
  console.log(`Drug Interactions: ${interactions}`);
  console.log(`Customers:       ${customers}`);
  console.log(`Sessions:        ${sessions}`);
  console.log(`Conversations:   ${conversations}`);
  console.log(`Messages:        ${messages}`);
  console.log('=======================\n');
}

main()
  .catch(console.error)
  .finally(() => prisma.$disconnect());
