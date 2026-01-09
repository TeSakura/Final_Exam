// YOUR CODE
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantCommentsForm extends StatefulWidget {
  final Restaurant restaurant;
  final VoidCallback onCommentAdded;

  const RestaurantCommentsForm({
    super.key,
    required this.restaurant,
    required this.onCommentAdded,
  });

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _feedbackController = TextEditingController();
  int _selectedRating = 0;
  int _charCount = 0;
  final int _maxChars = 50;

  bool _showRatingError = false;
  bool _showFeedbackError = false;

  @override
  void initState() {
    super.initState();
    _feedbackController.addListener(() {
      setState(() {
        _charCount = _feedbackController.text.length;
      });
    });
  }

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitForm() {
    setState(() {
      _showRatingError = false;
      _showFeedbackError = false;
    });

    bool hasError = false;

    if (_selectedRating == 0) {
      setState(() {
        _showRatingError = true;
      });
      hasError = true;
    }
    final feedback = _feedbackController.text.trim();
    if (feedback.isEmpty) {
      setState(() {
        _showFeedbackError = true;
      });
      hasError = true;
    }
    if (!hasError) {
      widget.restaurant.addComment('Anonymous User', feedback, _selectedRating);

      widget.onCommentAdded();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text(
          'How was your dinner?',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('0', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 4),

            const Text(
              'Any feedback?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: _showRatingError ? Colors.red : Colors.grey[300]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButton<int>(
                value: _selectedRating,
                isExpanded: true,
                underline: const SizedBox(),
                icon: const Icon(Icons.arrow_drop_down),
                items: List.generate(6, (index) {
                  return DropdownMenuItem<int>(
                    value: index,
                    child: Text(
                      index.toString(),
                      style: const TextStyle(fontSize: 16),
                    ),
                  );
                }),
                onChanged: (value) {
                  setState(() {
                    _selectedRating = value ?? 0;
                    _showRatingError = false;
                  });
                },
              ),
            ),

            if (_showRatingError) ...[
              const SizedBox(height: 8),
              const Text(
                'Must be entered',
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            ],

            const SizedBox(height: 24),
            const Text(
              'Comment',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),

            const Text('4', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 4),

            const Text(
              'Any feedback?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: _showFeedbackError ? Colors.red : Colors.grey[300]!,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  TextFormField(
                    controller: _feedbackController,
                    maxLines: 4,
                    maxLength: _maxChars,
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.all(16),
                      border: InputBorder.none,
                      hintText: 'Enter your feedback',
                      hintStyle: TextStyle(color: Colors.grey),
                    ),
                    style: const TextStyle(fontSize: 16),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        setState(() {
                          _showFeedbackError = false;
                        });
                      }
                    },
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Colors.grey[300]!, width: 1),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '$_charCount/$_maxChars',
                          style: TextStyle(
                            fontSize: 14,
                            color: _charCount > _maxChars
                                ? Colors.red
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (_showFeedbackError) ...[
              const SizedBox(height: 8),
              const Text(
                'Enter your feedback',
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            ],

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.main,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: _submitForm,
                child: const Text(
                  'COMMENT',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
