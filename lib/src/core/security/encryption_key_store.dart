abstract interface class EncryptionKeyStore {
  Future<bool> containsKey(String alias);

  Future<String?> readKey(String alias);

  Future<void> writeKey(String alias, String encodedKey);

  Future<void> deleteKey(String alias);
}
