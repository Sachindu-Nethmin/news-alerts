import ballerina/graphql;
import ballerina/uuid;

listener graphql:Listener graphqlListener = new (8080);

service /news on graphqlListener {
    resource function get users() returns string[]|error {
        string[] stringResult = check kafkaConsumer->getAvailableTopics();
        return stringResult;

    }

    remote function registerUser(string name, int age) returns User|error {
        string id = uuid:createType1AsString();
        User user = {
            id: id,
            name: name,
            age: age
        };

        check kafkaProducer->send({
            topic: "Users",
            value: user
        });
        return user;

    }
}
