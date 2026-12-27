import 'package:openmls/openmls.dart';

const mlsCiphersuite = MlsCiphersuite.mls128DhkemX25519Aes128GcmSha256Ed25519;

MlsGroupConfig muonMlsGroupConfig() => MlsGroupConfig(
  ciphersuite: mlsCiphersuite,
  wireFormatPolicy: MlsWireFormatPolicy.ciphertext,
  useRatchetTreeExtension: true,
  maxPastEpochs: 150,
  paddingSize: 256,
  senderRatchetMaxOutOfOrder: 5,
  senderRatchetMaxForwardDistance: 20000,
  numberOfResumptionPsks: 0,
);
