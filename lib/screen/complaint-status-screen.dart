import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ComplaintStatusScreen extends StatefulWidget {
  const ComplaintStatusScreen({super.key});

  @override
  State<ComplaintStatusScreen> createState() => _ComplaintStatusScreenState();
}

class _ComplaintStatusScreenState extends State<ComplaintStatusScreen> {
  final TextEditingController _refIdController = TextEditingController();
  bool _isTracked = false;
  bool _isLoading = false;
  Map<String, dynamic>? _complaintDetails;

  // Sample complaint data - In real app, this would come from API
  final Map<String, Map<String, dynamic>> _sampleComplaints = {
    'REF12345': {
      'status': 'Under Investigation',
      'statusColor': Colors.orange,
      'statusIcon': Icons.hourglass_top,
      'date': '2026-07-15',
      'type': 'Drug Dealing',
      'location': 'Chennai',
      'description': 'Suspected drug dealing activity in the area',
    },
    'REF67890': {
      'status': 'Resolved',
      'statusColor': Colors.green,
      'statusIcon': Icons.check_circle,
      'date': '2026-07-10',
      'type': 'Drug Manufacturing',
      'location': 'Coimbatore',
      'description': 'Illegal drug manufacturing unit discovered',
    },
    'REF24680': {
      'status': 'Pending Review',
      'statusColor': Colors.blue,
      'statusIcon': Icons.pending_actions,
      'date': '2026-07-14',
      'type': 'Drug Consumption',
      'location': 'Madurai',
      'description': 'Public drug consumption reported',
    },
  };

  void _trackComplaint() async {
    if (_refIdController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please enter your Reference ID',
            style: GoogleFonts.poppins(),
          ),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
      _isTracked = true;
      _complaintDetails = _sampleComplaints[_refIdController.text.trim().toUpperCase()];
      
      if (_complaintDetails == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Complaint not found. Please check your Reference ID.',
              style: GoogleFonts.poppins(),
            ),
            backgroundColor: Colors.red.shade700,
          ),
        );
        _isTracked = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Complaint Status',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A237E),
              Color(0xFF0D47A1),
              Color(0xFF01579B),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search Section
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1A237E).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.track_changes,
                              color: Color(0xFF1A237E),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Know Complaint Status',
                                style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF1A237E),
                                ),
                              ),
                              Text(
                                'புகார் நிலை',
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Reference ID Input
                      TextFormField(
                        controller: _refIdController,
                        decoration: InputDecoration(
                          labelText: 'Reference ID / குறிப்பு ஐடி',
                          hintText: 'Enter your Reference ID (e.g., REF12345)',
                          prefixIcon: const Icon(
                            Icons.numbers_outlined,
                            color: Color(0xFF1A237E),
                          ),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _refIdController.clear();
                              setState(() {
                                _isTracked = false;
                                _complaintDetails = null;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Track Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _trackComplaint,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: const Color(0xFF1A237E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.track_changes,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      'Track Complaint',
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Complaint Details Section
                if (_isTracked && _complaintDetails != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Status Header
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: (_complaintDetails!['statusColor'] as Color)
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                _complaintDetails!['statusIcon'] as IconData,
                                color: _complaintDetails!['statusColor'] as Color,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Status',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  Text(
                                    _complaintDetails!['status'] as String,
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                      color: _complaintDetails!['statusColor']
                                          as Color,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: (_complaintDetails!['statusColor'] as Color)
                                    .withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _complaintDetails!['status'] as String,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: _complaintDetails!['statusColor']
                                      as Color,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 24),

                        // Details
                        _buildDetailItem(
                          icon: Icons.numbers,
                          label: 'Reference ID',
                          value: _refIdController.text.trim().toUpperCase(),
                        ),
                        _buildDetailItem(
                          icon: Icons.calendar_today,
                          label: 'Date',
                          value: _complaintDetails!['date'] as String,
                        ),
                        _buildDetailItem(
                          icon: Icons.medical_services_outlined,
                          label: 'Type',
                          value: _complaintDetails!['type'] as String,
                        ),
                        _buildDetailItem(
                          icon: Icons.location_on_outlined,
                          label: 'Location',
                          value: _complaintDetails!['location'] as String,
                        ),
                        _buildDetailItem(
                          icon: Icons.description_outlined,
                          label: 'Description',
                          value: _complaintDetails!['description'] as String,
                          isLong: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    bool isLong = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFF1A237E).withOpacity(0.08),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF1A237E),
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: isLong ? 3 : 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _refIdController.dispose();
    super.dispose();
  }
}