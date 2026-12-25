import 'package:e_commerce_app_ui/view/shipping_address/model/address.dart';

class AddressRepository {
  List<Address> getAddresses() {
    return [
      Address(
        id: '1',
        label: 'Home',
        fullAddress: 'Mombasa, Kenya',
        city: 'Mombasa',
        state: 'Kenya',
        zipCode: '1234',
        isDefault: true,
        type: AddressType.home,
      ),
      Address(
        id: '2',
        label: 'Office',
        fullAddress: 'Nairobi, Kenya',
        city: 'Nairobi',
        state: 'Kenya',
        zipCode: '5678',
        type: AddressType.office,
      ),
      Address(
        id: '3',
        label: 'Other',
        fullAddress: 'Nakuru, Kenya',
        city: 'Nakuru',
        state: 'Kenya',
        zipCode: '9012',
        type: AddressType.other,
      ),
    ];
  }

  Address? getDefaultAddress() {
    return getAddresses().firstWhere(
      (address) => address.isDefault,
      orElse: () => getAddresses().first,
    );
  }
}
