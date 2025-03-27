import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/loan_model.dart';
import '../services/loans_service.dart';
import '../utils/constants.dart';
import 'loading.dart';

class ApprovalsWidget extends StatefulWidget {
  const ApprovalsWidget({super.key});

  @override
  State<ApprovalsWidget> createState() => _ApprovalsWidgetState();
}

class _ApprovalsWidgetState extends State<ApprovalsWidget> {
  List<LoanModel> _approvalsList = [];
  bool _isLoading = true;
  final User? currentUser = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    fetchApprovalRequests(); // Fetch data when widget initializes
  }

  Future<void> fetchApprovalRequests() async {
    try {
      final approvals = await LoansService().fetchLoansApprovals();
      setState(() {
        _approvalsList = approvals!;
        _isLoading = false; // Mark as loaded
      });
    } catch (e) {
      setState(() {
        _isLoading = false; // Stop loading in case of an error
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to fetch approvals: $e')),
      );
    }
  }

  Future<void> _approveLoan(String currentStage, String loanId) async {
    try {
      String? status;
      String? nextStage;

      if (currentStage == "Last") {
        status = "Approved";
      } else if (currentStage == "First") {
        nextStage = "Second";
      } else if (currentStage == "Second") {
        nextStage = "Last";
      } else if (currentStage == "Last") {
        nextStage = "Completed";
      }

      Map<String, dynamic> updateData = {
        if (status != null) 'status': status,
        if (nextStage != null) 'approvalStage': nextStage,
        'dateOfApproval': DateTime.now(),
      };

      await LoansService().updateLoan(loanId, updateData);

      // Refresh approvals after updating
      fetchApprovalRequests();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Loan approved successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Approval failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const LoadingScreen(information: 'Fetching approvals');
    }

    if (_approvalsList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            kSBox20V,
            const Text(
              'You have no approval requests at the moment or you are not authorized as an approver.',
              style: TextStyle(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Approval Requests',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const Divider(color: kprimaryGreen),
        Expanded(
          child: ListView.builder(
            itemCount: _approvalsList.length,
            itemBuilder: (ctx, index) {
              int reverseIndex = _approvalsList.length - 1 - index;
              LoanModel item = _approvalsList[reverseIndex];

              return GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Confirm Approval'),
                      content: const Text(
                          'Are you sure you want to approve this request?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            Navigator.of(context).pop();
                            await _approveLoan(
                              item.approvalStage ?? '',
                              item.id ?? '',
                            );
                          },
                          child: const Text(
                            'Approve',
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    kSBox10V,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.hourglass_bottom_outlined,
                          color: Colors.orange,
                        ),
                        kSBox10H,
                        Text(
                          'Amount: ${item.amount}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Status: ${item.status}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: item.status?.toLowerCase() == 'Approved'
                                    ? Colors.green
                                    : item.status?.toLowerCase() == 'Pending'
                                    ? Colors.orange
                                    : item.status?.toLowerCase() == 'Rejected'
                                    ? Colors.red
                                    : Colors.black,
                              ),
                            ),
                            Text(
                              'Name: ${item.requesterName}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              'Submitted on: ${item.dateOfApplication != null ? DateFormat('dd/MM/yyyy').format(item.dateOfApplication!) : ''}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    kSBox10V,
                    const Divider(),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
