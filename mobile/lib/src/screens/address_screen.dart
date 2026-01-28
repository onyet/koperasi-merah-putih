import 'package:flutter/material.dart';

class AddressScreen extends StatefulWidget {
  static const routeName = '/address';

  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _addressController;
  late TextEditingController _provinceController;
  late TextEditingController _cityController;
  late TextEditingController _districtController;
  late TextEditingController _villageController;
  late TextEditingController _postalCodeController;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController(text: 'Jl. Sudirman No. 123');
    _provinceController = TextEditingController(text: 'DKI Jakarta');
    _cityController = TextEditingController(text: 'Jakarta Pusat');
    _districtController = TextEditingController(text: 'Tanah Abang');
    _villageController = TextEditingController(text: 'Bendungan Hilir');
    _postalCodeController = TextEditingController(text: '10210');
  }

  @override
  void dispose() {
    _addressController.dispose();
    _provinceController.dispose();
    _cityController.dispose();
    _districtController.dispose();
    _villageController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alamat'),
        elevation: 1,
        actions: [
          TextButton(
            onPressed: _saveData,
            child: const Text('Simpan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Alamat Lengkap', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),

              _buildTextField(
                controller: _addressController,
                label: 'Alamat Lengkap',
                icon: Icons.home,
                maxLines: 3,
                validator: (value) => value?.isEmpty ?? true ? 'Alamat tidak boleh kosong' : null,
              ),

              _buildTextField(
                controller: _provinceController,
                label: 'Provinsi',
                icon: Icons.map,
                validator: (value) => value?.isEmpty ?? true ? 'Provinsi tidak boleh kosong' : null,
              ),

              _buildTextField(
                controller: _cityController,
                label: 'Kota/Kabupaten',
                icon: Icons.location_city,
                validator: (value) => value?.isEmpty ?? true ? 'Kota/Kabupaten tidak boleh kosong' : null,
              ),

              _buildTextField(
                controller: _districtController,
                label: 'Kecamatan',
                icon: Icons.location_on,
                validator: (value) => value?.isEmpty ?? true ? 'Kecamatan tidak boleh kosong' : null,
              ),

              _buildTextField(
                controller: _villageController,
                label: 'Kelurahan/Desa',
                icon: Icons.place,
                validator: (value) => value?.isEmpty ?? true ? 'Kelurahan/Desa tidak boleh kosong' : null,
              ),

              _buildTextField(
                controller: _postalCodeController,
                label: 'Kode Pos',
                icon: Icons.local_post_office,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Kode pos tidak boleh kosong';
                  if (value!.length != 5) return 'Kode pos harus 5 digit';
                  return null;
                },
              ),

              const SizedBox(height: 24),

              const Text('Ringkasan Alamat', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Text(
                  _getFullAddress(),
                  style: const TextStyle(fontSize: 14, height: 1.5),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: validator,
        onChanged: (_) => setState(() {}), // Update preview when text changes
      ),
    );
  }

  String _getFullAddress() {
    return '${_addressController.text}\n'
           '${_villageController.text}, ${_districtController.text}\n'
           '${_cityController.text}, ${_provinceController.text}\n'
           'Kode Pos: ${_postalCodeController.text}';
  }

  void _saveData() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Alamat berhasil disimpan')),
      );
      Navigator.of(context).pop();
    }
  }
}