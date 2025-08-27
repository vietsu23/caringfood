import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../../../models/user.dart';

class SearchCustomerField extends StatefulWidget {
  final Function(User user) onUserSelected; // callback

  const SearchCustomerField({super.key, required this.onUserSelected});

  @override
  State<SearchCustomerField> createState() => _SearchCustomerFieldState();
}

class _SearchCustomerFieldState extends State<SearchCustomerField> {
  final TextEditingController _controller = TextEditingController();
  List<User> _searchResults = [];

  void _onSearchChanged(String query) {
    if (query.isEmpty) {
      setState(() => _searchResults = []);
      return;
    }
    final userProvider = context.read<UserProvider>();
    final results = userProvider.searchUsers(query);
    setState(() => _searchResults = results);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Số điện thoại khách hàng',
            suffixIcon: IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                Navigator.pushNamed(context, '/addCustomer');
              },
            ),
          ),
          keyboardType: TextInputType.phone,
          onChanged: _onSearchChanged,
        ),
        if (_searchResults.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
              ],
            ),
            constraints: const BoxConstraints(maxHeight: 200),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _searchResults.length + 1,
              itemBuilder: (context, index) {
                if (index < _searchResults.length) {
                  final user = _searchResults[index];
                  return ListTile(
                    leading: const Icon(Icons.person),
                    title: Text(user.username),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("SĐT: ${user.phone}"),
                        Text("Địa chỉ: ${user.address}"),
                      ],
                    ),
                    onTap: () {
                      _controller.text = user.phone;
                      setState(() => _searchResults = []);
                      widget.onUserSelected(
                        user,
                      ); // gửi user về CreateBillScreen
                    },
                  );
                } else {
                  return ListTile(
                    leading: const Icon(Icons.person_add),
                    title: const Text('Thêm khách hàng mới'),
                    onTap: () {
                      Navigator.pushNamed(context, '/addCustomer');
                    },
                  );
                }
              },
            ),
          ),
      ],
    );
  }
}
