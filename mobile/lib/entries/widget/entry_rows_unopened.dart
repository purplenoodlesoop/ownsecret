part of "entry_rows.dart";

class _Unopened extends StatelessWidget {
  const _Unopened({required this.sealed});

  final pb.Entry sealed;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
    child: ListTile(
      leading: Icon(
        Icons.error_outline,
        color: Theme.of(context).colorScheme.error,
      ),
      title: const Text("An entry that does not open"),
      subtitle: Text(
        sealed.shared
            ? "It is shared with you. Ask its owner to save it again."
            : "Its key does not fit what the server holds. Another of your "
                  "devices may still show it: save it there again.",
      ),
      trailing: IconButton(
        onPressed: context.state(accountChanges) is ChangesAllowed
            ? () => unawaited(_letGo(context))
            : null,
        icon: Icon(
          sealed.shared ? Icons.person_remove_outlined : Icons.delete_outline,
        ),
        tooltip: sealed.shared ? "Drop" : "Delete",
      ),
    ),
  );

  Future<void> _letGo(BuildContext context) async {
    final scope = Caffeine.of(context);
    final agreed = await Confirm.ask(
      context,
      title: sealed.shared ? "Drop this entry?" : "Delete this entry?",
      question: "Nothing of it can be read here. This cannot be undone.",
      act: sealed.shared ? "Drop" : "Delete",
    );
    if (agreed) {
      sealed.shared
          ? shareDropped(scope, sealed.entryId)
          : entryDeleted(scope, sealed.entryId);
    }
  }
}
