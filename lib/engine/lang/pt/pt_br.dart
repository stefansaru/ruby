/// Portuguese (Brazil): the base of the two Portugueses. Portugal
/// (pt_pt.dart) extends this class and overrides every difference, as
/// English (US) extends English (UK).
///
/// The player is addressed as "você" in Brazil and as "tu" in Portugal.
///
/// THE TERMINOLOGY: one word per term, in every sentence, in the glossary
/// and in the lessons.
///
///   English                Brazil                    Portugal
///   ---------------------  ------------------------  ----------------------
///   square                 quadrado                  quadrado
///   row                    linha                     linha
///   column                 coluna                    coluna
///   grid                   grade                     grelha
///   area                   área                      área
///   object                 objeto                    objeto
///   in (an area)           em: na Cozinha            em: na Cozinha
///   on (an object)         em: em uma cadeira        em: numa cadeira
///   beside                 ao lado de                ao lado de
///   in front of            em frente a               em frente a
///   on exactly N sides     em exatamente N lados     em exatamente N lados
///   edge                   borda                     borda
///   outline (of the grid)  contorno                  contorno
///   wall                   parede                    parede
///   corner                 canto                     canto
///   in the row/column      na linha / na coluna      na linha / na coluna
///   see                    ver (conseguia ver)       ver (conseguia ver)
///   above, below           acima, abaixo             acima, abaixo
///   left, right            à esquerda, à direita     à esquerda, à direita
///   exactly                exatamente                exatamente
///   diagonal               diagonal                  diagonal
///   step (distance)        passo                     passo
///   step (of a hint)       etapa                     etapa
///   same area              mesma área                mesma área
///   alone                  sozinho, sozinha          sozinho, sozinha
///   alone with             sozinho com               sozinho com
///   other(s)               outro(s), outra(s)        outro(s), outra(s)
///   the only one           o único, a única          o único, a única
///   everyone except        todos, menos              todos, menos
///   more                   mais                      mais
///   statement              afirmação                 afirmação
///   hint                   dica                      pista
///   case                   caso                      caso
///   rule                   regra                     regra
///   what was lost          o que foi perdido         o que foi perdido
///   found (the ruby)       achou                     encontrou
///   person, people         pessoa, pessoas           pessoa, pessoas
///   cat(s)                 gato(s), gata             gato(s), gata
///   counted among cats     gato, gato macho, gata    gato, gato macho, gata
///   character(s) (Xmas)    o personagem, os ...      a personagem, as ...
///                          (owner, 2026-12-08; "amigo(s)" until then)
///   the Hall (an area)     Entrada                   Entrada
///   taken (a row)          ocupada                   ocupada
///   next to (no touching)  quadrado vizinho          quadrado vizinho
///   card                   carta                     carta
///   token                  peça                      peça
///   fits / does not fit    combina / não combina     bate certo / não bate
///   tick, red cross        sinal de certo, xis       visto, cruz
///   to tap                 tocar em                  tocar em
///   his / her (row, area)  ... dele / ... dela       na sua ...
///   their own (a group)    na própria ...            na própria ...
///   a person's name        Cora, de Cora             a Cora, da Cora
///
/// The story without a victim (2026-12-02, GEN-059) and without a theft
/// (2026-12-07, owner, problems 109 and 110: a thing is lost and the one
/// person in its area found it; "o ladrão" took it until then) is an agent
/// draft that no native speaker has read (TODO 142).
///
/// The files:
///
///   pt_names.dart       the noun type, Brazil's tables, the titles
///   pt_names_pt.dart    Portugal's names
///   pt_statements.dart  statements, case rules
///   pt_story.dart       the card of the silent piece, the solved line,
///                       hints, "How to play"
///   pt_ui.dart          menus, buttons, notices, lesson placeholders
///   pt_glossary.dart    the glossary of both countries
///   pt_lessons.dart     Brazil's lessons
///   pt_lessons_pt.dart  the lesson lines Portugal reads differently
library;

import '../../model.dart';
import '../base.dart';
import '../language.dart';
import 'pt_book.dart';
import 'pt_br_cat_names.dart';
import 'pt_glossary.dart';
import 'pt_names.dart';
import 'pt_statements.dart';
import 'pt_story.dart';
import 'pt_ui.dart';

class WordingPtBr extends WordingBase
    with
        PtNames,
        PtCommon,
        PtStatements,
        PtStory,
        PtHints,
        PtUi,
        PtGlossary,
        PtBook {
  const WordingPtBr();

  @override
  Language get language => Language.ptBr;

  @override
  Map<String, String> get catNames => ptBrCatNames;

  @override
  bool get ready => true;

  /// Santa and Mrs Claus by Brazil's own names (owner, 2026-12-03: "Local
  /// in every language"; "Santa" alone reads as "a female saint"). Only
  /// what is said changes: the head is found by [Person.name] and the
  /// disc keeps S and M. He stays male and she female ("sozinho",
  /// "sozinha").
  @override
  String personName(Person person) => switch (person.name) {
    'Santa' => 'Papai Noel',
    'Mrs Claus' => 'Mamãe Noel',
    _ => catSaid(person.name),
  };
}
