import 'package:get/get.dart';
import 'package:tallykhata/app/widgets/snackbar.dart';
import 'package:tallykhata/exports.dart';

class TransactionController extends GetxController {

  var selectedDate = DateTime.now().obs;
  RxString dilam = RxString('');
  RxString pelam = RxString('');
  RxString biboron = RxString('');
  final _firestore = FirebaseService.to.firestore;


  RxBool isLoading = RxBool(false);

  Future submitTrx (String customerID) async {

    isLoading.value = true;

    final customerRef = _firestore.collection('customers').doc(customerID);
    final trxRef = customerRef.collection('transaction');

    await trxRef.add({
      'dilam' : dilam.value,
      'pelam' : pelam.value,
      'biboron' : biboron.value,
      'created_at' : DateTime.now().toIso8601String(),
      'data_for_date' : selectedDate.value.toIso8601String(),
    });

    isLoading.value = false;

    snackBar('ডাটা সফলভাবে সংরক্ষিত হয়েছে!');
    Get.back();

  }

}
