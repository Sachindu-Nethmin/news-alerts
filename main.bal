import ballerina/graphql;
import ballerinax/kafka;

listener graphql:Listener graphqlListener = new (8080);

service /news on graphqlListener {
    resource function get users() returns kafka:TopicPartition[]|error {
        kafka:TopicPartition[] kafkaTopicpartition = check kafkaConsumer->getTopicPartitions("Users");
        return kafkaTopicpartition;

    }

    remote function registerUser(string name, int age) returns NewUser|error {
        NewUser newUser = {
            name: name,
            age: age
        };

        check kafkaProducer->send({
            topic: "Users",
            value: newUser
        });
        return newUser;

    }
}
