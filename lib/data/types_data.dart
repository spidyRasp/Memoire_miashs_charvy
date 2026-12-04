import 'package:ades/model/type_handi.dart';
import 'package:ades/model/type_lieu.dart';
import 'package:ades/model/type_ev.dart';

final List<TypeHandi> typesHandicapFallback = [
  TypeHandi(id: 1, label: 'Handicap moteur'),
  TypeHandi(id: 2, label: 'Handicap visuel'),
  TypeHandi(id: 3, label: 'Handicap auditif'),
  TypeHandi(id: 4, label: 'Handicap cognitif, psychique ou mental'),
];

final List<TypeLieu> typesLieuFallback = [
  TypeLieu(id: 1, label: 'Intérieur'),
  TypeLieu(id: 2, label: 'Extérieur'),
  TypeLieu(id: 3, label: 'Fermé'),
  TypeLieu(id: 4, label: 'Ouvert'),
];

final List<TypeEv> typesEvFallback = [
  TypeEv(id: 1, label: 'Atelier'),
  TypeEv(id: 2, label: 'Projection / concert'),
  TypeEv(id: 3, label: 'Déambulation'),
];
