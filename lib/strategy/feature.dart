
abstract class Feature {
  bool canEdit(); // Abstract method to determine if the user can edit
}

class BasicFeature implements Feature {
  const BasicFeature();
  @override
  bool canEdit() {
    return false;
  }
}

class AdvancedFeature implements Feature {
  const AdvancedFeature();
  @override
  bool canEdit() {
    return true;
  }
}

class AdminFeature implements Feature {
  const AdminFeature();
  @override
  bool canEdit() {
    return true;
  }
}
