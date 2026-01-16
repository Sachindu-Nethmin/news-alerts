
service class User {
    function init() {
    }

    resource function get name(string name) returns string {
        return name;
    }

    resource function get age(int age) returns int {
        return age;
    }
}

type NewUser record {|
    string name;
    int age;
|};
