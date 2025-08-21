import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:levelup/app/data/string_consts.dart';
import 'package:levelup/app/modules/admin_home/views/widgets/panel_widget.dart';

import '../controllers/admin_home_controller.dart';

class AdminHomeView extends GetView<AdminHomeController> {
  const AdminHomeView({super.key});
  @override
  Widget build(BuildContext context) {
    DateTime? lastPressed;
    return WillPopScope(
      onWillPop: () async {
        final now = DateTime.now();

        // If the time difference between the last and current press is more than 2 seconds, reset the timer
        if (lastPressed == null ||
            now.difference(lastPressed!) > const Duration(seconds: 2)) {
          lastPressed = now;

          // Show a snackbar or a toast
          Get.snackbar(
            'Exit',
            'Press back again to exit the app',
            snackPosition: SnackPosition.TOP,
            backgroundColor: Colors.black45,
            colorText: Colors.white,
            duration: const Duration(seconds: 2),
          );

          // Returning false to prevent app exit
          return false;
        }

        // If the time difference is less than 2 seconds, allow the app to exit
        return true;
      },
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 216, 216, 216),
        appBar: GFAppBar(
          backgroundColor: const Color(0xFF8E2DE2),
          title: const Text("${StringConsts.appName} - Admin"),
          actions: <Widget>[
            GFIconButton(
              icon: const Icon(Icons.logout_outlined, color: Colors.white),
              onPressed: () {
                controller.signOut();
              },
              type: GFButtonType.transparent,
            ),
          ],
        ),
        body: Column(
          children: [
            Obx(
              () => Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: const Color(0xFF202244),
                ),
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Dashboard",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Welcome to ${StringConsts.appName}",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(
                            controller.profileUrl.value,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          controller.username.value,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Obx(
              () => Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.1,
                    children: [
                      PanelWidget(
                        title: 'Total User Account',
                        icon: Icons.person,
                        count: '${controller.usercount.value} accounts',
                        actionText: 'Mange Users',
                        onPressed: () {
                          Get.toNamed('/useraccounts');
                        },
                      ),
                      PanelWidget(
                        title: 'Banners',
                        icon: Icons.photo,
                        count: '${controller.bannercount.value} photos',
                        actionText: 'Manage Banners',
                        onPressed: () async {
                          Get.toNamed('/banner');
                        },
                      ),
                      PanelWidget(
                        title: 'Total Documentation',
                        icon: Icons.file_present,
                        count: '${controller.pdfcount.value} documents',
                        actionText: 'Manage PDFs',
                        onPressed: () {
                          Get.toNamed('/pdf-board');
                        },
                      ),
                      PanelWidget(
                        title: 'Total Video',
                        icon: Icons.videocam,
                        count: '${controller.videocount.value} videos',
                        actionText: 'Manage Video',
                        onPressed: () {
                          Get.toNamed('/video-board');
                        },
                      ),
                      PanelWidget(
                        title: 'Website',
                        icon: Icons.web,
                        count: controller.websitelink.value,
                        actionText: 'Update',
                        onPressed: () {
                          // Set the current phone number to the controller when opening the dialog
                          controller.websiteLinkCon.text =
                              controller.websitelink.value;
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Enter Website Link'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextField(
                                    controller: controller.websiteLinkCon,
                                    decoration: InputDecoration(
                                      hintText: controller.websitelink.value,
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: const Text('Cancel'),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    await controller.changeField(
                                      'websiteLink',
                                      controller.websiteLinkCon.text,
                                    );
                                  },
                                  child: const Text('Submit'),
                                ),
                              ],
                            ),
                            // Dialog won't close on outside tap
                          );
                        },
                      ),
                      PanelWidget(
                        title: 'Phone Number',
                        icon: Icons.phone,
                        count: controller.companyphone.value,
                        actionText: 'Update',
                        onPressed: () {
                          // Set the current phone number to the controller when opening the dialog
                          controller.phoneNumberCon.text =
                              controller.companyphone.value;
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Enter Phone Number'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextField(
                                    controller: controller.phoneNumberCon,
                                    decoration: const InputDecoration(
                                      hintText: 'Enter Phone Number',
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: const Text('Cancel'),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    await controller.changeField(
                                      'phone',
                                      controller.phoneNumberCon.text,
                                    );
                                  },
                                  child: const Text('Submit'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      PanelWidget(
                        title: 'Facebook Link',
                        icon: Icons.phone,
                        count: controller.facebooklink.value,
                        actionText: 'Update',
                        onPressed: () {
                          // Set the current phone number to the controller when opening the dialog
                          controller.fblinkCon.text =
                              controller.facebooklink.value;
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Enter Facebook Link'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextField(
                                    controller: controller.fblinkCon,
                                    decoration: const InputDecoration(
                                      hintText: 'Enter Phone Number',
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: const Text('Cancel'),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    await controller.changeField(
                                      'facebooklink',
                                      controller.fblinkCon.text,
                                    );
                                  },
                                  child: const Text('Submit'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      PanelWidget(
                        title: 'Privacy Policy Link',
                        icon: Icons.phone,
                        count: controller.privacy.value,
                        actionText: 'Update',
                        onPressed: () {
                          // Set the current phone number to the controller when opening the dialog
                          controller.privacyCon.text = controller.privacy.value;
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Enter Phone Number'),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextField(
                                    controller: controller.privacyCon,
                                    decoration: const InputDecoration(
                                      hintText: 'Enter Phone Number',
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  child: const Text('Cancel'),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () async {
                                    await controller.changeField(
                                      'privacy',
                                      controller.privacyCon.text,
                                    );
                                  },
                                  child: const Text('Submit'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      PanelWidget(
                        title: 'Send Notification',
                        icon: Icons.videocam,
                        count: '${controller.usercount.value} Users',
                        actionText: 'Send',
                        onPressed: () {
                          Get.toNamed('/send-notification');
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              color: const Color.fromARGB(255, 216, 216, 216),
              child: Obx(
                () => Container(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 2,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              controller.email.value,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              controller.phone.value,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage("assets/doc/adminimg.webp"),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
