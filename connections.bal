import ballerinax/kafka;

final kafka:Consumer kafkaConsumer = check new ("localhost:9092", autoCommit = false, checkCRCS = false, excludeInternalTopics = false, decoupleProcessing = false, validation = false, autoSeekOnValidationFailure = false);
final kafka:Producer kafkaProducer = check new ("localhost:9092", enableIdempotence = false);
