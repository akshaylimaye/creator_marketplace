class User {
  final String id;
  final String email;
  final String name;
  final String role; // Changed from UserRole enum to String
  final String? phoneNumber;
  final String? profileImage;
  final DateTime? createdAt;
  final bool isVerified;
  
  // Creator specific fields
  final String? instagramHandle;
  final int? followerCount;
  final double? engagementRate;
  final String? niche;
  final String? bio;
  
  // Owner specific fields
  final String? businessName;
  final String? businessRegistration;
  final String? taxId;
  final String? website;
  final String? description;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    this.phoneNumber,
    this.profileImage,
    this.createdAt,
    this.isVerified = false,
    this.instagramHandle,
    this.followerCount,
    this.engagementRate,
    this.niche,
    this.bio,
    this.businessName,
    this.businessRegistration,
    this.taxId,
    this.website,
    this.description,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id']?.toString() ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      role: (json['role'] ?? 'CREATOR').toString().toUpperCase(),
      phoneNumber: json['phoneNumber'] ?? json['phone'],
      profileImage: json['profileImage'],
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      isVerified: json['isVerified'] ?? false,
      instagramHandle: json['instagramHandle'],
      followerCount: json['followerCount'],
      engagementRate: json['engagementRate']?.toDouble(),
      niche: json['niche'],
      bio: json['bio'],
      businessName: json['businessName'],
      businessRegistration: json['businessRegistration'],
      taxId: json['taxId'],
      website: json['website'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'role': role,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'createdAt': createdAt?.toIso8601String(),
      'isVerified': isVerified,
      'instagramHandle': instagramHandle,
      'followerCount': followerCount,
      'engagementRate': engagementRate,
      'niche': niche,
      'bio': bio,
      'businessName': businessName,
      'businessRegistration': businessRegistration,
      'taxId': taxId,
      'website': website,
      'description': description,
    };
  }

  bool get isCreator => role == 'CREATOR';
  bool get isOwner => role == 'OWNER';
}

// Keep these other classes if they're in the same file
class Product {
  final String id;
  final String ownerId;
  final String name;
  final String description;
  final String category;
  final double price;
  final List<String> images;
  final String productUrl;
  final double commissionRate;
  final int stockQuantity;
  final String status;
  final DateTime? createdAt;

  Product({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.images,
    required this.productUrl,
    required this.commissionRate,
    required this.stockQuantity,
    required this.status,
    this.createdAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      ownerId: json['ownerId']?.toString() ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      images: List<String>.from(json['images'] ?? []),
      productUrl: json['productUrl'] ?? '',
      commissionRate: (json['commissionRate'] ?? 0).toDouble(),
      stockQuantity: json['stockQuantity'] ?? 0,
      status: (json['status'] ?? 'ACTIVE').toString().toUpperCase(),
      createdAt: json['createdAt'] != null 
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ownerId': ownerId,
      'name': name,
      'description': description,
      'category': category,
      'price': price,
      'images': images,
      'productUrl': productUrl,
      'commissionRate': commissionRate,
      'stockQuantity': stockQuantity,
      'status': status,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}

class Campaign {
  final String id;
  final String productId;
  final String creatorId;
  final String couponCode;
  final String status;
  final DateTime? startDate;
  final DateTime? endDate;
  final int clicks;
  final int sales;
  final double earnings;
  final Product? product;

  Campaign({
    required this.id,
    required this.productId,
    required this.creatorId,
    required this.couponCode,
    required this.status,
    this.startDate,
    this.endDate,
    this.clicks = 0,
    this.sales = 0,
    this.earnings = 0.0,
    this.product,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) {
    return Campaign(
      id: json['id']?.toString() ?? '',
      productId: json['productId']?.toString() ?? '',
      creatorId: json['creatorId']?.toString() ?? '',
      couponCode: json['couponCode'] ?? '',
      status: (json['status'] ?? 'PENDING').toString().toUpperCase(),
      startDate: json['startDate'] != null 
          ? DateTime.tryParse(json['startDate'].toString())
          : null,
      endDate: json['endDate'] != null 
          ? DateTime.tryParse(json['endDate'].toString()) 
          : null,
      clicks: json['clicks'] ?? 0,
      sales: json['sales'] ?? 0,
      earnings: (json['earnings'] ?? 0).toDouble(),
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'creatorId': creatorId,
      'couponCode': couponCode,
      'status': status,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'clicks': clicks,
      'sales': sales,
      'earnings': earnings,
    };
  }
}

class DashboardStats {
  final double totalRevenue;
  final int activeProducts;
  final int activeCampaigns;
  final int totalSales;
  final double revenueChange;
  final double salesChange;

  DashboardStats({
    required this.totalRevenue,
    required this.activeProducts,
    required this.activeCampaigns,
    required this.totalSales,
    required this.revenueChange,
    required this.salesChange,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalRevenue: (json['totalRevenue'] ?? 0).toDouble(),
      activeProducts: json['activeProducts'] ?? 0,
      activeCampaigns: json['activeCampaigns'] ?? 0,
      totalSales: json['totalSales'] ?? 0,
      revenueChange: (json['revenueChange'] ?? 0).toDouble(),
      salesChange: (json['salesChange'] ?? 0).toDouble(),
    );
  }
}