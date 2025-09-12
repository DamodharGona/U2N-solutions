import 'package:flutter/material.dart';

enum CourseCardStyle { compact, standard, detailed }

enum CourseCardLayout { vertical, horizontal }

class EnhancedCourseCard extends StatelessWidget {
  const EnhancedCourseCard({
    super.key,
    required this.title,
    required this.instructor,
    required this.rating,
    required this.studentsCount,
    required this.price,
    required this.imageUrl,
    required this.onTap,
    this.onReview,
    this.style = CourseCardStyle.standard,
    this.layout = CourseCardLayout.vertical,
    this.showRating = true,
    this.showStudentsCount = true,
    this.showPrice = true,
    this.showInstructor = true,
    this.customActions,
    this.badge,
    this.isBookmarked = false,
    this.onBookmark,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  });

  final String title;
  final String instructor;
  final double rating;
  final int studentsCount;
  final String price;
  final String imageUrl;
  final VoidCallback onTap;
  final VoidCallback? onReview;
  final CourseCardStyle style;
  final CourseCardLayout layout;
  final bool showRating;
  final bool showStudentsCount;
  final bool showPrice;
  final bool showInstructor;
  final List<Widget>? customActions;
  final Widget? badge;
  final bool isBookmarked;
  final VoidCallback? onBookmark;
  final EdgeInsets margin;

  @override
  Widget build(final BuildContext context) => Card(
    margin: margin,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: layout == CourseCardLayout.vertical
          ? _buildVerticalLayout(context)
          : _buildHorizontalLayout(context),
    ),
  );

  Widget _buildVerticalLayout(final BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _buildImageSection(context),
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(context),
            if (showInstructor) ...[
              const SizedBox(height: 4),
              _buildInstructor(context),
            ],
            if (showRating || showStudentsCount) ...[
              const SizedBox(height: 8),
              _buildStats(context),
            ],
            if (showPrice) ...[const SizedBox(height: 8), _buildPrice(context)],
            const SizedBox(height: 12),
            _buildActions(context),
          ],
        ),
      ),
    ],
  );

  Widget _buildHorizontalLayout(final BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _buildImageSection(context, isHorizontal: true),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTitle(context),
              if (showInstructor) ...[
                const SizedBox(height: 4),
                _buildInstructor(context),
              ],
              if (showRating || showStudentsCount) ...[
                const SizedBox(height: 8),
                _buildStats(context),
              ],
              if (showPrice) ...[
                const SizedBox(height: 8),
                _buildPrice(context),
              ],
              const SizedBox(height: 12),
              _buildActions(context),
            ],
          ),
        ),
      ),
    ],
  );

  Widget _buildImageSection(
    final BuildContext context, {
    final bool isHorizontal = false,
  }) => Stack(
    children: [
      Container(
        height: isHorizontal ? 120 : _getImageHeight(),
        width: isHorizontal ? 120 : double.infinity,
        decoration: BoxDecoration(
          borderRadius: isHorizontal
              ? const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                )
              : const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
            onError: (final exception, final stackTrace) {
              // Fallback to placeholder
            },
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: isHorizontal
                ? const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    bottomLeft: Radius.circular(12),
                  )
                : const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.3)],
            ),
          ),
        ),
      ),
      if (showPrice)
        Positioned(
          top: 8,
          right: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              price,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      if (badge != null) Positioned(top: 8, left: 8, child: badge!),
      if (onBookmark != null)
        Positioned(
          bottom: 8,
          right: 8,
          child: IconButton(
            onPressed: onBookmark,
            icon: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
    ],
  );

  Widget _buildTitle(final BuildContext context) => Text(
    title,
    style: Theme.of(context).textTheme.titleMedium!.copyWith(
      color: Theme.of(context).colorScheme.onSurface,
      fontWeight: FontWeight.w600,
    ),
    maxLines: style == CourseCardStyle.compact ? 1 : 2,
    overflow: TextOverflow.ellipsis,
  );

  Widget _buildInstructor(final BuildContext context) => Text(
    'by $instructor',
    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    ),
  );

  Widget _buildStats(final BuildContext context) => Row(
    children: [
      if (showRating) ...[
        _buildRating(context),
        if (showStudentsCount) const SizedBox(width: 8),
      ],
      if (showStudentsCount)
        Text(
          '$studentsCount students',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
    ],
  );

  Widget _buildRating(final BuildContext context) => Row(
    children: [
      ...List.generate(5, (final index) {
        if (index < rating.floor()) {
          return const Icon(Icons.star, color: Colors.amber, size: 16);
        } else if (index < rating) {
          return const Icon(Icons.star_half, color: Colors.amber, size: 16);
        } else {
          return const Icon(Icons.star_border, color: Colors.amber, size: 16);
        }
      }),
      const SizedBox(width: 4),
      Text(
        rating.toStringAsFixed(1),
        style: Theme.of(context).textTheme.bodySmall!.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );

  Widget _buildPrice(final BuildContext context) => Text(
    price,
    style: Theme.of(context).textTheme.titleSmall!.copyWith(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.w600,
    ),
  );

  Widget _buildActions(final BuildContext context) {
    if (customActions != null) {
      return Row(
        children: customActions!
            .map((final action) => Expanded(child: action))
            .toList(),
      );
    }

    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
            ),
            child: const Text('View Course'),
          ),
        ),
        if (onReview != null) ...[
          const SizedBox(width: 8),
          OutlinedButton(
            onPressed: onReview,
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.primary,
              side: BorderSide(color: Theme.of(context).colorScheme.primary),
            ),
            child: const Text('Review'),
          ),
        ],
      ],
    );
  }

  double _getImageHeight() => switch (style) {
    CourseCardStyle.compact => 100,
    CourseCardStyle.standard => 120,
    CourseCardStyle.detailed => 150,
  };
}
