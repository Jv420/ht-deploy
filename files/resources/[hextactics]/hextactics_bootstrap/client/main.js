const BRAND = GetConvar('ht:brand', 'Delfzijl | HexTactics');

const notify = (message) => {
  SetNotificationTextEntry('STRING');
  AddTextComponentSubstringPlayerName(message);
  DrawNotification(false, false);
};

RegisterNetEvent('hextactics:bootstrap:receiveStatus', (status) => {
  if (!status || typeof status !== 'object') return;

  const missing = Array.isArray(status.missing) ? status.missing.length : 0;
  const conflicts = Array.isArray(status.conflicts) ? status.conflicts.length : 0;

  notify(`~b~${BRAND}~s~ | Ontbrekend: ${missing} | Conflicten: ${conflicts}`);
});

RegisterCommand('htstatus', () => {
  if (IsNuiFocused()) return;
  emitNet('hextactics:bootstrap:requestStatus');
}, false);
