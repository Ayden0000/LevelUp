import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:levelup/app/data/user.model.dart';
import 'package:levelup/app/modules/useraccounts/controllers/useraccounts_controller.dart';

class UserWidget extends StatelessWidget {
  final UserModel user;
  final UseraccountsController controller = Get.find();

  UserWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Slidable(
        key: ValueKey(user.id),
        // Set action panes to be slightly visible by default
        startActionPane: ActionPane(
          motion: const StretchMotion(),
          extentRatio: 0.3, // Reveal part of the action pane
          children: [
            SlidableAction(
              onPressed: (context) => _showEditUserDialog(context, user),
              backgroundColor: const Color(0xFF8E2DE2),
              foregroundColor: Colors.white,
              icon: Icons.edit,
              label: 'Edit',
            ),
          ],
        ),
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          extentRatio: 0.3, // Reveal part of the action pane
          children: [
            SlidableAction(
              onPressed: (context) => _showDeleteConfirmation(context, user),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              icon: Icons.delete,
              label: 'Delete',
            ),
          ],
        ),
        child: Card(
          elevation: 2,
          child: Stack(
            children: [
              // Adding visual hint for sliding
              Positioned.fill(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 30,
                      color: const Color(0xFF8E2DE2).withOpacity(0.2),
                      child: const Icon(
                        Icons.arrow_circle_left,
                        color: Colors.white,
                      ),
                    ),
                    Container(
                      width: 30,
                      color: Colors.red.withOpacity(0.2),
                      child: const Icon(
                        Icons.arrow_circle_right,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: FancyShimmerImage(
                  height: size.width * 0.15,
                  width: size.width * 0.15,
                  errorWidget: const Icon(
                    Icons.dangerous,
                    color: Colors.red,
                    size: 28,
                  ),
                  imageUrl: user.imageUrl,
                  boxFit: BoxFit.fill,
                ),
                title: Text(user.username),
                subtitle: Text(user.email),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showEditUserDialog(BuildContext context, UserModel user) {
    final usernameController = TextEditingController(text: user.username);
    final phoneNumberController = TextEditingController(text: user.phoneNumber);
    final addressController = TextEditingController(text: user.address);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      "Edit User",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: usernameController,
                      decoration: const InputDecoration(labelText: "Username"),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: phoneNumberController,
                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: addressController,
                      decoration: const InputDecoration(labelText: "Address"),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        child: const Text("Cancel"),
                        onPressed: () {
                          Get.back();
                        },
                      ),
                      ElevatedButton(
                        child: const Text("Save"),
                        onPressed: () {
                          user.username = usernameController.text;
                          user.phoneNumber = phoneNumberController.text;
                          user.address = addressController.text;

                          controller.editUser(user);
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, UserModel user) {
    Get.defaultDialog(
      title: "Delete User",
      middleText: "Are you sure you want to delete this user?",
      textConfirm: "Yes",
      textCancel: "No",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteUser(user);
        Get.back();
      },
      onCancel: () {},
    );
  }
}
