// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:greenblock_client/greenblock_client.dart';

import '../utils/mission_style.dart';

/// Prompts the user to confirm completing a mission with an optional note.
Future<({bool confirmed, String? note})> showCompleteMissionDialog(
  BuildContext context,
  Mission mission,
) async {
  final controller = TextEditingController();
  final result = await showDialog<({bool confirmed, String? note})>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Mark mission complete?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              mission.title,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              'You will earn +${mission.points} pts and save an estimated '
              '${mission.co2SavedKg.toStringAsFixed(1)} kg CO₂.',
            ),
            const SizedBox(height: 14),
            TextField(
              controller: controller,
              maxLength: 160,
              decoration: const InputDecoration(
                labelText: 'Quick note (optional)',
                hintText: 'e.g. Brought 3 cloth totes to the market',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop((confirmed: false, note: null)),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(
              (confirmed: true, note: controller.text.trim()),
            ),
            child: Text('Claim +${mission.points} pts'),
          ),
        ],
      );
    },
  );
  controller.dispose();
  return result ?? (confirmed: false, note: null);
}

/// Shows a bottom sheet to switch neighbours or join with a new name.
Future<void> showNeighborSwitcherSheet({
  required BuildContext context,
  required List<Neighbor> neighbors,
  required int? activeNeighborId,
  required ValueChanged<Neighbor> onSelect,
  required Future<void> Function(String displayName, String street) onJoin,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Switch neighbour',
                style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: neighbors.length,
                  itemBuilder: (context, index) {
                    final n = neighbors[index];
                    final selected = n.id == activeNeighborId;
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: colorFromHex(n.avatarColorHex),
                        child: Text(
                          initialsFor(n.displayName),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      title: Text(
                        n.displayName,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text('${n.street} · ${n.totalPoints} pts'),
                      trailing: selected
                          ? Icon(
                              Icons.check_circle_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            )
                          : null,
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        onSelect(n);
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    Navigator.of(sheetContext).pop();
                    final created = await _showJoinDialog(context);
                    if (created != null) {
                      await onJoin(created.name, created.street);
                    }
                  },
                  icon: const Icon(Icons.person_add_alt_1_outlined),
                  label: const Text('Join as a new neighbour'),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

Future<({String name, String street})?> _showJoinDialog(
  BuildContext context,
) async {
  final nameController = TextEditingController();
  final streetController = TextEditingController(text: 'Maple Ave');
  final result = await showDialog<({String name, String street})>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Join Greenblock'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              maxLength: 40,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Your name',
                hintText: 'e.g. Alex Green',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: streetController,
              maxLength: 40,
              decoration: const InputDecoration(
                labelText: 'Street or block',
                hintText: 'e.g. Maple Ave',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              Navigator.of(dialogContext).pop((
                name: name,
                street: streetController.text.trim().isEmpty
                    ? 'Maple Ave'
                    : streetController.text.trim(),
              ));
            },
            child: const Text('Join'),
          ),
        ],
      );
    },
  );
  nameController.dispose();
  streetController.dispose();
  return result;
}
