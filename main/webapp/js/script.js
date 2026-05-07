const pages = {
  dashboard:      'Dashboard',
  approvals:      'Account approvals',
  accounts:       'All accounts',
  transactions:   'Transactions',
  loans:          'Loan requests',
  'loan-history': 'Loan history',
  employees:      'Employees',
  'create-emp':   'Create employee'
};

function nav(sec) {
  document.querySelectorAll('.nav-item').forEach(n => n.classList.remove('active'));
  const ni = document.querySelector(`[data-sec="${sec}"]`);
  if (ni) ni.classList.add('active');
  document.querySelectorAll('.section').forEach(s => s.classList.remove('active'));
  const target = document.getElementById('sec-' + sec);
  if (target) target.classList.add('active');
  document.getElementById('page-title').textContent = pages[sec] || sec;
}

document.querySelectorAll('.nav-item').forEach(n => {
  n.addEventListener('click', () => nav(n.dataset.sec));
});
