import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'disaster_model.dart';
import 'disaster_detail_page.dart';

void main() => runApp(
  const MaterialApp(
    home: DisasterListPage(),
    debugShowCheckedModeBanner: false,
  ),
);

class DisasterListPage extends StatefulWidget {
  const DisasterListPage({super.key});
  @override
  State<DisasterListPage> createState() => _DisasterListPageState();
}

class _DisasterListPageState extends State<DisasterListPage> {
  final String apiUrl = 'http://localhost:8000/api/disasters';

  Future<List<Disaster>> getDisasters() async {
    try {
      final res = await http.get(Uri.parse(apiUrl));
      if (res.statusCode == 200) {
        List data = json.decode(res.body);
        return data.map((item) => Disaster.fromJson(item)).toList();
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
    return [];
  }

  Future<void> addOrUpdate(Disaster d, {int? id}) async {
    final headers = {"Content-Type": "application/json"};
    final body = jsonEncode(d.toJson());
    if (id == null) {
      await http.post(Uri.parse(apiUrl), headers: headers, body: body);
    } else {
      await http.put(Uri.parse('$apiUrl/$id'), headers: headers, body: body);
    }
    setState(() {});
  }

  Future<void> delete(int id) async {
    await http.delete(Uri.parse('$apiUrl/$id'));
    setState(() {});
  }

  void showForm({Disaster? disaster}) {
    final cNama = TextEditingController(text: disaster?.nama ?? '');
    final cLevel = TextEditingController(text: disaster?.level ?? '');
    final cDesk = TextEditingController(text: disaster?.deskripsi ?? '');
    final cInst = TextEditingController(text: disaster?.instruksi ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          left: 24,
          right: 24,
          top: 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                disaster == null ? "Tambah Arsip Baru" : "Perbarui Arsip",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: cNama,
                decoration: InputDecoration(
                  labelText: "Nama Bencana",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: cLevel,
                decoration: InputDecoration(
                  labelText: "Level (Tinggi/Sedang/Rendah)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: cDesk,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Deskripsi",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: cInst,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Instruksi Keselamatan",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo[900],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    addOrUpdate(
                      Disaster(
                        nama: cNama.text,
                        level: cLevel.text,
                        deskripsi: cDesk.text,
                        instruksi: cInst.text,
                      ),
                      id: disaster?.id,
                    );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "SIMPAN ARSIP",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF1F4F9), Color(0xFFDFF1FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                centerTitle: false,
                title: const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    "Arsip Bencana Alam",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      height: 1.1,
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        onPressed: () => setState(() {}),
                        icon: const Icon(
                          Icons.refresh_rounded,
                          color: Colors.indigo,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              FutureBuilder<List<Disaster>>(
                future: getDisasters(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const SliverFillRemaining(
                      child: Center(child: Text("Belum ada arsip tersimpan.")),
                    );
                  }

                  return SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = snapshot.data![index];
                      final color = getDangerColor(item.level);
                      return Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: IntrinsicHeight(
                            child: Row(
                              children: [
                                Container(color: color, width: 10),
                                Expanded(
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.all(20),
                                    title: Text(
                                      item.nama,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 19,
                                      ),
                                    ),
                                    subtitle: Padding(
                                      padding: const EdgeInsets.only(top: 8.0),
                                      child: Text(
                                        item.level.toUpperCase(),
                                        style: TextStyle(
                                          color: color,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ),
                                    trailing: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(
                                          Icons.chevron_right_rounded,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                    onLongPress: () {
                                      // Menu cepat Hapus/Edit saat tekan lama
                                      _showActionMenu(item);
                                    },
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DisasterDetailPage(disaster: item),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }, childCount: snapshot.data!.length),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showForm(),
        backgroundColor: Colors.black,
        elevation: 10,
        label: const Text(
          "TAMBAH DATA",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
      ),
    );
  }

  void _showActionMenu(Disaster item) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit_rounded, color: Colors.blue),
            title: const Text("Edit Arsip"),
            onTap: () {
              Navigator.pop(context);
              showForm(disaster: item);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_rounded, color: Colors.red),
            title: const Text("Hapus Arsip"),
            onTap: () {
              Navigator.pop(context);
              delete(item.id!);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
