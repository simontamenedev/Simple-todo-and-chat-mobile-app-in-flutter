import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Todos extends StatefulWidget {
  const Todos({super.key});

  @override
  State<Todos> createState() => _TodosState();
}

class _TodosState extends State<Todos> {
  final TextEditingController title = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController searchController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isGrid = false;
  String selectedColor = "#FF9800";
  String editingId = "";

  void clearForm() {
    title.clear();
    description.clear();
    selectedColor = "#FF9800";
    editingId = "";
  }

  @override
  void dispose() {
    title.dispose();
    description.dispose();
    searchController.dispose();
    super.dispose();
  }

  Color hexToColor(String hex) {
    hex = hex.replaceAll("#", "");
    return Color(int.parse("0xFF$hex"));
  }

  void openDialog({DocumentSnapshot? doc}) {
    if (doc != null) {
      title.text = doc["title"];
      description.text = doc["description"];
      selectedColor = doc["color"];
      editingId = doc.id;
    } else {
      clearForm();
    }

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(editingId.isEmpty ? "Add Todo" : "Edit Todo"),

          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: title,
                  decoration: const InputDecoration(
                    labelText: "Title",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: description,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: "Description",
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  children: [
                    colorBox("#FF9800"),
                    colorBox("#4CAF50"),
                    colorBox("#F44336"),
                    colorBox("#2196F3"),
                  ],
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () async {
                if (editingId.isEmpty) {
                  await FirebaseFirestore.instance.collection("todos").add({
                    "title": title.text,
                    "description": description.text,
                    "color": selectedColor,
                    "createdAt": Timestamp.now(),
                  });
                } else {
                  await FirebaseFirestore.instance
                      .collection("todos")
                      .doc(editingId)
                      .update({
                        "title": title.text,
                        "description": description.text,
                        "color": selectedColor,
                      });
                }

                Navigator.pop(context);
                clearForm();
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  Widget emp() {
      return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.inbox_outlined,
            size: 80,
            color: Colors.grey,
          ),
          SizedBox(height: 10),
          Text(
            "No Todos Yet",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Tap + to add your first todo",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );

  }

  Widget colorBox(String color) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: hexToColor(color),
          shape: BoxShape.circle,
          border: Border.all(
            color: selectedColor == color ? Colors.black : Colors.transparent,
            width: 2,
          ),
        ),
      ),
    );
  }

  void deleteTodo(String id) async {
    await FirebaseFirestore.instance.collection("todos").doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // TOP BAR
        Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  decoration: const InputDecoration(
                    hintText: "Search...",
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),

              IconButton(
                icon: Icon(isGrid ? Icons.list : Icons.grid_view),
                onPressed: () {
                  setState(() {
                    isGrid = !isGrid;
                  });
                },
              ),

              ElevatedButton(
                onPressed: () => openDialog(),
                child: const Text("Add"),
              ),
            ],
          ),
        ),

        // STREAM
        Expanded(
          child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection("todos")
                .orderBy("createdAt", descending: true)
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return emp();

              var docs = snapshot.data!.docs;

              // SEARCH FILTER
              String query = searchController.text.toLowerCase();
              docs = docs.where((doc) {
                return doc["title"].toLowerCase().contains(query);
              }).toList();

              return isGrid
                  ? GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                          ),
                      itemCount: docs.length,
                      itemBuilder: (_, i) => todoCard(docs[i]),
                    )
                  : ListView.builder(
                      itemCount: docs.length,
                      itemBuilder: (_, i) => todoCard(docs[i]),
                    );
            },
          ),
        ),
      ],
    );
  }

  Widget todoCard(DocumentSnapshot doc) {
    return Card(
      color: hexToColor(doc["color"]),
      child: ListTile(
        title: Text(doc["title"]),
        subtitle: Text(doc["description"]),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => openDialog(doc: doc),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => deleteTodo(doc.id),
            ),
          ],
        ),
      ),
    );
  }
}
