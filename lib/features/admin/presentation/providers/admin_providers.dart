import 'package:flutter_riverpod/flutter_riverpod.dart';

enum VerificationStatus { pending, verified, unverified }

class AdminRequest {
  final String id;
  final String doctorName;
  final String specialty;
  final String imageUrl;
  final List<String> languages;
  final VerificationStatus status;
  final String method;
  final String evidenceUrl;
  final String issuer;
  final String validationId;

  AdminRequest({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.imageUrl,
    required this.languages,
    required this.status,
    required this.method,
    required this.evidenceUrl,
    required this.issuer,
    required this.validationId,
  });

  AdminRequest copyWith({
    VerificationStatus? status,
  }) {
    return AdminRequest(
      id: id,
      doctorName: doctorName,
      specialty: specialty,
      imageUrl: imageUrl,
      languages: languages,
      status: status ?? this.status,
      method: method,
      evidenceUrl: evidenceUrl,
      issuer: issuer,
      validationId: validationId,
    );
  }
}

class AdminRequestsNotifier extends Notifier<List<AdminRequest>> {
  @override
  List<AdminRequest> build() {
    return [
      AdminRequest(
        id: '1',
        doctorName: 'Dr. Elena Rodriguez',
        specialty: 'Internal Medicine',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuA9bA7MAaf2afCgLtkNtvoTwxz0XsO2zZIig_YLzbjaPNmnaxcMAfqok01-j9HFVLzFS8FL82GkTDauAxLLVAHIPSLeq8NUQo3MWuxaYLILXMrDR__dJNPoADfrIpNIyopUJyWRF5AaqesS9K76ti5JccmR599n-NTiZcWnZPlMSrzeVII_3aJvSmtqfaHdswdYAm881YT3w3Vssl-bNtoJjk-P6N7Fst0IMCl_LtYapay1SC2-zEAZxIO-qxc0HLdQwEGT0zGf-IhP',
        languages: ['Spanish', 'English'],
        status: VerificationStatus.pending,
        method: 'Certificate',
        evidenceUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCrOYnEGLPZE79UKB96_rEtDairIHHwRt_YW2c1MbF-5uzOo9XFRx-hLeiqD9U9Wz70uMZsm6ClIjFBRBqdmv_yuIeKzWFKhr7gCv82nlro5x5XxvQL7-WUeDRvXUIC9U5mYwe7zXhope1fcYy9nEbsgaRBq5YETrnXvzyKjXyJjSyoErvRMolOMMerwB6P8-ceLVviFA_WcfHJG8MC5pQQ4g9YUN5QjxQj-UYD47ZalPPz6jim0tkYW8mvOgv-Kne2ERcgDBBUlBOm',
        issuer: 'Instituto Cervantes, Madrid',
        validationId: 'NC-9823-LRD-2023',
      ),
      AdminRequest(
        id: '4',
        doctorName: 'Dr. Wei Chen',
        specialty: 'Internal Medicine',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuD5I9vPIFJk5Cxkli_HhjD6YPxbYt0e9x5RoF-HWWIjshHe6H8mzlvxtwYe5aUAwWA-tDcXofJlFLy9mXiuYYyR7LTKgri5aNmNQWqJL8r89FXQNXbzGisOxJKHX2wSyZwAsH_lrwiiaIRsgoZcw7k28_S35whwF_HywP7O1qMw7zmoVNdMX0Ka_D9OPJoQ3U5gjl03DRx90PyW-88QoUiIHdOgpcRCLoM53kM8Dz909DcnJyRxfA5aqToP22A6vuSvFBNtPSqZ1-tR',
        languages: ['English', 'Mandarin'],
        status: VerificationStatus.pending,
        method: 'License Verification',
        evidenceUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBLfHkJ-q86rCgBfgw6xZTaccu1ny_r3eFUX-O5kZd-2YfDOjgWLY2c9yixJgRldeSAHGBPILJvomlKkbUJWUxWY7BUCxvKP773gye5ImnHCCR4acY-3qL2Q2oEsawEdgd7NKOQraGkdBWzYvkuBXvYM1OjtitSi7-0ANCHYHJnmStgeoQvzCYf-TXv7ytgChc-Vytdapt5Y3N0X7M0KzX07mZjgUMAiEBtLOt6k8ltfynLzbrNIOfcoXcRo8wC2S2QBzEi62CU6Z4f',
        issuer: 'Medical Board of California',
        validationId: 'Q-992-8810-BC',
      ),
      AdminRequest(
        id: '2',
        doctorName: 'Dr. Marcus Chen',
        specialty: 'Cardiologist',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAyNESiY4XgehD33HDDrkUHvU6aNEnZ9tJjtaaeEU5e1abiv-foBXod0D9K3br0cjNkjkkH-6Uzoo-UatJUEwwOMBDOx-gASih1Hq1VppUE9db9oal4MQCgK0NmQ3oY0yQXFu4-vZYODAhfYbITJdVkgFuBetQjD6EY894YVBh6VIo0gDqfBBWoX7_mv4RESmu5hsdyMQaRNqtRv4mDOL649k2a2Ta5EADC7N8MBWQcZPHBDSPFVJB-XVa53XdNbvvi29U-2nUQrHXt',
        languages: ['Mandarin'],
        status: VerificationStatus.verified,
        method: 'Video Call',
        evidenceUrl: '',
        issuer: 'NomadCare Board, Lisbon',
        validationId: 'NC-5541-MCN-2023',
      ),
      AdminRequest(
        id: '3',
        doctorName: 'Dr. Sarah Jenkins',
        specialty: 'Pediatrician',
        imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCo4H_F80Rridj25CnUn1zx0Km9OozFO9lV-CAQON6UQHvm-jG_e9u8znWRDnNBFhR96SQYOD1qPkcyFGTp0CCnoX1nFAfPJ4gIlLW4Lziguvp6zXezgqK83UBALBPqcOK5DFrCFRUvD7FZdRBFFBcT02YbcDFVzDmX2HS_d2gcrhTCNq1QDJEfvhV0s92dN-JyIOhreJuQCVONJ1jG0dh1lbGhq-hZXt25iFWDcZc5k1yjsGBjzFdHgAekPk9w1WMiG2kTOM-J0Ngl',
        languages: ['French', 'German'],
        status: VerificationStatus.unverified,
        method: 'Documents Missing',
        evidenceUrl: '',
        issuer: 'None',
        validationId: 'None',
      ),
    ];
  }

  void approveRequest(String id) {
    state = state.map((r) {
      if (r.id == id) {
        return r.copyWith(status: VerificationStatus.verified);
      }
      return r;
    }).toList();
  }

  void rejectRequest(String id) {
    state = state.map((r) {
      if (r.id == id) {
        return r.copyWith(status: VerificationStatus.unverified);
      }
      return r;
    }).toList();
  }
}

final adminRequestsProvider = NotifierProvider<AdminRequestsNotifier, List<AdminRequest>>(() {
  return AdminRequestsNotifier();
});
