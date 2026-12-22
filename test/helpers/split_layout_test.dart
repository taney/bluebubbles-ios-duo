import 'package:bluebubbles/helpers/types/helpers/misc_helpers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('split layout requires tablet mode and width over 600', () {
    expect(
      shouldUseSplitLayout(isPhone: true, width: 390, height: 844, tabletMode: true),
      isFalse,
    );
    expect(
      shouldUseSplitLayout(isPhone: false, width: 1024, height: 768, tabletMode: false),
      isFalse,
    );
  });

  test('wide phone landscape can use split layout', () {
    expect(
      shouldUseSplitLayout(isPhone: true, width: 844, height: 390, tabletMode: true),
      isTrue,
    );
  });
}
