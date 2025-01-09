class RoleModel {
  final String name;
  final List<Module> modules;

  RoleModel({required this.name, required this.modules});
}

class Module {
  final String name;
  final bool create;
  final bool read;
  final bool update;
  final bool delete;

  Module({
    required this.name,
    required this.create,
    required this.read,
    required this.update,
    required this.delete,
  });
}
