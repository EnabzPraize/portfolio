import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../mock_data/mock_trips.dart';
import '../../models/trip_model.dart';
import '../../providers/trip_provider.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_text_field.dart';

class AddEditTripDialog extends StatefulWidget {
  final TripModel? existingTrip;

  const AddEditTripDialog({super.key, this.existingTrip});

  @override
  State<AddEditTripDialog> createState() => _AddEditTripDialogState();
}

class _AddEditTripDialogState extends State<AddEditTripDialog> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _companyController;
  late TextEditingController _vehicleNameController;
  late TextEditingController _vehicleNumberController;
  late TextEditingController _departureCityController;
  late TextEditingController _departureTerminalController;
  late TextEditingController _destinationCityController;
  late TextEditingController _destinationTerminalController;
  late TextEditingController _priceController;

  TransportType _transportType = TransportType.bus;
  DateTime _departureTime = DateTime.now().add(const Duration(days: 1, hours: 8));
  DateTime _arrivalTime = DateTime.now().add(const Duration(days: 1, hours: 14));

  @override
  void initState() {
    super.initState();
    final t = widget.existingTrip;
    _companyController = TextEditingController(text: t?.companyName ?? '');
    _vehicleNameController = TextEditingController(text: t?.vehicleName ?? 'Executive Coach');
    _vehicleNumberController = TextEditingController(text: t?.vehicleNumber ?? 'TRP-101-NG');
    _departureCityController = TextEditingController(text: t?.departureCity ?? 'Abuja');
    _departureTerminalController = TextEditingController(text: t?.departureTerminal ?? 'Utako Terminal, Abuja');
    _destinationCityController = TextEditingController(text: t?.destinationCity ?? 'Lagos');
    _destinationTerminalController = TextEditingController(text: t?.destinationTerminal ?? 'Jibowu Terminal, Lagos');
    _priceController = TextEditingController(text: t != null ? '${t.basePrice.toInt()}' : '25000');
    if (t != null) {
      _transportType = t.transportType;
      _departureTime = t.departureTime;
      _arrivalTime = t.arrivalTime;
    }
  }

  @override
  void dispose() {
    _companyController.dispose();
    _vehicleNameController.dispose();
    _vehicleNumberController.dispose();
    _departureCityController.dispose();
    _departureTerminalController.dispose();
    _destinationCityController.dispose();
    _destinationTerminalController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (_formKey.currentState!.validate()) {
      final tripProvider = context.read<TripProvider>();
      final price = double.tryParse(_priceController.text) ?? 20000.0;
      final duration = _arrivalTime.difference(_departureTime);

      final seats = _transportType == TransportType.bus
          ? MockTrips.generateBusSeats(price)
          : MockTrips.generateTrainSeats(price);

      final newTrip = TripModel(
        id: widget.existingTrip?.id ?? 'trp_${DateTime.now().millisecondsSinceEpoch}',
        companyName: _companyController.text.trim(),
        transportType: _transportType,
        vehicleName: _vehicleNameController.text.trim(),
        vehicleNumber: _vehicleNumberController.text.trim(),
        departureCity: _departureCityController.text.trim(),
        departureTerminal: _departureTerminalController.text.trim(),
        destinationCity: _destinationCityController.text.trim(),
        destinationTerminal: _destinationTerminalController.text.trim(),
        departureTime: _departureTime,
        arrivalTime: _arrivalTime,
        duration: duration.isNegative ? const Duration(hours: 6) : duration,
        basePrice: price,
        amenities: ['AC', 'USB Charging', 'Reclining Seats', 'Security Tracking'],
        seats: widget.existingTrip?.seats ?? seats,
        totalSeats: seats.length,
      );

      if (widget.existingTrip == null) {
        await tripProvider.addTrip(newTrip);
      } else {
        await tripProvider.updateTrip(newTrip);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(widget.existingTrip == null ? 'Trip created successfully!' : 'Trip updated successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existingTrip != null;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 650),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isEdit ? 'Edit Trip Schedule' : 'Create New Trip',
                      style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const Divider(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Transport Type
                        Text('Transport Category', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            ChoiceChip(
                              avatar: const Icon(Icons.directions_bus, size: 16),
                              label: const Text('Bus'),
                              selected: _transportType == TransportType.bus,
                              selectedColor: AppColors.primary,
                              labelStyle: TextStyle(color: _transportType == TransportType.bus ? Colors.white : AppColors.textPrimary),
                              onSelected: (_) => setState(() => _transportType = TransportType.bus),
                            ),
                            const SizedBox(width: 10),
                            ChoiceChip(
                              avatar: const Icon(Icons.train, size: 16),
                              label: const Text('Train'),
                              selected: _transportType == TransportType.train,
                              selectedColor: AppColors.primary,
                              labelStyle: TextStyle(color: _transportType == TransportType.train ? Colors.white : AppColors.textPrimary),
                              onSelected: (_) => setState(() => _transportType = TransportType.train),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),

                        AppTextField(
                          label: 'Transport Company Name *',
                          hintText: 'e.g. GIG Mobility or Nigerian Railway Corp',
                          controller: _companyController,
                          validator: (v) => Validators.validateRequired(v, 'Company Name'),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: AppTextField(
                                label: 'Vehicle Name',
                                controller: _vehicleNameController,
                                hintText: 'e.g. Executive Marcopolo',
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AppTextField(
                                label: 'Vehicle Number',
                                controller: _vehicleNumberController,
                                hintText: 'e.g. ABC-123-XY',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: AppTextField(
                                label: 'Departure City *',
                                controller: _departureCityController,
                                validator: (v) => Validators.validateRequired(v, 'Departure City'),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AppTextField(
                                label: 'Destination City *',
                                controller: _destinationCityController,
                                validator: (v) => Validators.validateRequired(v, 'Destination City'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          label: 'Departure Terminal Address',
                          controller: _departureTerminalController,
                          hintText: 'e.g. Utako Central Terminal',
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          label: 'Destination Terminal Address',
                          controller: _destinationTerminalController,
                          hintText: 'e.g. Jibowu Ultra-Modern Terminal',
                        ),
                        const SizedBox(height: 12),
                        AppTextField(
                          label: 'Base Ticket Price (₦) *',
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          validator: (v) => Validators.validateRequired(v, 'Price'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                AppButton(
                  text: isEdit ? 'Save Changes' : 'Create & Publish Trip',
                  onPressed: _handleSave,
                  variant: AppButtonVariant.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
