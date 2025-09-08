class FilterAsset {
  final int? limit;
  final int? offset;

  const FilterAsset({
    this.limit,
    this.offset,
  });

  Map<String, String> toQueryParameters() {
    final Map<String, String> params = {};
    if (limit != null) params['limit'] = limit.toString();
    if (offset != null) params['offset'] = offset.toString();
    return params;
  }
}
