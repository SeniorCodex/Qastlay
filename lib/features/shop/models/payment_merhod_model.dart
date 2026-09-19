class PaymentMethodModel {
 String bankId;
 String name;
 String image;

 PaymentMethodModel({required this.bankId, required this.image, required this.name});

 // Factory method to return an empty payment method instance
 static PaymentMethodModel empty() => PaymentMethodModel(bankId: '', image: '', name: '');

 // Factory method to create an instance from Firebase data
 factory PaymentMethodModel.fromFirestore(Map<String, dynamic> data) {
  return PaymentMethodModel(
   bankId: data['bankId'] ?? '',
   name: data['name'] ?? '',
   image: data['image'] ?? '',
  );
 }

 // Convert the object to a map for Firebase
 Map<String, dynamic> toMap() {
  return {
   'bankId': bankId,
   'name': name,
   'image': image,
  };
 }
}