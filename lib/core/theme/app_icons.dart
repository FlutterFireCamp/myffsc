import 'package:material_ui/material_ui.dart';
import 'package:hugeicons/hugeicons.dart';

class AppIcons {
  // Navigation Icons
  static Widget dashboard({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedDashboardSquare02,
        color: color,
        size: size,
      );

  static Widget programs({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedCalendar03,
        color: color,
        size: size,
      );

  static Widget announcements({
    Color color = Colors.white,
    double size = 24.0,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedPromotion,
    color: color,
    size: size,
  );

  static Widget forms({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedNote, color: color, size: size);

  static Widget tests({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedQuiz02, color: color, size: size);

  static Widget profile({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedUser, color: color, size: size);

  static Widget trophy({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedAward01, color: color, size: size);

  static Widget podium({Color color = Colors.white, double size = 24.0}) =>
      trophy(color: color, size: size);

  static Widget ranking({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedRanking, color: color, size: size);

  static Widget medalFirstPlace({
    Color color = Colors.white,
    double size = 24.0,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedMedalFirstPlace,
    color: color,
    size: size,
  );

  static Widget medalSecondPlace({
    Color color = Colors.white,
    double size = 24.0,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedMedalSecondPlace,
    color: color,
    size: size,
  );

  static Widget medalThirdPlace({
    Color color = Colors.white,
    double size = 24.0,
  }) => HugeIcon(
    icon: HugeIcons.strokeRoundedMedalThirdPlace,
    color: color,
    size: size,
  );

  // Time & Countdown Icons
  static Widget time({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedTime02, color: color, size: size);

  static Widget timer({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedHourglass,
        color: color,
        size: size,
      );

  static Widget hourglass({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedHourglass,
        color: color,
        size: size,
      );

  static Widget calendar({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedCalendar03,
        color: color,
        size: size,
      );

  // Actions & UI Icons
  static Widget google({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedGoogle, color: color, size: size);

  static Widget logout({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedLogout01, color: color, size: size);

  static Widget lock({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedCircleLock02,
        color: color,
        size: size,
      );

  static Widget check({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedCheckmarkCircle03,
        color: color,
        size: size,
      );

  static Widget cancel({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedCancel01, color: color, size: size);

  static Widget user({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedUser, color: color, size: size);

  static Widget video({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedVideo01, color: color, size: size);

  static Widget link({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedLink01, color: color, size: size);

  static Widget globe({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedGlobe02, color: color, size: size);

  static Widget globe02({Color color = Colors.white, double size = 24.0}) =>
      globe(color: color, size: size);

  static Widget send({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedSent, color: color, size: size);

  static Widget certificate({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedCertificate01,
        color: color,
        size: size,
      );

  static Widget badge({Color color = Colors.white, double size = 24.0}) =>
      certificate(color: color, size: size);

  static Widget star({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedStar, color: color, size: size);

  static Widget info({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedInformationCircle,
        color: color,
        size: size,
      );

  static Widget infoCircle({Color color = Colors.white, double size = 24.0}) =>
      info(color: color, size: size);

  static Widget flashInfo({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedFlash, color: color, size: size);

  static Widget infoDiamond({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedInformationSquare,
        color: color,
        size: size,
      );

  static Widget warning({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedAlert01, color: color, size: size);

  static Widget alert02({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedAlert02, color: color, size: size);

  static Widget refresh03({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedRefresh03,
        color: color,
        size: size,
      );

  static Widget arrowLeft({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedArrowLeft01,
        color: color,
        size: size,
      );

  static Widget chevronLeft({Color color = Colors.white, double size = 24.0}) =>
      arrowLeft(color: color, size: size);

  static Widget arrowRight({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedArrowRight01,
        color: color,
        size: size,
      );

  // Form Specific Icons
  static Widget standup({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedRocket, color: color, size: size);

  static Widget project({Color color = Colors.white, double size = 24.0}) =>
      github(color: color, size: size);

  static Widget feedback({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedComment01,
        color: color,
        size: size,
      );

  static Widget idea({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedIdea01, color: color, size: size);

  static Widget report({Color color = Colors.white, double size = 24.0}) =>
      warning(color: color, size: size);

  // Social Links Icons
  static Widget github({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedGithub, color: color, size: size);

  static Widget linkedin({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedLinkedin02,
        color: color,
        size: size,
      );

  static Widget discord({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedDiscord, color: color, size: size);

  static Widget whatsapp({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedWhatsapp, color: color, size: size);

  static Widget twitter({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedNewTwitter,
        color: color,
        size: size,
      );

  static Widget mail({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedMail01, color: color, size: size);

  static Widget userRemove({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedUserRemove01,
        color: color,
        size: size,
      );

  static Widget search({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedSearch01, color: color, size: size);

  static Widget arrowDown({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedArrowDown01,
        color: color,
        size: size,
      );

  static Widget edit({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(icon: HugeIcons.strokeRoundedEdit02, color: color, size: size);

  static Widget userGroup({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedUserGroup,
        color: color,
        size: size,
      );

  static Widget location04({Color color = Colors.white, double size = 24.0}) =>
      HugeIcon(
        icon: HugeIcons.strokeRoundedLocation04,
        color: color,
        size: size,
      );
}
