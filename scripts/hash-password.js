const bcrypt = require('bcryptjs');

async function hashPassword() {
  const password = 'password123';
  const hash = await bcrypt.hash(password, 10);
  console.log('Hashed password for "password123":');
  console.log(hash);
  console.log('\nUse this SQL to update all users:');
  console.log(`UPDATE user SET password = '${hash}';`);
}

hashPassword();
