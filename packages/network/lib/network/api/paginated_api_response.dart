import 'package:equatable/equatable.dart';


class PaginatedList<T> extends Equatable {
  final PaginationMetaData meta;
  final List<T> items;

  PaginatedList({
    required this.meta,
    required this.items,
  });

  @override
  List<Object?> get props => [items, meta];
}

class PaginationMetaData {
  final int currentPage;
  final int pageSize;
  final int totalCount;
  final int totalPages;
  final bool hasPrevious;
  final bool hasNext;

  PaginationMetaData({
    required this.currentPage,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
    required this.hasPrevious,
    required this.hasNext,
  });

  factory PaginationMetaData.fromJson(Map<String, dynamic> json) {
    return PaginationMetaData(
      currentPage: json['currentPage'] ?? 0,
      pageSize: json['pageSize'] ?? 0,
      totalCount: json['totalCount'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      hasPrevious: json['hasPrevious'] ?? false,
      hasNext: json['hasNext'] ?? false,
    );
  }
}
