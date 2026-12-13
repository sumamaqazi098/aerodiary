import 'package:flutter/material.dart';
import '../models/journey.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/app_button.dart';
import '../widgets/app_card.dart';
import '../widgets/app_text_field.dart';
import '../widgets/rating_stars.dart';
import '../widgets/section_title.dart';

/// Screen 2: add a journey, or edit one when [journey] is given. Nothing is saved yet.
class AddEditJourneyScreen extends StatefulWidget {
  final Journey? journey;
  final String? prefillTo;

  const AddEditJourneyScreen({super.key, this.journey, this.prefillTo});

  @override
  State<AddEditJourneyScreen> createState() => _AddEditJourneyScreenState();
}

class _AddEditJourneyScreenState extends State<AddEditJourneyScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _from;
  late final TextEditingController _to;
  late final TextEditingController _airline;
  late final TextEditingController _price;
  late final TextEditingController _meal;
  DateTime? _date;
  bool _dateError = false;
  int _seat = 3;
  int _crew = 3;
  int _comfort = 3;
  int _clean = 3;
  int _queues = 3;
  int _wifi = 3;
  int _food = 3;

  @override
  void initState() {
    super.initState();
    final j = widget.journey;
    _from = TextEditingController(text: j?.fromCode ?? '');
    _to = TextEditingController(text: j?.toCode ?? widget.prefillTo ?? '');
    _airline = TextEditingController(text: j?.airline ?? '');
    _price = TextEditingController(text: j?.price?.toString() ?? '');
    _meal = TextEditingController(text: j?.meal ?? '');
    if (j != null) {
      _date = j.date;
      _seat = j.seat;
      _crew = j.crew;
      _comfort = j.comfort;
      _clean = j.clean;
      _queues = j.queues;
      _wifi = j.wifi;
      _food = j.food;
    }
  }

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    _airline.dispose();
    _price.dispose();
    _meal.dispose();
    super.dispose();
  }

  String? _airportCode(String? v) {
    if (v == null || v.trim().length != 3) {
      return 'Enter a 3-letter airport code (e.g. KHI)';
    }
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateError = false;
      });
    }
  }

  void _save() {
    final valid = _formKey.currentState!.validate();
    setState(() => _dateError = _date == null);
    if (!valid || _date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fix the errors above')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Journey saved (demo only, nothing is stored yet)')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.journey != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Edit Journey' : 'Add Journey')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppTextField(
              controller: _from,
              label: 'From (airport code)',
              hint: 'KHI',
              icon: Icons.flight_takeoff,
              textCapitalization: TextCapitalization.characters,
              validator: _airportCode,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _to,
              label: 'To (airport code)',
              hint: 'DXB',
              icon: Icons.flight_land,
              textCapitalization: TextCapitalization.characters,
              validator: _airportCode,
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              child: InputDecorator(
                isEmpty: false,
                decoration: appInputDecoration(
                  label: 'Date',
                  icon: Icons.calendar_today,
                  errorText: _dateError ? 'Please pick a date' : null,
                ),
                child: Text(
                  _date == null ? 'Tap to choose a date' : formatDate(_date!),
                  style: AppTextStyles.body,
                ),
              ),
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _airline,
              label: 'Airline',
              hint: 'PIA',
              icon: Icons.airplane_ticket_outlined,
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Please enter the airline' : null,
            ),
            const SizedBox(height: 16),
            AppTextField(
              controller: _price,
              label: 'Ticket price in Rs (optional)',
              hint: '62000',
              icon: Icons.payments_outlined,
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                return int.tryParse(v.trim()) == null ? 'Price must be a number' : null;
              },
            ),
            const SizedBox(height: 16),
            const AppCard(
              margin: EdgeInsets.zero,
              child: Row(
                children: [
                  Icon(Icons.info_outline),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Distance and flight time will be filled in automatically from the airport list (Assignment 3).',
                      style: AppTextStyles.caption,
                    ),
                  ),
                ],
              ),
            ),
            const SectionTitle('Flight ratings'),
            RatingInput(label: 'Seat', value: _seat, onChanged: (v) => setState(() => _seat = v)),
            RatingInput(label: 'Crew', value: _crew, onChanged: (v) => setState(() => _crew = v)),
            RatingInput(label: 'Comfort', value: _comfort, onChanged: (v) => setState(() => _comfort = v)),
            const SectionTitle('Airport ratings'),
            RatingInput(label: 'Cleanliness', value: _clean, onChanged: (v) => setState(() => _clean = v)),
            RatingInput(label: 'Queues', value: _queues, onChanged: (v) => setState(() => _queues = v)),
            RatingInput(label: 'Wifi', value: _wifi, onChanged: (v) => setState(() => _wifi = v)),
            RatingInput(label: 'Food', value: _food, onChanged: (v) => setState(() => _food = v)),
            const SectionTitle('Food and photo'),
            AppTextField(
              controller: _meal,
              label: 'Meal you tried',
              hint: 'Chicken biryani (airport)',
              icon: Icons.restaurant,
            ),
            const SizedBox(height: 12),
            AppButton(
              label: 'Add photo',
              icon: Icons.photo_camera_outlined,
              variant: AppButtonVariant.outline,
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Camera and gallery will be connected in Assignment 3')),
              ),
            ),
            const SizedBox(height: 24),
            AppButton(label: 'Save journey', icon: Icons.check, onPressed: _save),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
