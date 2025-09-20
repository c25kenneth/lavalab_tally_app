import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tally_app_lavalab/HomeScreens/AddMaterialScreen.dart';
import 'package:tally_app_lavalab/HomeScreens/FulfillmentScreen.dart';
import 'package:tally_app_lavalab/HomeScreens/ProductsPage.dart';
import 'package:tally_app_lavalab/HomeScreens/SettingsPage.dart';
import 'package:tally_app_lavalab/backend/FirebaseFunctions.dart';
import 'package:tally_app_lavalab/constants/AppColorScheme.dart';
import 'package:tally_app_lavalab/customWidgets/InventoryCard.dart';
import 'package:tally_app_lavalab/main.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum DrawerSection { materials, products, fulfillment, settings }

class _HomePageState extends State<HomePage> {
  DrawerSection currentSection = DrawerSection.materials;
  StreamSubscription<List<Map<String, dynamic>>>? _materialsSubscription;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _materialsSubscription?.cancel();
    super.dispose();
  }

  Future<void> _deleteMaterial(String materialId) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('materials')
          .doc(materialId)
          .delete();
      
      if (mounted) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(content: Text('Material deleted successfully')),
        // );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete material: $e')),
        );
      }
    }
  }

  Future<void> _updateMaterialQuantity(String materialId, int newQuantity) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;
      
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('materials')
          .doc(materialId)
          .update({'quantity': newQuantity});
      
      if (mounted) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(content: Text('Quantity updated successfully')),
        // );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update quantity: $e')),
        );
      }
    }
  }

  Future<bool?> _showDismissConfirmation(String materialName) async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Material', style: GoogleFonts.inter()),
        content: Text(
          'Are you sure you want to delete "$materialName"? This action cannot be undone.',
          style: GoogleFonts.inter(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey[700])),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('Delete', style: GoogleFonts.inter(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildMaterialCard(Map<String, dynamic> material) {
    return Dismissible(
      key: Key(material['id']),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.delete_outline, color: Colors.white, size: 24),
            SizedBox(width: 8),
            Text(
              'Delete',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      confirmDismiss: (direction) async {
        return await _showDismissConfirmation(material['name'] ?? 'this material');
      },
      onDismissed: (direction) {
        _deleteMaterial(material['id']);
      },
      child: CartItemDropdown(
        shirtSize: material["size"],
        shirtName: material['name'] ?? 'Unknown Material',
        shirtColor: material['color'] ?? 'White',
        startingQuantity: material['quantity'] ?? 0,
        imageURL: material["imageUrl"] ?? "emptyImage",
        onQuantityChanged: (newQuantity) {
          _updateMaterialQuantity(material['id'], newQuantity);
        },
      ),
    );
  }


  void _showDeleteConfirmation(String materialId, String materialName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Material', style: GoogleFonts.inter()),
        content: Text(
          'Are you sure you want to delete "$materialName"? This action cannot be undone.',
          style: GoogleFonts.inter(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey[700])),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _deleteMaterial(materialId);
            },
            child: Text('Delete', style: GoogleFonts.inter(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildMaterialsSection() {
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        children: [
          Text(
            "Materials / Blanks", 
            style: GoogleFonts.inter(fontSize: 22.5, letterSpacing: 2.0)
          ),
          const SizedBox(height: 25),
          
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseAuth.instance.currentUser != null
                  ? FirebaseFirestore.instance
                      .collection('users')
                      .doc(FirebaseAuth.instance.currentUser!.uid)
                      .collection('materials')
                      .orderBy('createdAt', descending: true)
                      .snapshots()
                  : null,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading materials',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          snapshot.error.toString(),
                          style: GoogleFonts.inter(color: Colors.grey[500]),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }
                
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.inventory_2_outlined, size: 64, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text(
                          'No materials yet',
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap the + button to add your first material',
                          style: GoogleFonts.inter(color: Colors.grey[500]),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                }
                
                return ListView.separated(
                  itemCount: snapshot.data!.docs.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final doc = snapshot.data!.docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    data['id'] = doc.id;
                    return _buildMaterialCard(data);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget getBody() {
    switch (currentSection) {
      case DrawerSection.materials:
        return _buildMaterialsSection();
      case DrawerSection.products:
        return ProductsPage();
      case DrawerSection.fulfillment:
        return FulfillmentScreen();
      case DrawerSection.settings:
        return SettingsPage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      drawer: Drawer(
        backgroundColor: Color.fromRGBO(253, 253, 253, 1),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                child: DrawerHeader(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundImage: AssetImage("assets/images/ProfilePic.png"),
                      ),
                      SizedBox(height: 10),
                      Text("Mo Ahmed", style: GoogleFonts.inter(color: Colors.black87, fontSize: 18)),
                      SizedBox(height: 5),
                      Text("moahmed@usc.edu", style: GoogleFonts.inter(color: Colors.grey, fontSize: 14))
                    ],
                  ),
                ),
              ),
              ListTile(
                leading: Image.asset("assets/images/icons/Materials Icon.png", color: currentSection == DrawerSection.materials ? primaryColor : Colors.grey[700]),
                title: Text('Materials', style: GoogleFonts.inter(color: currentSection == DrawerSection.materials ? primaryColor : Colors.grey[700])),
                tileColor: currentSection == DrawerSection.materials ? primaryColor.withOpacity(0.1) : Colors.transparent,
                onTap: () {
                  setState(() {
                    currentSection = DrawerSection.materials;
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Image.asset("assets/images/icons/Products Icon.png", color: currentSection == DrawerSection.products ? primaryColor : Colors.grey[700]),
                title: Text('Products', style: GoogleFonts.inter(color: currentSection == DrawerSection.products ? primaryColor : Colors.grey[700])),
                tileColor: currentSection == DrawerSection.products ? primaryColor.withOpacity(0.1) : Colors.transparent,
                onTap: () {
                  setState(() {
                    currentSection = DrawerSection.products;
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Image.asset("assets/images/icons/Orders Icon.png", color: currentSection == DrawerSection.fulfillment ? primaryColor : Colors.grey[700]),
                title: Text('Fulfillment', style: GoogleFonts.inter(color: currentSection == DrawerSection.fulfillment ? primaryColor : Colors.grey[700])),
                tileColor: currentSection == DrawerSection.fulfillment ? primaryColor.withOpacity(0.1) : Colors.transparent,
                onTap: () {
                  setState(() {
                    currentSection = DrawerSection.fulfillment;
                  });
                  Navigator.pop(context);
                },
              ),
              Spacer(),
              ListTile(
                leading: Icon(Icons.settings_outlined, color: currentSection == DrawerSection.settings ? primaryColor : Colors.grey[700]),
                title: Text('Settings', style: GoogleFonts.inter(color: currentSection == DrawerSection.settings ? primaryColor : Colors.grey[700])),
                tileColor: currentSection == DrawerSection.settings ? primaryColor.withOpacity(0.1) : Colors.transparent,
                onTap: () {
                  setState(() {
                    currentSection = DrawerSection.settings;
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.logout_outlined, color: Colors.redAccent),
                title: Text('Log Out', style: GoogleFonts.inter(color: Colors.redAccent)),
                onTap: () async {
                  await signOutUser(); 
                  Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => AuthWrapper()), (Route<dynamic> r) => false);
                },
              ),
              SizedBox(height: 40)
            ],
          ),
        ),
      ),
      floatingActionButton: (currentSection == DrawerSection.materials) ? FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => AddMaterialScreen())
          );
        },
        backgroundColor: primaryColor,
        child: Icon(Icons.add, color: Colors.white),
        tooltip: "Add New →",
      ) : SizedBox(),
      body: getBody(),
    );
  }
}