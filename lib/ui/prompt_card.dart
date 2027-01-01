import \"package:flutter/material.dart\";
import \"../models/prompt.dart\";
import \"../l10n/app_strings.dart\";

class PromptCard extends StatelessWidget {
  final PromptItem prompt;
  final AppStrings s;
  final VoidCallback onFav;
  final VoidCallback? onTap;
  final bool isFav;
  final bool isUnlocked;

  const PromptCard({
    super.key,
    required this.prompt,
    required this.s,
    required this.onFav,
    this.onTap,
    this.isFav = false,
    this.isUnlocked = true,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 64,
                  height: 64,
                  child: prompt.previewImage.isEmpty
                      ? Container(
                          color: cs.surfaceContainerHighest,
                          child: Icon(Icons.image_outlined, color: cs.onSurfaceVariant),
                        )
                      : Image.network(
                          prompt.previewImage,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: cs.surfaceContainerHighest,
                            child: Icon(Icons.broken_image_outlined, color: cs.onSurfaceVariant),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            prompt.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                        ),
                        if (prompt.isPremium && !isUnlocked)
                          Padding(
                            padding: const EdgeInsets.only(left: 6),
                            child: Icon(Icons.lock_outline, size: 16, color: cs.primary),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      prompt.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Chip(
                          label: Text(prompt.category, style: const TextStyle(fontSize: 11)),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        for (final t in prompt.tags.take(3))
                          Chip(
                            label: Text(t, style: const TextStyle(fontSize: 11)),
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.redAccent : cs.onSurfaceVariant,
                ),
                tooltip: \"Favorite\",
                onPressed: onFav,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
