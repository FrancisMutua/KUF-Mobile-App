import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../utils/constants.dart';
import 'loading.dart';

class ApprovalsWidget extends StatefulWidget {
  const ApprovalsWidget({super.key});

  @override
  State<ApprovalsWidget> createState() => _ApprovalsWidgetState();
}

class _ApprovalsWidgetState extends State<ApprovalsWidget> {
  late Future<List<ApprovalItem>> _approvalsFuture;

  @override
  void initState() {
    super.initState();
    _approvalsFuture = fetchApprovalRequests();
  }

  Future<List<ApprovalItem>> fetchApprovalRequests() async {
    try {
      // Replace with your actual API or data-fetching logic
      await Future.delayed(const Duration(seconds: 2)); // Simulating delay
      return List.generate(
        8,
            (index) => ApprovalItem(
          documentNo: 'DOC-$index',
          amountLcy: '1000',
          dateTimeSentForApproval: DateTime.now(),
        ),
      );
    } catch (e) {
      throw Exception('Failed to fetch approval requests');
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ApprovalItem>>(
      future: _approvalsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingScreen(information: 'Fetching approvals');
        } else if (snapshot.hasError) {
          return Center(
            child: Text(snapshot.error.toString() ?? 'Something went wrong'),
          );
        } else if (snapshot.hasData) {
          List<ApprovalItem> approvals = snapshot.data!;
          if (approvals.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/not_found.png',
                    height: 200,
                  ),
                  kSBox20V,
                  const Text(
                    'You have no approval requests at the moment or you are not authorized as an approver.',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kSBox20V,
              Text(
                'Approval Requests',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(
                color: kprimaryGreen,
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: approvals.length,
                  itemBuilder: (ctx, index) {
                    int reverseIndex = approvals.length - 1 - index;
                    ApprovalItem item = approvals[reverseIndex];
                    return GestureDetector(
                      onTap: () {
                        // Implement navigation or action on tap
                        Navigator.of(context)
                            .pushNamed('/approve-claim', arguments: item);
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
                                'Document no. ${item.documentNo}',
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
                                    'Amount: ${item.amountLcy}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  Text(
                                    'Submitted on: ${item.dateTimeSentForApproval != null ? DateFormat('dd/MM/yyyy').format(item.dateTimeSentForApproval!) : ''}',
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
        return const SizedBox.shrink();
      },
    );
  }
}

class ApprovalItem {
  final String? documentNo;
  final String? amountLcy;
  final DateTime? dateTimeSentForApproval;

  ApprovalItem({
    required this.documentNo,
    required this.amountLcy,
    required this.dateTimeSentForApproval,
  });
}

