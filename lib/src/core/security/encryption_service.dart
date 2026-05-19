abstract interface class EncryptionService {
  Future<String> encryptString(String plaintext, {String? associatedData});

  Future<String> decryptString(String ciphertext, {String? associatedData});
}
