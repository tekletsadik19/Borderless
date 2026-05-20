import 'package:borderless/src/features/wallet/domain/wallet_models.dart';
import 'package:borderless/src/shared/domain/money.dart';

const walletSnapshot = WalletSnapshot(
  totalValueLabel: '\$1,184.40',
  availableValueLabel: '\$1,032.70',
  reservedValueLabel: '\$151.70',
  refreshLabel: 'Updated 2 min ago',
);

const walletAccounts = <WalletCurrencyAccount>[
  WalletCurrencyAccount(
    id: 'wallet-usd',
    currency: CurrencyCode('USD'),
    name: 'US Dollar',
    countryCode: 'US',
    availableBalance: Money(currency: CurrencyCode('USD'), amountMinor: 19800),
    reservedBalance: Money(currency: CurrencyCode('USD'), amountMinor: 9800),
    ledgerBalance: Money(currency: CurrencyCode('USD'), amountMinor: 29600),
  ),
  WalletCurrencyAccount(
    id: 'wallet-etb',
    currency: CurrencyCode('ETB'),
    name: 'Ethiopian Birr',
    countryCode: 'ET',
    availableBalance: Money(
      currency: CurrencyCode('ETB'),
      amountMinor: 2745000,
    ),
    reservedBalance: Money(currency: CurrencyCode('ETB'), amountMinor: 850000),
    ledgerBalance: Money(currency: CurrencyCode('ETB'), amountMinor: 3595000),
  ),
  WalletCurrencyAccount(
    id: 'wallet-eur',
    currency: CurrencyCode('EUR'),
    name: 'Euro',
    countryCode: 'EU',
    availableBalance: Money(currency: CurrencyCode('EUR'), amountMinor: 42000),
    reservedBalance: Money(currency: CurrencyCode('EUR'), amountMinor: 0),
    ledgerBalance: Money(currency: CurrencyCode('EUR'), amountMinor: 42000),
  ),
];

const walletCards = <WalletPaymentCard>[
  WalletPaymentCard(
    id: 'card-virtual-usd',
    nickname: 'Everyday Virtual',
    network: 'Mastercard',
    type: WalletCardType.virtual,
    status: WalletCardStatus.active,
    linkedCurrency: CurrencyCode('USD'),
    lastFour: '9142',
    cardholderName: 'AMINA STONE',
    expiryLabel: '08/29',
    monthlyLimit: Money(currency: CurrencyCode('USD'), amountMinor: 200000),
    monthlySpent: Money(currency: CurrencyCode('USD'), amountMinor: 84230),
  ),
  WalletPaymentCard(
    id: 'card-physical-usd',
    nickname: 'Travel Physical',
    network: 'Mastercard',
    type: WalletCardType.physical,
    status: WalletCardStatus.pendingActivation,
    linkedCurrency: CurrencyCode('USD'),
    lastFour: '4481',
    cardholderName: 'AMINA STONE',
    expiryLabel: '11/29',
    monthlyLimit: Money(currency: CurrencyCode('USD'), amountMinor: 350000),
    monthlySpent: Money(currency: CurrencyCode('USD'), amountMinor: 126400),
  ),
];

const walletCardActivities = <WalletCardActivity>[
  WalletCardActivity(
    cardId: 'card-virtual-usd',
    title: 'Urban Coffee',
    subtitle: 'London, UK',
    timeLabel: 'Today 10:24',
    amount: Money(currency: CurrencyCode('USD'), amountMinor: -680),
    status: WalletCardActivityStatus.approved,
    reference: 'AUT-8K19',
  ),
  WalletCardActivity(
    cardId: 'card-virtual-usd',
    title: 'Hotel pre-auth',
    subtitle: 'Card authorization hold',
    timeLabel: 'Today 07:18',
    amount: Money(currency: CurrencyCode('USD'), amountMinor: -9800),
    status: WalletCardActivityStatus.pending,
    reference: 'AUT-77Q2',
  ),
  WalletCardActivity(
    cardId: 'card-virtual-usd',
    title: 'Ride share',
    subtitle: 'Online payment',
    timeLabel: 'Yesterday 21:06',
    amount: Money(currency: CurrencyCode('USD'), amountMinor: -1840),
    status: WalletCardActivityStatus.approved,
    reference: 'AUT-2M41',
  ),
  WalletCardActivity(
    cardId: 'card-physical-usd',
    title: 'Card activation',
    subtitle: 'Courier delivery pending',
    timeLabel: 'May 19',
    amount: Money(currency: CurrencyCode('USD'), amountMinor: 0),
    status: WalletCardActivityStatus.pending,
    reference: 'CRD-4P90',
  ),
];
