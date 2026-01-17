
type NewUser record {|
    string name;
    int age;
|};

type User record {|
    string id;
    string name;
    int age;
|};

type Users NewUser[];
