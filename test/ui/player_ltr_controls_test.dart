import 'package:flutify_app/l10n/app_localizations.dart';
import 'package:flutify_app/models/track.dart';
import 'package:flutify_app/providers/library_provider.dart';
import 'package:flutify_app/providers/playback_provider.dart';
import 'package:flutify_app/services/storage_service.dart';
import 'package:flutify_app/ui/screens/player/player_scene_chrome.dart';
import 'package:flutify_app/ui/widgets/player_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fakes/fake_audio_player_service.dart';
import '../fakes/fake_track_audio_source.dart';

/// The Persian UI is RTL, but the player must stay in the standard
/// left-to-right order: shuffle, previous, play, next, repeat, with the
/// elapsed time on the left and the remaining time on the right.
void main() {
  testWidgets('player controls and timer are LTR in the RTL Persian UI', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final storage = await StorageService.init();
    final audio = FakeAudioPlayerService();
    final playback = PlaybackProvider(
      audio,
      storage.playback,
      audioLoader: FakeTrackAudioSource(),
    );
    final library = LibraryProvider(storage.library);
    addTearDown(playback.dispose);
    addTearDown(library.dispose);
    const track = SpotifyTrack(
      id: 'ltr',
      name: 'aklina ben gelicem',
      durationMs: 148000,
    );
    await playback.playTrack(track);
    audio.durationController.add(const Duration(seconds: 148));
    audio.positionController.add(const Duration(seconds: 34));

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: playback),
          ChangeNotifierProvider.value(value: library),
        ],
        child: const MaterialApp(
          locale: Locale('fa'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: PlayerSceneControlsGroup(
              track: track,
              glass: false,
              remote: false,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    double centerX(Finder finder) => tester.getCenter(finder).dx;

    // Transport order, left to right.
    final shuffle = centerX(find.byType(ShuffleButton));
    final previous = centerX(
      find.byWidgetPredicate((w) => w is SkipButton && !w.next),
    );
    final play = centerX(find.byType(PlayPauseButton));
    final next = centerX(
      find.byWidgetPredicate((w) => w is SkipButton && w.next),
    );
    final repeat = centerX(find.byType(RepeatButton));
    expect(shuffle, lessThan(previous));
    expect(previous, lessThan(play));
    expect(play, lessThan(next));
    expect(next, lessThan(repeat));

    // Timer: elapsed on the left, remaining on the right, slider LTR.
    expect(centerX(find.text('0:34')), lessThan(centerX(find.text('-1:54'))));
    final sliderContext = tester.element(find.byType(Slider));
    expect(Directionality.of(sliderContext), TextDirection.ltr);

    // Title on the left, like button on the right.
    expect(
      centerX(find.text('aklina ben gelicem')),
      lessThan(centerX(find.byType(LikeButton))),
    );
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
