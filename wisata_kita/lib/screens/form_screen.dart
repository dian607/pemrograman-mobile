import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/destination_model.dart';
import '../providers/destination_provider.dart';

class FormScreen extends StatefulWidget {
  final Destination? destination;
  const FormScreen({super.key, this.destination});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nameCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _locCtrl;
  late TextEditingController _imgCtrl;
  late TextEditingController _ratingCtrl;
  late TextEditingController _priceCtrl; // Baru
  String _selectedCategory = 'Baru'; // Default kategori

  final List<String> _categories = ['Populer', 'Baru', 'Rekomendasi'];

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.destination?.name ?? '');
    _descCtrl = TextEditingController(text: widget.destination?.description ?? '');
    _locCtrl = TextEditingController(text: widget.destination?.location ?? '');
    _imgCtrl = TextEditingController(text: widget.destination?.imageUrl ?? '');
    _ratingCtrl = TextEditingController(text: widget.destination?.rating.toString() ?? '');
    _priceCtrl = TextEditingController(text: widget.destination?.price.toString() ?? '');
    
    if (widget.destination != null) {
      _selectedCategory = widget.destination!.category;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose(); _descCtrl.dispose(); _locCtrl.dispose();
    _imgCtrl.dispose(); _ratingCtrl.dispose(); _priceCtrl.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      final newDest = Destination(
        id: widget.destination?.id,
        name: _nameCtrl.text,
        description: _descCtrl.text,
        location: _locCtrl.text,
        imageUrl: _imgCtrl.text,
        rating: double.tryParse(_ratingCtrl.text) ?? 0.0,
        price: double.tryParse(_priceCtrl.text) ?? 0.0, // Simpan harga
        category: _selectedCategory, // Simpan kategori
      );

      final provider = Provider.of<DestinationProvider>(context, listen: false);
      
      if (widget.destination == null) {
        provider.addDestination(newDest);
      } else {
        provider.updateDestination(newDest);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        title: Text(
          widget.destination == null ? 'Tambah Wisata' : 'Edit Wisata',
          style: GoogleFonts.poppins(color: const Color(0xFF2D3142), fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel("Nama Destinasi"),
              _buildModernField(_nameCtrl, "cth: Pantai Kuta", Icons.landscape),
              
              _buildLabel("Lokasi"),
              _buildModernField(_locCtrl, "cth: Bali", Icons.location_on),
              
              _buildLabel("Kategori"),
              Container(
                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                 decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]
                 ),
                 child: DropdownButtonHideUnderline(
                   child: DropdownButton<String>(
                     value: _selectedCategory,
                     isExpanded: true,
                     items: _categories.map((String val) {
                       return DropdownMenuItem(value: val, child: Text(val, style: GoogleFonts.poppins()));
                     }).toList(),
                     onChanged: (val) => setState(() => _selectedCategory = val!),
                   ),
                 ),
              ),

              _buildLabel("Harga (Rp)"),
              _buildModernField(_priceCtrl, "150000", Icons.monetization_on, isNumber: true),

              _buildLabel("URL Gambar"),
              _buildModernField(_imgCtrl, "https://...", Icons.image),
              
              _buildLabel("Rating (0.0 - 5.0)"),
              _buildModernField(_ratingCtrl, "4.8", Icons.star, isNumber: true),
              
              _buildLabel("Deskripsi"),
              _buildModernField(_descCtrl, "Tulis deskripsi singkat...", Icons.description, maxLines: 4),

              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4B7B9A),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text(
                    "Simpan Data",
                    style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 16),
      child: Text(text, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: const Color(0xFF2D3142))),
    );
  }

  Widget _buildModernField(TextEditingController ctrl, String hint, IconData icon, {bool isNumber = false, int maxLines = 1}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))
        ]
      ),
      child: TextFormField(
        controller: ctrl,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        maxLines: maxLines,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.poppins(color: Colors.grey[400], fontSize: 14),
          prefixIcon: Icon(icon, color: Colors.grey[400]),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(20),
        ),
        validator: (val) => val!.isEmpty ? 'Wajib diisi' : null,
      ),
    );
  }
}