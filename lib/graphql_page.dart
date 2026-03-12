import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLPage extends StatelessWidget {

  final HttpLink link = HttpLink(
    'https://graphqlzero.almansi.me/api',
  );

  GraphQLPage({super.key});

  @override
  Widget build(BuildContext context) {

    ValueNotifier<GraphQLClient> client = ValueNotifier(
      GraphQLClient(
        link: link,
        cache: GraphQLCache(),
      ),
    );

    return GraphQLProvider(
      client: client,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Usuarios GraphQL"),
          centerTitle: true,
        ),
        body: UserList(),
      ),
    );
  }
}

class UserList extends StatelessWidget {

  final String query = """
  {
    users(options: {paginate: {page: 1, limit: 10}}) {
      data {
        name
        email
      }
    }
  }
  """;

  @override
  Widget build(BuildContext context) {

    return Query(
      options: QueryOptions(
        document: gql(query),
      ),

      builder: (QueryResult result, {fetchMore, refetch}) {

        if (result.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (result.hasException) {
          return Center(child: Text(result.exception.toString()));
        }

        List users = result.data?['users']['data'];

        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {

            return Card(
              margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              elevation: 4,
              child: ListTile(
                leading: CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(
                  users[index]['name'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(users[index]['email']),
              ),
            );

          },
        );
      },
    );
  }
}