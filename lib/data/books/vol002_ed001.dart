// FROZEN by `dart run tool/freeze_book.dart` - never edit by hand.
//
// Volume 2, edition 1: the cat book (docs/features/BookCodes.md, GEN-083).
// DRAFT of edition 1 (2026-12-09): frozen before the owner approved the
// final PDFs; frozen again while it is a draft, then never again.

import 'book_case.dart';

const List<FrozenBookCase> vol002Ed001 = <FrozenBookCase>[
  FrozenBookCase(
    number: 1,
    id: 'book-cat-01-01',
    tier: 'tutorial',
    size: '4x4',
    sha256: '6474c06fe7cc8393eead599570dd3893f0e22a75f6073e19b3b30c10285a3a8d',
    text: '''
case book-cat-01-01
title The Missing Mouse in the Living Room
setting home_cat
area A Hall
area B Living Room
area C Garage
kind 8 block cardboard box
kind d sit sofa
kind r sit rug
kind a sit car
climb 8
grid Home 4 4
C.. C.. A8. A..
C.. C.. A.. A..
Ca2 Ca2 Bd1 Bd1
B.. B.. B.. Br.
person A Adam m
person B Bea f
person C Cora f
silent V Vera f
clue A is beside 8
clue B is on a
clue B is col 2
clue C is on r
solution A=1:2:3 B=1:3:2 C=1:4:4 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 2,
    id: 'book-cat-01-02',
    tier: 'tutorial',
    size: '4x4',
    sha256: '015ef55ffd1b9ce68603d9814280a76eb20802fc71d19d5193a518d1fa1729db',
    text: '''
case book-cat-01-02
title The Missing Kitten in the Garage
setting home_cat
area A Hall
area B Garage
area C Garden
kind p block plant
kind a sit car
kind h block hedge
grid Home 4 4
A.. A.. A.. A..
A.. Ap. B.. B..
Ch2 Ap. Ba1 Ba1
Ch2 C.. C.. C..
person A Adam m
person B Ben m
person C Carl m
silent V Vicky f
clue A is col 2
clue B is col 4
clue B is in A
clue C is on a
solution A=1:4:2 B=1:1:4 C=1:3:3 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 3,
    id: 'book-cat-01-03',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'a5fa3cea4fdd8cffcc1897c7a776d6f16847b8027998efe1e3d4eaec5b8f463d',
    text: '''
case book-cat-01-03
title The Missing Fish in the Bedroom
setting home_cat
area A Bedroom
area B Living Room
area C Bathroom
kind b sit bed
kind g sit long sofa
kind r sit rug
kind z block bathtub
grid Home 4 4
Bg2 Bg2 Bg2 B..
Br. B.. B.. B..
C.. Cz3 A.. Ab1
C.. Cz3 A.. Ab1
person A Adam m
person B Bea f
person C Cora f
silent V Vanda f
clue A is on b
clue B is beside z
clue B is row 3
clue C is beside r
solution A=1:4:4 B=1:3:1 C=1:2:2 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 4,
    id: 'book-cat-01-04',
    tier: 'tutorial',
    size: '4x4',
    sha256: '6034b353b5446b6309f53763983c85996fb2ec5182240e2f8f745f653144cb87',
    text: '''
case book-cat-01-04
title The Missing Ball of Wool in the Bathroom
setting home_cat
area A Garage
area B Bathroom
area C Garden
kind a sit car
kind z block bathtub
kind p block plant
grid Home 4 4
A.. B.. Bz2 B..
Aa1 B.. Bz2 C..
Aa1 A.. A.. C..
A.. A.. A.. Cp.
person A Adam m
person B Bea f
person C Carl m
silent V Victor m
clue A is in B
clue B is in C
clue B is row 2
clue C is beside a
extra A is col 2
extra C is col 1
solution A=1:1:2 B=1:2:4 C=1:4:1 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 5,
    id: 'book-cat-01-05',
    tier: 'easy',
    size: '5x5',
    sha256: '0ee08376c7a681e6f6801e978d1b61e4b4f6c8265e2aa83113e71e14210178b6',
    text: '''
case book-cat-01-05
title The Missing Toy Bird in the Living Room
setting home_cat
area A Hall
area B Living Room
area C Bathroom
area D Bedroom
kind 8 block cardboard box
kind g sit long sofa
kind r sit rug
kind z block bathtub
kind b sit bed
climb 8
grid Home 5 5
B.. Br. Bg1 Bg1 Bg1
D.. B.. B.. B.. B..
Db3 Db3 D.. B.. B..
Cz2 D.. D.. A.. A..
Cz2 C.. C.. A.. A8.
person A Anna f
person B Bea f
person C Cora f
person D Dan m
silent V Vanda f
clue A is on 8
clue B is on r
clue C is beside g
clue C is col 3
clue D is in D
extra D is col 1
solution A=1:5:5 B=1:1:2 C=1:2:3 D=1:3:1 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 6,
    id: 'book-cat-01-06',
    tier: 'easy',
    size: '5x5',
    sha256: '0cbe261ef8a972c2482fd33f812d17b02ab4ff4ada3ef113a1e1f01f2924fc90',
    text: '''
case book-cat-01-06
title The Missing Collar Bell in the Garden
setting home_cat
area A Garden
area B Bedroom
area C Bathroom
area D Kitchen
kind p block plant
kind b sit bed
kind z block bathtub
kind r sit rug
kind k block kitchen worktop
climb k
grid Home 5 5
B.. B.. Bb1 C.. C..
B.. B.. Bb1 C.. Ap.
B.. C.. Cr. C.. A..
Cz2 Cz2 C.. C.. A..
C.. D.. D.. Dk3 Dk3
person A Adam m
person B Ben m
person C Carl m
person D Dan m
silent V Vince m
clue A is beside z
clue B is on k
clue C is row 4
clue C is in A
clue D is corner
extra A is beside r
extra D is col 1
solution A=1:3:2 B=1:5:4 C=1:4:5 D=1:1:1 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 7,
    id: 'book-cat-01-07',
    tier: 'easy',
    size: '6x6',
    sha256: '9e368434b7a24daa08fdfe4773abb008f97a6b81610c8f66dd0d9f396d9b87ca',
    text: '''
case book-cat-01-07
title The Missing Feather Toy in the Garden
setting home_cat
area A Garden
area B Garage
area C Living Room
area D Bathroom
area E Bedroom
kind h block hedge
kind a sit car
kind f sit corner sofa
kind r sit rug
kind z block bathtub
kind b sit bed
grid Home 6 6
E.. E.. A.. A.. Ah1 Ah1
Eb5 C.. Cf3 A.. A.. A..
Eb5 Cf3 Cf3 Cr. C.. C..
C.. C.. Cr. C.. C.. C..
C.. C.. B.. Ba2 Ba2 C..
Dz4 Dz4 D.. D.. B.. B..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Vera f
clue A is in A
clue B is corner
clue C is beside a
clue D is beside b
clue E is col 4
clue E is beside r
extra A is beside h
extra A is row 2
solution A=1:2:5 B=1:6:6 C=1:5:3 D=1:1:1 E=1:4:4 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 8,
    id: 'book-cat-01-08',
    tier: 'easy',
    size: '6x6',
    sha256: 'fe5227a560544614f62e6f7ea500d78b2bca3dfcacecb6e14e7afbff1b35e8f0',
    text: '''
case book-cat-01-08
title The Missing Cat Treat Bag in the Bedroom
setting home_cat
area A Bedroom
area B Garage
area C Garden
area D Kitchen
area E Hall
kind b sit bed
kind a sit car
kind 2 block flower bed
kind p block plant
kind k block kitchen worktop
kind o block bookcase
climb k o
grid Home 6 6
E.. E.. E.. E.. A.. A..
Eo5 Eo5 E.. E.. Ab1 Ab1
B.. B.. C.. C.. C.. C23
Ba2 B.. C.. C.. C23 C23
Ba2 C.. C.. C.. D.. D..
B.. Cp. C.. D.. Dk4 Dk4
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Vera f
clue A is col 5
clue A is beside k
clue B is beside 2
clue C is beside a
clue D is beside o
clue D is col 3
clue E is in D
extra C is col 1
extra E is on k
solution A=1:5:5 B=1:4:4 C=1:3:1 D=1:2:3 E=1:6:6 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 9,
    id: 'book-cat-01-09',
    tier: 'normal',
    size: '6x6',
    sha256: 'e6771c91f10a12237797471bcb7ff1cb572aa70fe68d10303c4c5151cd6e33d8',
    text: '''
case book-cat-01-09
title The Lost Sardine Tin in the Living Room
setting home_cat
area A Garage
area B Living Room
area C Bathroom
area D Bedroom
area E Garden
kind a sit car
kind d sit sofa
kind r sit rug
kind z block bathtub
kind v block vanity unit
kind b sit bed
kind p block plant
climb v
grid Home 6 6
D.. Db5 Db5 C.. C.. Cr.
D.. E.. C.. C.. C.. Br.
E.. Ep. C.. C.. C.. Bd2
A.. C.. Cz3 Cr. B.. Bd2
A.. C.. Cz3 C.. B.. B..
A.. Aa1 Aa1 Cv4 Cv4 C..
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Victor m
clue A offset D * -3
clue B is line row v
clue C dir A 1 -1
clue D only beside r
clue E is not in C
clue E is line col r
extra A is col 2
extra A is line col a
extra B is line col b
extra C is col 1
extra C is line row d
extra D is line col v
extra E is line row z
solution A=1:2:2 B=1:6:3 C=1:3:1 D=1:1:5 E=1:5:6 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 10,
    id: 'book-cat-01-10',
    tier: 'normal',
    size: '6x6',
    sha256: 'ce1b9cecb7eed31dc56eeab2aea371b52f0bf93a4454b11f72f32b435eaddd7e',
    text: '''
case book-cat-01-10
title The Missing Sock in the Kitchen
setting home_cat
area A Hall
area B Kitchen
area C Garden
area D Bedroom
area E Living Room
kind 8 block cardboard box
kind k block kitchen worktop
kind h block hedge
kind b sit bed
kind d sit sofa
kind r sit rug
climb 8 k
grid Home 6 6
D.. Db3 Db3 C.. C.. C..
D.. D.. D.. Ch2 Ch2 C..
D.. D.. D.. E.. E.. Er.
B.. B.. A8. A.. A.. Ed4
B.. Bk1 A.. A8. A.. Ed4
B.. Bk1 A.. A.. A.. E..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Viola f
clue A is border
clue B is in C
clue C alone
clue D dir B 0 1
clue D is beside 8
clue E offset C 3 *
clue E only beside k
extra A is row 2
extra B is line row b
extra B is beside h
extra C is in D
extra C is col 2
extra D is line row d
extra E is line row k
solution A=1:2:6 B=1:1:4 C=1:3:2 D=1:5:5 E=1:6:1 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 11,
    id: 'book-cat-02-11',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'b5d0fee03a9d26955dc3032ff6566b606fabc9fa495a737cbd153a43fa8ee75f',
    text: '''
case book-cat-02-11
title The Lost Mouse in the Barn
setting farm_cat
area A Barn
area B Field
area C Orchard
kind o block cow
kind x sit apple tree
grid Farm 4 4
B.. Bo. Bo. Cx.
B.. B.. C.. C..
A.. C.. C.. Cx.
A.. A.. A.. Ao.
person A Adam m
person B Ben m
person C Carl m
silent V Val m
clue A is in A
clue A is col 2
clue B is on x
clue C is beside o
extra C is in B
solution A=1:4:2 B=1:3:4 C=1:1:1 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 12,
    id: 'book-cat-02-12',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'caadb9ad483e36b476a6689c55ece22e2ed8e444559c1cd0c24e375349974dc9',
    text: '''
case book-cat-02-12
title The Lost Kitten in the Orchard
setting farm_cat
area A Field
area B Orchard
area C Barn
kind a sit tractor
kind x sit apple tree
kind h sit hay bale
grid Farm 4 4
Bx. Bx. Ch. C..
B.. B.. C.. C..
A.. B.. B.. A..
A.. A.. Aa1 Aa1
person A Anna f
person B Bea f
person C Carl m
silent V Viola f
clue A is beside h
clue A is col 4
clue B is on a
clue C is col 2
clue C is beside x
solution A=1:1:4 B=1:4:3 C=1:2:2 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 13,
    id: 'book-cat-02-13',
    tier: 'easy',
    size: '5x5',
    sha256: 'c7b18cbcfa182dcb520a92fa549663174c92ec4ee4ebe6e974fc8a43570d21ca',
    text: '''
case book-cat-02-13
title The Lost Fish in the Orchard
setting farm_cat
area A Yard
area B Orchard
area C Field
area D Pond
closed D
kind h sit hay bale
kind x sit apple tree
kind a sit tractor
kind k sit rock
grid Farm 5 5
D.. Dk. D.. C.. Ca1
D.. D.. Dk. C.. Ca1
B.. Bx. B.. C.. C..
Bx. B.. B.. A.. A..
B.. B.. B.. A.. Ah.
person A Anna f
person B Bea f
person C Cora f
person D Dan m
silent V Val m
clue A is in B
clue B is row 2
clue B is on a
clue C is on x
clue D is beside x
clue D is col 3
extra A is row 5
solution A=1:5:2 B=1:2:5 C=1:4:1 D=1:3:3 V=1:1:4
''',
  ),
  FrozenBookCase(
    number: 14,
    id: 'book-cat-02-14',
    tier: 'easy',
    size: '5x5',
    sha256: '14751652b616cf1db0d65e71796028108135783e18c8a33b56e8b29a28a25da3',
    text: '''
case book-cat-02-14
title The Lost Ball of Wool in the Barn
setting farm_cat
area A Yard
area B Barn
area C Orchard
area D Field
kind 3 block hedge
kind o block cow
kind x sit apple tree
kind h sit hay bale
grid Farm 5 5
C.. Cx. A.. A.. A..
C.. C.. A31 A31 D..
C.. C32 B.. A.. D..
C.. C32 Bo. A.. D..
C.. C.. B.. A.. Dh.
person A Adam m
person B Bea f
person C Cora f
person D Dan m
silent V Victor m
clue A is in A
clue B is beside o
clue C is beside h
clue D is beside 3
clue D is row 5
extra A is row 1
solution A=1:1:4 B=1:3:3 C=1:4:5 D=1:5:2 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 15,
    id: 'book-cat-02-15',
    tier: 'easy',
    size: '5x5',
    sha256: 'a61e47bf43ba4c261c108c66cd86444784319cd58dc38bf7d9359d09801a6e9a',
    text: '''
case book-cat-02-15
title The Lost Toy Bird in the Field
setting farm_cat
area A Yard
area B Barn
area C Orchard
area D Field
kind g block pig
kind h sit hay bale
kind n sit wagon
kind x sit apple tree
kind u block trough
grid Farm 5 5
D.. D.. A.. Ag. A..
Du3 D.. B.. C.. Cn2
Du3 Bn1 B.. C.. Cn2
B.. Bn1 B.. C.. C..
B.. B.. Bh. C.. Cx.
person A Anna f
person B Bea f
person C Carl m
person D Dana f
silent V Vlad m
clue A is in B
clue B is beside g
clue B is col 3
clue C is beside u
clue D is col 4
clue D is beside x
extra A is beside n
extra A is row 4
solution A=1:4:1 B=1:1:3 C=1:2:2 D=1:5:4 V=1:3:5
''',
  ),
  FrozenBookCase(
    number: 16,
    id: 'book-cat-02-16',
    tier: 'easy',
    size: '6x6',
    sha256: 'c8f01d8ef0b470789cda7afef2b81403026f7378ca9a1ae5431c6854f0798bf1',
    text: '''
case book-cat-02-16
title The Lost Collar Bell in the Orchard
setting farm_cat
area A Pond
area B House
area C Barn
area D Field
area E Orchard
closed A
kind k sit rock
kind s sit sofa
kind c sit chair
kind g block pig
kind h sit hay bale
kind a sit tractor
kind x sit apple tree
grid Farm 6 6
Dh. D.. D.. Da2 Da2 C..
D.. D.. D.. D.. D.. Cg.
D.. E.. Ex. D.. Dh. D..
B.. E.. B.. B.. B.. A..
Bs1 E.. B.. B.. B.. A..
Bs1 Bc. B.. B.. A.. Ak.
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Val m
clue A is on k
clue B is on x
clue C is in B
clue C is col 5
clue D is beside h
clue E is on s
solution A=1:6:6 B=1:3:3 C=1:4:5 D=1:1:2 E=1:5:1 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 17,
    id: 'book-cat-02-17',
    tier: 'easy',
    size: '6x6',
    sha256: '1887e5836b554fe0964a2b514073362a36ef36f1ea8bd0d729771a377157d72c',
    text: '''
case book-cat-02-17
title The Lost Feather Toy in the Field
setting farm_cat
area A Orchard
area B Field
area C Yard
area D Pond
area E House
closed D
kind x sit apple tree
kind y block crate
kind 3 block hedge
kind g block pig
kind e block duck
kind j sit raft
kind 2 sit window seat
climb y
grid Farm 6 6
B.. B31 E.. E.. E.. C..
B.. B31 E23 A.. A.. Cg.
B.. B.. E23 A.. A.. A..
D.. D.. D.. A.. Ax. A..
D.. D.. D.. A.. A.. Ax.
Dj2 Dj2 De. Ay. A.. A..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
silent V Vince m
clue A is in C
clue B is on 2
clue C is on x
clue D is in D
clue E is row 3
clue E is beside 3
solution A=1:1:6 B=1:2:3 C=1:4:5 D=1:6:1 E=1:3:2 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 18,
    id: 'book-cat-02-19',
    tier: 'normal',
    size: '6x6',
    sha256: '27e2946f3cd144c5d48ee62374a5a0a955c311333a30dd73910fa49657d4d384',
    text: '''
case book-cat-02-19
title The Lost Sardine Tin in the Barn
setting farm_cat
area A Orchard
area B House
area C Yard
area D Barn
area E Field
kind x sit apple tree
kind t block table
kind c sit chair
kind u block trough
kind g block pig
kind h sit hay bale
kind f sit fence
climb t
grid Farm 6 6
A.. A.. E.. E.. E.. E..
A.. Ax. E.. Ef3 Ef3 Ef3
A.. C.. Dh. E.. E.. C..
Cu2 C.. D.. E.. Cg. C..
Cu2 C.. C.. C.. C.. Cu1
Bc. Bt. C.. C.. C.. Cu1
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Vince m
clue A is not beside x
clue B is line col x
clue C dir A 0 1
clue C alone
clue D dir E 1 -1
clue D is corner
clue E is beside f
clue E is col 4
extra A is line row g
extra A is areacorner
extra B is line col t
extra C is line col f
extra D is col 1
solution A=1:4:3 B=1:1:2 C=1:5:5 D=1:6:1 E=1:3:4 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 19,
    id: 'book-cat-02-20',
    tier: 'normal',
    size: '6x6',
    sha256: 'ed66bba61e4cba973e45d7dd014290b9c22060236fde9393d8474a76440b4b8f',
    text: '''
case book-cat-02-20
title The Lost Sock in the Barn
setting farm_cat
area A House
area B Barn
area C Yard
area D Orchard
area E Pond
closed E
kind 1 block food bowl
kind g block pig
kind x sit apple tree
kind j sit raft
grid Farm 6 6
E.. E.. Ej1 D.. D.. B..
E.. E.. Ej1 Dx. A1. Bg.
C.. Cg. C.. A.. A.. B..
C.. C.. C.. Bg. B.. B..
C.. C.. B.. B.. B.. B..
C.. Cg. B.. B.. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
silent V Vlad m
clue A dir C -1 -1
clue A is line col 1
clue B dir D 0 1
clue C with B
clue C is row 6
clue D is border
clue E with A
extra A is areacorner
extra B is line col j
extra B is in B
extra C is line col g
extra D is beside g
extra D is in C
extra E is in D
extra E is col 4
solution A=1:1:5 B=1:5:3 C=1:6:6 D=1:3:1 E=1:2:4 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 20,
    id: 'book-cat-02-18',
    tier: 'easy',
    size: '6x6',
    sha256: '041195d8d45fa4a7d01dc041125d759ab645669835760af31ea349adaf9462d8',
    text: '''
case book-cat-02-18
title The Lost Cat Treat Bag in the Orchard
setting farm_cat
area A House
area B Yard
area C Pond
area D Field
area E Orchard
closed C
kind s sit sofa
kind t block table
kind c sit chair
kind h sit hay bale
kind d sit boat
kind n sit wagon
kind x sit apple tree
climb t
grid Farm 6 6
D.. D.. D.. D.. D.. D..
C.. D.. Dn3 Dn3 Dh. A..
C.. Cd2 Cd2 A.. Ac. As1
C.. C.. C.. A.. At. As1
Ex. E.. A.. A.. A.. A..
E.. E.. B.. B.. B.. Bh.
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vanda f
clue A is in E
clue B is beside s
clue C is in C
clue D is corner
clue E is in D
clue E is col 6
extra A is beside x
extra B is col 5
extra D is row 6
solution A=1:5:2 B=1:4:5 C=1:3:3 D=1:6:1 E=1:1:6 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 21,
    id: 'book-cat-03-21',
    tier: 'easy',
    size: '5x5',
    sha256: '3ff9029babf9352f1ed3f9b26476a44c59f2f01c6e3b93eb1059966e9efe6297',
    text: '''
case book-cat-03-21
title The Hidden Mouse in the Playground
setting park
area A Path
area B Playground
area C Lawn
area D Cafe
kind l sit long bench
kind w sit swing
kind t block table
kind c sit chair
climb t
grid Park 5 5
A.. Dt. Bw. B.. B..
Al1 Dc. A.. A.. C..
Al1 A.. A.. A.. C..
Al1 C.. C.. A.. C..
A.. C.. Cl2 Cl2 Cl2
person A Anna f
person B Ben m
person C Cora f
person D Dan m
silent V Vera f
clue A is beside w
clue B is corner
clue C is in A
clue D is in C
clue D is row 3
extra B is beside l
extra C is col 3
solution A=1:1:4 B=1:5:1 C=1:2:3 D=1:3:5 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 22,
    id: 'book-cat-03-22',
    tier: 'easy',
    size: '5x5',
    sha256: '3d1809c7027abc977e85c7696a67f1f1f2c238b9d56f750ce0edba6f96ea59fb',
    text: '''
case book-cat-03-22
title The Hidden Kitten in the Path
setting park
area A Pond
area B Playground
area C Path
area D Rose Garden
closed A
kind d sit raft
kind g sit seesaw
kind n sit bench
kind h block hedge
kind y block rose bush
grid Park 5 5
D.. Dy. D.. C.. Ch3
D.. A.. D.. C.. Ch3
Bg2 A.. Ad1 Ad1 A..
Bg2 B.. B.. B.. B..
B.. B.. Bn. B.. Bn.
person A Anna f
person B Ben m
person C Cora f
person D Dana f
silent V Vera f
clue A is in A
clue B is beside y
clue B is corner
clue C is in D
clue D is beside g
extra C is row 2
solution A=1:3:4 B=1:1:1 C=1:2:3 D=1:4:2 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 23,
    id: 'book-cat-03-23',
    tier: 'easy',
    size: '6x6',
    sha256: 'a005984d591f4ac299b136b997d524f4839e25a4cdd1930db8a510d69b9314ad',
    text: '''
case book-cat-03-23
title The Hidden Fish in the Playground
setting park
area A Lawn
area B Rose Garden
area C Pond
area D Cafe
area E Playground
closed C
kind p sit picnic blanket
kind y block rose bush
kind b sit boat
kind v block duck
kind x sit rock
kind t block table
kind c sit chair
kind w sit swing
climb t
grid Park 6 6
Cv. C.. C.. A.. A.. D..
C.. Cb2 Cb2 Ap1 Ap1 D..
B.. By. C.. C.. Dt. D..
B.. B.. C.. D.. Dc. D..
By. B.. C.. Cv. Cx. D..
Ew. E.. E.. C.. C.. D..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Victor m
clue A is in B
clue B is col 2
clue C is on p
clue D is on c
clue E is col 3
extra A is col 1
extra B is beside y
solution A=1:3:1 B=1:5:2 C=1:2:4 D=1:4:5 E=1:6:3 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 24,
    id: 'book-cat-03-24',
    tier: 'easy',
    size: '6x6',
    sha256: 'f8ce0a61bad5d037a29164db76a9a983639d8bbcf1f7c1732c7b05287a925066',
    text: '''
case book-cat-03-24
title The Hidden Ball of Wool in the Path
setting park
area A Cafe
area B Playground
area C Lawn
area D Pond
area E Path
closed D
kind k block counter
kind g sit seesaw
kind n sit bench
kind x sit rock
kind d sit raft
kind h block hedge
climb k
grid Park 6 6
A.. A.. C.. Cn. C.. C..
A.. A.. A.. C.. Cn. C..
Ak1 Ak1 Dx. D.. B.. B..
D.. D.. Dx. Bg2 Bg2 B..
D.. Dd3 D.. E.. Eh4 Eh4
D.. Dd3 D.. D.. D.. E..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Victor m
clue A is on x
clue B is in E
clue C is col 1
clue D is on g
clue E is beside n
clue E is col 6
solution A=1:3:3 B=1:5:4 C=1:1:1 D=1:4:5 E=1:2:6 V=1:6:2
''',
  ),
  FrozenBookCase(
    number: 25,
    id: 'book-cat-03-26',
    tier: 'easy',
    size: '6x6',
    sha256: 'd3029db3bc4322ce3ca3199661e03489fb8ea5d9d4acd7e831267bffb1d87a56',
    text: '''
case book-cat-03-26
title The Hidden Collar Bell in the Lawn
setting park
area A Lawn
area B Rose Garden
area C Pond
area D Playground
area E Cafe
closed C
kind n sit bench
kind y block rose bush
kind q block reeds
kind w sit swing
kind s sit slide
kind o block long table
kind c sit chair
climb o
grid Park 6 6
C.. C.. An. A.. A.. B..
C.. C.. Cq1 A.. By. B..
C.. Cq1 Cq1 D.. D.. D..
Eo3 Eo3 C.. C.. D.. D..
E.. Ec. Ds2 Ds2 Dw. D..
E.. E.. E.. D.. D.. Dw.
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Victor m
clue A is on n
clue B is beside c
clue B is row 5
clue C is in E
clue C is row 6
clue D is beside y
clue E is col 4
extra E is in D
solution A=1:1:3 B=1:5:1 C=1:6:2 D=1:2:6 E=1:3:4 V=1:4:5
''',
  ),
  FrozenBookCase(
    number: 26,
    id: 'book-cat-03-27',
    tier: 'normal',
    size: '6x6',
    sha256: '10a6c3e7f598b7b8ebe5242d3b0b91f82afe56e95cb43087495199985e9e5da2',
    text: '''
case book-cat-03-27
title The Hidden Feather Toy in the Playground
setting park
area A Cafe
area B Playground
area C Rose Garden
area D Path
area E Pond
closed E
kind o block long table
kind c sit chair
kind g sit seesaw
kind y block rose bush
kind n sit bench
kind b sit boat
climb o
grid Park 6 6
C.. C.. C.. C.. C.. C..
E.. C.. C.. Cy. B.. Cy.
Eb3 E.. C.. C.. B.. B..
Eb3 E.. E.. C.. B.. Bg2
Ao1 E.. E.. D.. Dn. Bg2
Ao1 Ac. A.. A.. A.. A..
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Vicky f
clue A only beside o
clue B is beside n
clue C is not border
clue D dir B 0 -1
clue D offset B -2 *
clue E is beside g
extra C is in C
extra C is line row y
extra D is col 1
solution A=1:6:2 B=1:5:4 C=1:2:3 D=1:3:1 E=1:4:5 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 27,
    id: 'book-cat-03-28',
    tier: 'normal',
    size: '6x6',
    sha256: '0100d6a12a57c8b2b499f09efd622403218b404e9e5b97dc15673a0e623b81e2',
    text: '''
case book-cat-03-28
title The Hidden Cat Treat Bag in the Cafe
setting park
area A Playground
area B Path
area C Pond
area D Lawn
area E Cafe
closed C
kind w sit swing
kind n sit bench
kind d sit raft
kind v block duck
kind e sit tree
kind t block table
kind c sit chair
climb t
grid Park 6 6
C.. C.. C.. C.. Cd1 Cd1
C.. De. Bn. C.. Cv. C..
D.. D.. B.. A.. C.. C..
D.. D.. Aw. A.. Aw. A..
Et. D.. A.. A.. A.. A..
Ec. E.. A.. A.. A.. A..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Viola f
clue A only on c
clue B is beside v
clue C is row 3
clue D dir E 0 -1
clue D is areacorner
clue E is row 2
extra C is not border
extra D is in D
solution A=1:6:1 B=1:1:5 C=1:3:4 D=1:5:2 E=1:2:3 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 28,
    id: 'book-cat-03-29',
    tier: 'normal',
    size: '7x7',
    sha256: 'd0d554f23cd66a23b7730c8edac3134f78028f2dbb4e37cb8d3d5b05f0d991e0',
    text: '''
case book-cat-03-29
title The Hidden Sardine Tin in the Lawn
setting park
area A Lawn
area B Path
area C Playground
area D Cafe
area E Pond
area F Rose Garden
closed E
kind e sit tree
kind p sit picnic blanket
kind n sit bench
kind w sit swing
kind o block long table
kind c sit chair
kind x sit rock
kind y block rose bush
climb o
grid Park 7 7
A.. An. A.. B.. Cw. Fy. F..
A.. A.. A.. Bn. C.. Fy. F..
A.. A.. A.. A.. A.. F.. F..
Ae. A.. Ap1 Ap1 Ae. E.. F..
A.. A.. A.. A.. D.. Ex. E..
A.. D.. D.. D.. D.. D.. E..
D.. D.. D.. Dc. Do2 Do2 D..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Finn m
silent V Val m
clue A dir E 0 -1
clue A is corner
clue B dir C -1 0
clue C is on x
clue D is beside e
clue E is line col w
clue E is line row n
clue F only on c
extra A is line row w
extra B is in F
extra B is col 7
extra D is row 4
solution A=1:1:1 B=1:3:7 C=1:5:6 D=1:4:2 E=1:2:5 F=1:7:4 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 29,
    id: 'book-cat-03-30',
    tier: 'normal',
    size: '7x7',
    sha256: 'c9b18197a8b3320af8352b0aa6848c499ca916a4d019f1f535c9b6133c76c5e9',
    text: '''
case book-cat-03-30
title The Hidden Sock in the Cafe
setting park
area A Path
area B Cafe
area C Pond
area D Playground
area E Lawn
area F Rose Garden
closed C
kind n sit bench
kind k block counter
kind d sit raft
kind x sit rock
kind s sit slide
kind e sit tree
kind y block rose bush
climb k
grid Park 7 7
B.. Bk1 Fy. F.. Fy. D.. D..
B.. Bk1 F.. F.. D.. D.. D..
B.. An. A.. F.. Ds3 D.. D..
A.. A.. A.. A.. Ds3 Dn. C..
A.. A.. A.. A.. C.. C.. C..
E.. E.. A.. A.. Cd2 C.. C..
Ee. A.. An. Cx. Cd2 C.. C..
open Park 2 2 E door
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Faye f
silent V Victor m
clue A dir B 1 0
clue A is line col n
clue B dir D 0 -1
clue C is beside y
clue D only beside x
clue E is in F
clue E is front door
clue F is row 3
extra A is line row d
extra B is line col e
extra F is line row s
extra F is in D
solution A=1:6:2 B=1:5:1 C=1:1:4 D=1:7:5 E=1:2:3 F=1:3:7 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 30,
    id: 'book-cat-03-25',
    tier: 'easy',
    size: '6x6',
    sha256: 'dfff326bef5bca8efe954c45d773c81e563a540fefb0f8125f6318ddc2504fd2',
    text: '''
case book-cat-03-25
title The Hidden Toy Bird in the Rose Garden
setting park
area A Playground
area B Rose Garden
area C Cafe
area D Lawn
area E Path
kind w sit swing
kind y block rose bush
kind o block long table
kind c sit chair
kind e sit tree
kind u block bush
kind h block hedge
climb o
grid Park 6 6
Aw. A.. D.. D.. D.. By.
D.. A.. D.. De. D.. B..
D.. D.. D.. C.. B.. B..
D.. Dh2 C.. Cc. B.. By.
D.. Dh2 Co1 Co1 C.. B..
D.. Du. De. C.. E.. Eu.
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eva f
silent V Val m
clue A is in C
clue B is beside y
clue C is row 5
clue C is in B
clue D is on w
clue E is beside h
extra A is beside o
extra A is col 4
solution A=1:6:4 B=1:4:5 C=1:5:6 D=1:1:1 E=1:3:2 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 31,
    id: 'book-cat-04-31',
    tier: 'easy',
    size: '6x6',
    sha256: '4f2b3ae1ad0415c6fb257909e1f7807d2e991412a5c8f99b5f998393dc7dcc20',
    text: '''
case book-cat-04-31
title The Secret Mouse in the Square
setting city
area A Cafe
area B Park
area C Bank
area D Street
area E Square
kind o block long table
kind c sit chair
kind h block hedge
kind y block bank teller counter
kind t block table
kind a sit car
kind e sit tree
climb o y t
grid City 6 6
Ac. D.. D.. Bh2 B.. B..
Ao1 Ao1 Da4 Bh2 E.. B..
A.. D.. Da4 Ee. E.. E..
A.. D.. D.. E.. E.. E..
C.. C.. C.. C.. C.. Ee.
C.. C.. Cy3 Cy3 Ct. Cc.
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vince m
clue A is beside y
clue A is row 5
clue B is in A
clue C is in E
clue C is row 2
clue D is in B
clue E is on a
extra B is col 1
extra D is col 6
solution A=1:5:4 B=1:4:1 C=1:2:5 D=1:1:6 E=1:3:3 V=1:6:2
''',
  ),
  FrozenBookCase(
    number: 32,
    id: 'book-cat-04-32',
    tier: 'easy',
    size: '6x6',
    sha256: '63f143c6b8acfd375f96bada65b96a9915e839fbacb376b6a1b0414353651e1c',
    text: '''
case book-cat-04-32
title The Secret Kitten in the Street
setting city
area A Cafe
area B Bank
area C Park
area D Square
area E Street
kind t block table
kind c sit chair
kind y block bank teller counter
kind h block hedge
kind n sit bench
kind a sit car
climb t y
grid City 6 6
B.. B.. Bc. Bt. B.. B..
B.. By1 B.. B.. C.. C..
B.. By1 B.. B.. C.. C..
At. Bc. Bt. C.. C.. C..
Ac. Ea3 E.. Dn. D.. Ch2
A.. Ea3 E.. D.. D.. Ch2
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Vanda f
clue A is row 5
clue A is on a
clue B is beside h
clue C is in B
clue C is row 2
clue D is beside a
clue E is on t
extra C is beside y
solution A=1:5:2 B=1:4:6 C=1:2:1 D=1:6:3 E=1:1:4 V=1:3:5
''',
  ),
  FrozenBookCase(
    number: 33,
    id: 'book-cat-04-33',
    tier: 'easy',
    size: '6x6',
    sha256: 'a8247dfc03cceb2ab973cd144e4238ad0d174a8c727a9eef0ab9712f136f0bcb',
    text: '''
case book-cat-04-33
title The Secret Fish in the Bank
setting city
area A Street
area B Shop
area C Cafe
area D Park
area E Bank
kind m block lamp
kind s block shelf
kind t block table
kind c sit chair
kind e sit tree
kind f sit fence
kind y block bank teller counter
climb s t y
grid City 6 6
De. D.. D.. D.. Ey2 E..
D.. D.. D.. D.. Ey2 E..
D.. Df1 Df1 Df1 Ec. Et.
Am. A.. B.. B.. E.. E..
B.. B.. Bs. C.. E.. E..
B.. Bs. Ct. Cc. E.. E..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Vera f
clue A is row 1
clue A is in E
clue B is in B
clue B is row 4
clue C is row 3
clue C is beside f
clue D is on t
clue E is beside t
extra E is col 6
solution A=1:1:5 B=1:4:4 C=1:3:1 D=1:6:3 E=1:2:6 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 34,
    id: 'book-cat-04-34',
    tier: 'easy',
    size: '6x6',
    sha256: '853b535530134b7b17a2ad6434f7974edbc440181f531e0daa2ee4e9fdf15e2a',
    text: '''
case book-cat-04-34
title The Secret Ball of Wool in the Park
setting city
area A Street
area B Cafe
area C Bank
area D Park
area E Shop
kind a sit car
kind k block counter
kind y block bank teller counter
kind e sit tree
kind d block clothes rack
kind t block table
climb k y t
grid City 6 6
A.. A.. C.. Cy3 Cy3 C..
A.. Aa1 Aa1 Bk2 C.. C..
E.. A.. B.. Bk2 B.. B..
E.. Ed4 E.. B.. B.. B..
E.. Ed4 De. D.. D.. D..
E.. Et. D.. De. D.. D..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eva f
silent V Vince m
clue A is on t
clue B is beside k
clue B is row 3
clue C is in E
clue D is beside y
clue E is in D
clue E is col 5
extra C is row 4
extra D is row 1
solution A=1:6:2 B=1:3:3 C=1:4:1 D=1:1:6 E=1:5:5 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 35,
    id: 'book-cat-04-35',
    tier: 'easy',
    size: '6x6',
    sha256: '56f977b541026075eb491a851bb561f1cad231c960b6ec8862068bb21c62d223',
    text: '''
case book-cat-04-35
title The Secret Toy Bird in the Shop
setting city
area A Park
area B Bank
area C Street
area D Cafe
area E Shop
kind h block hedge
kind y block bank teller counter
kind c sit chair
kind u sit bus
kind o block long table
kind s block shelf
climb y o s
grid City 6 6
C.. C.. E.. E.. Do4 Do4
C.. C.. E.. B.. Dc. D..
C.. C.. Es. By2 Bc. B..
Cu3 Cu3 Cu3 By2 B.. B..
Ah1 C.. C.. B.. Bc. B..
Ah1 A.. A.. B.. B.. B..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Viola f
clue A is on c
clue A is row 3
clue B is in A
clue B is col 3
clue C is corner
clue D is on u
clue E is beside u
extra C is row 1
extra E is row 5
solution A=1:3:5 B=1:6:3 C=1:1:6 D=1:4:1 E=1:5:2 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 36,
    id: 'book-cat-04-37',
    tier: 'normal',
    size: '6x6',
    sha256: 'f924a728bc3c6a34ac66fc800dfefb6e45d985b40cce793bf4fc1fbc1dfb926b',
    text: '''
case book-cat-04-37
title The Secret Feather Toy in the Bank
setting city
area A Bank
area B Cafe
area C Square
area D Shop
area E Street
kind y block bank teller counter
kind t block table
kind c sit chair
kind o block long table
kind i block bin
kind d block clothes rack
kind m block lamp
climb y t o
grid City 6 6
B.. Bc. C.. Ci. E.. E..
Bo2 Bo2 E.. Em. E.. E..
A.. A.. A.. A.. Ay1 D..
A.. A.. Dd3 Dd3 Ay1 D..
A.. A.. D.. D.. D.. D..
A.. Ac. At. D.. D.. D..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Val m
clue A dir E 0 1
clue B only beside d
clue C offset B -1 *
clue C with A
clue D is beside t
clue E is in E
extra A is on y
extra C is line row y
extra E is not border
solution A=1:3:5 B=1:5:4 C=1:4:1 D=1:6:2 E=1:2:3 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 37,
    id: 'book-cat-04-38',
    tier: 'normal',
    size: '6x6',
    sha256: 'dee7aa5458ad134583c9c83213dbebf393697e8f9a4929025b487ce1d5155350',
    text: '''
case book-cat-04-38
title The Secret Cat Treat Bag in the Cafe
setting city
area A Bank
area B Square
area C Cafe
area D Shop
area E Street
kind y block bank teller counter
kind h block hedge
kind t block table
kind c sit chair
kind d block clothes rack
kind s block shelf
kind m block lamp
climb y t s
grid City 6 6
Ct. Ay1 A.. B.. B.. B..
Cc. Ay1 B.. B.. Bh2 Bh2
C.. A.. D.. D.. Bh2 B..
C.. A.. D.. D.. E.. E..
D.. Ds. D.. D.. E.. E..
Ds. D.. Dd3 Dd3 E.. Em.
open City 2 1 W window
open City 1 2 N window
open City 6 4 S window
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vicky f
clue A is front window
clue B is row 4
clue C is beside s
clue D only on y
clue E with C
extra B is in E
extra C is beside d
extra E is row 3
solution A=1:2:1 B=1:4:6 C=1:5:3 D=1:1:2 E=1:3:4 V=1:6:5
''',
  ),
  FrozenBookCase(
    number: 38,
    id: 'book-cat-04-39',
    tier: 'normal',
    size: '7x7',
    sha256: '90f8f0896f137035231aa24333a49daa55d0cb37784c00aa815a9cf10f102404',
    text: '''
case book-cat-04-39
title The Secret Sardine Tin in the Park
setting city
area A Square
area B Park
area C Street
area D Shop
area E Cafe
area F Bank
kind n sit bench
kind e sit tree
kind m block lamp
kind a sit car
kind s block shelf
kind o block long table
kind c sit chair
kind y block bank teller counter
climb s o y
grid City 7 7
F.. Fc. F.. E.. E.. E.. Ec.
F.. F.. F.. B.. B.. E.. Eo2
F.. F.. F.. B.. Be. E.. Eo2
Fy3 F.. Fy4 C.. Ca1 C.. A..
Fy3 F.. Fy4 C.. Ca1 Cm. An.
F.. F.. Fc. Cm. C.. D.. A..
C.. C.. C.. C.. C.. Ds. A..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
person F Faye f
silent V Victor m
clue A is line row c
clue B is line row e
clue B is in B
clue C with F
clue D is on y
clue D is border
clue E only beside m
clue F is col 5
extra A is line row m
extra A is in F
extra C is on o
extra E is line row a
extra F is line col e
extra F is line col a
solution A=1:6:2 B=1:3:4 C=1:2:7 D=1:5:1 E=1:4:6 F=1:1:5 V=1:7:3
''',
  ),
  FrozenBookCase(
    number: 39,
    id: 'book-cat-04-40',
    tier: 'hard',
    size: '7x7',
    sha256: 'fc9c4d6f2e62e635d22e99ba70f2c4f78308e0047029836b5364203497ed636c',
    text: '''
case book-cat-04-40
title The Secret Sock in the Square
setting city
area A Cafe
area B Street
area C Shop
area D Park
area E Bank
area F Square
kind k block counter
kind c sit chair
kind a sit car
kind d block clothes rack
kind h block hedge
kind y block bank teller counter
kind e sit tree
climb k y
grid City 7 7
Ba3 Ba3 B.. A.. Ak2 A.. A..
C.. B.. A.. A.. Ak2 A.. A..
C.. F.. Dh5 A.. D.. Ak1 Ak1
Cd4 Fe. Dh5 D.. D.. A.. A..
Cd4 Ec. E.. E.. D.. Ac. A..
C.. E.. E.. E.. E.. E.. E..
E.. Ey6 Ey6 E.. E.. E.. E..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
person F Faye f
silent V Vicky f
clue A only on a
clue B is in C
clue B is line row h
clue C only beside c
clue D dir F 0 1
clue D is col 5
clue E others f 0
clue E with D
clue E is line row y
clue F is in A|E
extra C is row 5
extra D is in C|E
extra F is beside k
solution A=1:1:2 B=1:3:1 C=1:5:3 D=1:6:5 E=1:7:6 F=1:2:4 V=1:4:7
''',
  ),
  FrozenBookCase(
    number: 40,
    id: 'book-cat-04-36',
    tier: 'easy',
    size: '6x6',
    sha256: '60b1b39022b1c2ca40028d985da28bf5cfc3297b5b08889e95a2815ad3db08be',
    text: '''
case book-cat-04-36
title The Secret Collar Bell in the Street
setting city
area A Street
area B Park
area C Bank
area D Shop
area E Square
kind m block lamp
kind e sit tree
kind y block bank teller counter
kind z block safe
kind d block clothes rack
kind w block flower bed
climb y z
grid City 6 6
E.. E.. E.. A.. Am. Be.
Ew4 Ew4 E.. D.. D.. B..
E.. Ew4 E.. Dd3 Dd3 D..
C.. C.. C.. C.. D.. D..
C.. Cy2 C.. Cy1 C.. C..
C.. Cy2 Cz. Cy1 C.. C..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vlad m
clue A is col 1
clue A is beside y
clue B is in C
clue C is beside m
clue D is col 5
clue E is on y
clue E is row 5
extra B is col 3
extra D is beside d
solution A=1:6:1 B=1:4:3 C=1:1:4 D=1:2:5 E=1:5:2 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 41,
    id: 'book-cat-05-41',
    tier: 'easy',
    size: '6x6',
    sha256: '74d0987aa77f8c791410855e390d6ae077ba5f380efdc06253d31fbd1a4e6304',
    text: '''
case book-cat-05-41
title The Forgotten Mouse in the Gym
setting school
area A Gym
area B Classroom
area C Library
area D Yard
area E Canteen
kind m sit mat
kind j block corner desk
kind c sit chair
kind q block bookshelf
kind w block flower bed
kind t block table
climb j q t
grid School 6 6
Cq. C.. Cq. C.. C.. C..
C.. C.. Bj1 Bj1 B.. C..
B.. B.. Bj1 Bc. Et. Ec.
D.. D.. B.. D.. D.. Dw2
D.. D.. D.. D.. Dw2 Dw2
D.. D.. D.. D.. Am. A..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Victor m
clue A is col 3
clue A is in D
clue B is beside m
clue C is beside w
clue D is on q
clue E is on j
extra E is beside c
solution A=1:5:3 B=1:6:6 C=1:4:5 D=1:1:1 E=1:2:4 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 42,
    id: 'book-cat-05-44',
    tier: 'easy',
    size: '6x6',
    sha256: '97d938b8b94f1480b0ee9f1279d41aa4fdfe48f5bade0dd4240166a641416cda',
    text: '''
case book-cat-05-44
title The Forgotten Ball of Wool in the Hall
setting school
area A Yard
area B Hall
area C Library
area D Gym
area E Classroom
kind n sit bench
kind q block bookshelf
kind v block volleyball net
kind s block ball basket
kind d block desk
kind c sit chair
climb q d
grid School 6 6
E.. Ed. Dv1 D.. Ds. D..
E.. Ec. Dv1 D.. D.. D..
D.. D.. Dv1 D.. A.. An.
D.. D.. D.. D.. C.. C..
B.. Cq. Cq. C.. C.. C..
B.. Bq. B.. B.. Bq. B..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Val m
clue A is beside n
clue B is beside d
clue C is col 3
clue D is in D
clue D is col 2
clue E is in C
clue E is col 6
extra C is beside q
solution A=1:3:5 B=1:1:1 C=1:6:3 D=1:4:2 E=1:5:6 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 43,
    id: 'book-cat-05-42',
    tier: 'easy',
    size: '6x6',
    sha256: 'e9967921795d9d70558e8f1d097dca16cf6b1e93abd980692585b9edafc05908',
    text: '''
case book-cat-05-42
title The Forgotten Kitten in the Hall
setting school
area A Library
area B Gym
area C Classroom
area D Yard
area E Hall
kind o block bookcase
kind m sit mat
kind d block desk
kind c sit chair
kind e sit tree
kind a block clothes rack
kind q block bookshelf
climb o d q
grid School 6 6
C.. Cc. Cd. D.. D.. De.
A.. C.. D.. D.. D.. D..
A.. Ao1 De. D.. D.. E..
A.. Ao1 E.. Ea2 D.. E..
A.. Bm. E.. Ea2 E.. E..
B.. B.. E.. E.. E.. Eq.
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Val m
clue A is beside o
clue B is beside q
clue B is col 6
clue C is in E
clue C is col 3
clue D is col 4
clue D is beside e
clue E is beside c
solution A=1:4:1 B=1:5:6 C=1:6:3 D=1:3:4 E=1:2:2 V=1:1:5
''',
  ),
  FrozenBookCase(
    number: 44,
    id: 'book-cat-05-43',
    tier: 'easy',
    size: '6x6',
    sha256: '119fd2931de533dd3abe7024f8388ad2fd12d13a23d01adc4eea33e953eedccb',
    text: '''
case book-cat-05-43
title The Forgotten Fish in the Yard
setting school
area A Classroom
area B Canteen
area C Gym
area D Library
area E Yard
kind d block desk
kind c sit chair
kind l block long table
kind v block volleyball net
kind q block bookshelf
kind e sit tree
climb d l q
grid School 6 6
A.. A.. A.. C.. C.. B..
A.. Ad. Ac. C.. C.. Bl1
E.. E.. E.. Cv2 C.. Bl1
Ee. E.. C.. Cv2 B.. Bc.
Ee. E.. C.. Cv2 B.. B..
E.. E.. D.. Dq. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Viola f
clue A is beside c
clue A is row 2
clue B is on l
clue C is in E
clue D is row 4
clue D is in B
clue E is on q
extra C is row 5
solution A=1:2:2 B=1:3:6 C=1:5:1 D=1:4:5 E=1:6:4 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 45,
    id: 'book-cat-05-45',
    tier: 'easy',
    size: '6x6',
    sha256: '813f7e89113237d73a347489457ad841740a07860242bcb9ad20ee5a973600d7',
    text: '''
case book-cat-05-45
title The Forgotten Toy Bird in the Gym
setting school
area A Hall
area B Classroom
area C Library
area D Gym
area E Yard
kind q block bookshelf
kind k block blackboard
kind d block desk
kind c sit chair
kind o block bookcase
kind m sit mat
kind i block bin
climb q d o
grid School 6 6
B.. E.. Ei. E.. Ei. D..
B.. B.. E.. D.. D.. D..
A.. B.. B.. Dm. D.. C..
A.. B.. Bk1 Bk1 D.. C..
A.. Bc. Bd. C.. C.. Co2
Aq. B.. B.. B.. C.. Co2
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Victor m
clue A is in B
clue B is beside k
clue C is col 3
clue C is in E
clue D is on m
clue E is corner
extra A is col 1
extra B is beside c
extra E is row 6
solution A=1:1:1 B=1:4:2 C=1:2:3 D=1:3:4 E=1:6:6 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 46,
    id: 'book-cat-05-46',
    tier: 'normal',
    size: '6x6',
    sha256: 'ab9fee891c6d78d6c77c15872c0b89b2fa294f39eb1e94683a6eecc5ada465b9',
    text: '''
case book-cat-05-46
title The Forgotten Collar Bell in the Hall
setting school
area A Canteen
area B Hall
area C Classroom
area D Gym
area E Library
kind t block table
kind c sit chair
kind j block corner desk
kind v block volleyball net
kind s block ball basket
kind o block bookcase
climb t j o
grid School 6 6
At. Ac. B.. Bc. Bt. Cj1
Eo3 A.. B.. B.. Cj1 Cj1
Eo3 E.. E.. D.. C.. Cc.
Dv2 D.. D.. D.. D.. C..
Dv2 D.. D.. Ds. D.. C..
Dv2 D.. D.. D.. Ds. C..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Viola f
clue A is not in D
clue B is row 4
clue C dir A -1 0
clue C is col 3
clue D only on j
clue D with B
clue E is line col s
extra A is on o
extra B is line col j
extra C is in B
extra D is line row o
extra E is line row s
solution A=1:3:1 B=1:4:6 C=1:1:3 D=1:2:5 E=1:6:4 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 47,
    id: 'book-cat-05-47',
    tier: 'normal',
    size: '7x7',
    sha256: '1072b9ca4c41a17ddf1102bb7c26f4e2ad52e63c60ee3fbea89386c02155402b',
    text: '''
case book-cat-05-47
title The Forgotten Feather Toy in the Classroom
setting school
area A Canteen
area B Classroom
area C Gym
area D Yard
area E Library
area F Hall
kind t block table
kind c sit chair
kind d block desk
kind v block volleyball net
kind w block flower bed
kind n sit bench
kind o block bookcase
climb t d o
grid School 7 7
Bd. Bc. Bd. B.. Fc. Ac. At.
Bc. B.. B.. B.. F.. E.. Eo3
B.. B.. B.. B.. F.. E.. Eo3
B.. D.. D.. B.. C.. C.. E..
D.. D.. D.. Cv1 Cv1 Cv1 C..
Dw2 Dn. D.. D.. D.. C.. C..
Dw2 Dw2 D.. D.. D.. D.. D..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
person F Faye f
silent V Vlad m
clue A dir C 1 1
clue A is not beside n
clue B is in B
clue C offset A -3 *
clue C is on c
clue D only beside v
clue D is line row w
clue E is line row c
clue E is beside d
clue F is line col o
extra A is in D
extra B is line row o
extra B is line col c
extra C is line col w
extra F is line col t
solution A=1:5:3 B=1:3:2 C=1:2:1 D=1:6:6 E=1:1:4 F=1:4:7 V=1:7:5
''',
  ),
  FrozenBookCase(
    number: 48,
    id: 'book-cat-05-48',
    tier: 'normal',
    size: '7x7',
    sha256: '0236b1172d2d64569ec4d500c404eeebb61ed1fd729866fac0ae53ce714d094a',
    text: '''
case book-cat-05-48
title The Forgotten Cat Treat Bag in the Hall
setting school
area A Yard
area B Hall
area C Classroom
area D Gym
area E Canteen
area F Library
kind h block hedge
kind n sit bench
kind t block table
kind c sit chair
kind d block desk
kind v block volleyball net
kind q block bookshelf
climb t d q
grid School 7 7
D.. B.. Bc. B.. B.. C.. Cc.
D.. D.. Bt. Fq. B.. B.. Cd.
Dv2 D.. F.. F.. F.. F.. Fq.
Dv2 D.. F.. F.. F.. Fd. Fc.
Dv2 D.. D.. A.. A.. Ah1 A..
An. A.. A.. A.. A.. Ah1 A..
A.. Ec. Et. A.. An. A.. A..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Faye f
silent V Vicky f
clue A dir C 1 0
clue A is in F
clue B is line row q
clue B only on d
clue C offset A * -2
clue C is line col c
clue D alone
clue E only beside h
clue E is row 6
clue F with E
extra A is line row v
extra C is areacorner
extra D is in D
extra D is not border
extra F is beside n
extra F is line row c
solution A=1:4:4 B=1:2:7 C=1:1:2 D=1:5:3 E=1:6:5 F=1:7:1 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 49,
    id: 'book-cat-05-49',
    tier: 'normal',
    size: '7x7',
    sha256: '6f100fa39d3e2c439b70acdef3da81213de2f74e0e7018a9c00490aa2f7f6a7a',
    text: '''
case book-cat-05-49
title The Forgotten Sardine Tin in the Yard
setting school
area A Classroom
area B Canteen
area C Gym
area D Hall
area E Yard
area F Library
kind j block corner desk
kind c sit chair
kind x block serving counter
kind m sit mat
kind p sit corner bench
kind q block bookshelf
kind n sit bench
climb j x q
grid School 7 7
Cm. C.. C.. C.. A.. Ac. F..
C.. C.. C.. C.. Aj1 Aj1 Fq.
Cm. C.. Cp3 B.. A.. Aj1 F..
C.. Cp3 Cp3 B.. A.. A.. F..
E.. En. C.. B.. B.. F.. F..
D.. D.. Bc. Bx2 B.. F.. F..
Dq. D.. B.. Bx2 B.. Fq. F..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Victor m
clue A is beside c
clue B is col 3
clue B is beside p
clue C only on q
clue D offset F * 1
clue D is not beside q
clue E is line row n
clue F is in F
extra A is in A
extra C is row 7
extra D is row 4
extra E is in B
extra F is line col j
extra F is line row x
solution A=1:1:5 B=1:2:3 C=1:7:1 D=1:4:7 E=1:5:4 F=1:6:6 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 50,
    id: 'book-cat-05-50',
    tier: 'hard',
    size: '7x7',
    sha256: 'af4fc3f69cee9cf418edbfef18bd5c2e7d59f7bc8fdef2959e17fcb51989d2b5',
    text: '''
case book-cat-05-50
title The Forgotten Sock in the Yard
setting school
area A Classroom
area B Canteen
area C Library
area D Gym
area E Yard
area F Hall
kind d block desk
kind c sit chair
kind l block long table
kind q block bookshelf
kind j block corner desk
kind m sit mat
kind i block bin
climb d l q j
grid School 7 7
B.. B.. B.. Ad. Ac. A.. A..
C.. C.. B.. B.. B.. B.. Bl1
C.. C.. Cj2 B.. B.. Bc. Bl1
Cc. Cj2 Cj2 B.. E.. D.. D..
C.. C.. C.. E.. E.. E.. Dm.
C.. C.. C.. E.. Ei. Fq. D..
Cq. C.. C.. E.. Ei. F.. D..
open School 4 4 W door
open School 1 5 S door
open School 5 7 W door
open School 5 6 S door
open School 7 7 W door
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Finn m
silent V Victor m
clue A is in B
clue B is line row d
clue B is front door
clue C is beside q
clue C is row 6
clue D is line row i
clue E is beside l
clue F is col 3
extra A is line col d
extra A is line row j
extra D is in D|E
extra D is in C|D
extra F is in A|B
solution A=1:4:4 B=1:1:5 C=1:6:1 D=1:7:7 E=1:3:6 F=1:2:3 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 51,
    id: 'book-cat-06-51',
    tier: 'easy',
    size: '6x6',
    sha256: '36b15a50b646a19bbe94478944e43b42503429cd733d47c6ffbbc6a5ed85ea05',
    text: '''
case book-cat-06-51
title The Old Mouse in the Bow
setting ship
area A Cabin
area B Deck
area C Bow
area D Galley
area E Hold
kind b sit bed
kind l sit barrel
kind y sit deckchair
kind i block kitchen worktop
kind t block table
kind c sit chair
kind k block crate
climb i t k
grid Ship 6 6
Cy. C.. C.. E.. E.. E..
D.. D.. Ek. E.. Ek. A..
D.. D.. Dc. E.. E.. A..
D.. D.. Dt. Bl. E.. Ab1
D.. D.. B.. B.. A.. Ab1
Di2 Di2 D.. B.. A.. A..
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Viola f
clue A is on i
clue B is on k
clue C is in A
clue D is beside i
clue D is col 2
clue E is beside c
extra C is beside b
extra C is col 6
solution A=1:6:1 B=1:2:5 C=1:3:6 D=1:5:2 E=1:4:3 V=1:1:4
''',
  ),
  FrozenBookCase(
    number: 52,
    id: 'book-cat-06-52',
    tier: 'easy',
    size: '6x6',
    sha256: '6466d24020245cf8483e646f4addbdbb021c073d8d6653c444efd4c2437cd1c1',
    text: '''
case book-cat-06-52
title The Old Kitten in the Cabin
setting ship
area A Bow
area B Galley
area C Cabin
area D Deck
area E Hold
kind y sit deckchair
kind i block kitchen worktop
kind b sit bed
kind l sit barrel
kind h sit corner bench
kind k block crate
climb i k
grid Ship 6 6
B.. Ek. C.. Cb2 Cb2 C..
B.. Ek. E.. A.. Ay. A..
B.. E.. E.. A.. A.. Ay.
B.. Bi1 E.. D.. D.. D..
B.. Bi1 D.. D.. Dh3 Dh3
B.. D.. Dl. D.. D.. Dh3
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vicky f
clue A is on i
clue B is on y
clue C is beside l
clue D is beside b
clue E is in E
clue E is row 4
extra C is row 6
solution A=1:5:2 B=1:2:5 C=1:6:4 D=1:1:6 E=1:4:3 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 53,
    id: 'book-cat-06-53',
    tier: 'easy',
    size: '6x6',
    sha256: 'd921d29cfb74f98d221c01a40c3004678dc3f7b11d6abf3c7564cf795f8d95e8',
    text: '''
case book-cat-06-53
title The Little Fish in the Galley
setting ship
area A Bridge
area B Galley
area C Deck
area D Hold
area E Bow
kind x block ship wheel
kind s block corner desk
kind c sit chair
kind i block kitchen worktop
kind l sit barrel
kind p sit rope coil
climb s i
grid Ship 6 6
A.. A.. Ax. A.. As1 A..
A.. A.. Ac. As1 As1 A..
B.. Bi2 A.. A.. A.. C..
B.. Bi2 D.. D.. D.. C..
B.. Ep. Dl. D.. C.. C..
B.. E.. D.. Cl. Cl. C..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Vicky f
clue A is on i
clue A is row 4
clue B is in C
clue C is on l
clue C is col 4
clue D is corner
clue E is in D
extra B is col 6
extra D is row 1
extra E is col 3
solution A=1:4:2 B=1:3:6 C=1:6:4 D=1:1:1 E=1:5:3 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 54,
    id: 'book-cat-06-54',
    tier: 'easy',
    size: '6x6',
    sha256: '9be9f896177bcbf7c0dfaa2ca3557f6eb1c71837d2269917e3c92514f6d50728',
    text: '''
case book-cat-06-54
title The Old Ball of Wool in the Hold
setting ship
area A Hold
area B Bridge
area C Deck
area D Galley
area E Bow
kind k block crate
kind x block ship wheel
kind n sit long bench
kind i block kitchen worktop
kind a block anchor winch
climb k i
grid Ship 6 6
Cn1 Ea. E.. E.. A.. D..
Cn1 C.. E.. E.. Ak. D..
Cn1 A.. A.. A.. A.. D..
C.. C.. Bx. A.. Ak. Di2
C.. C.. B.. B.. D.. Di2
C.. C.. B.. B.. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Vlad m
clue A is in C
clue B is row 5
clue B is beside i
clue C is beside k
clue D is on n
clue D is row 1
clue E is in E
extra A is row 6
extra E is col 3
solution A=1:6:2 B=1:5:5 C=1:4:4 D=1:1:1 E=1:2:3 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 55,
    id: 'book-cat-06-56',
    tier: 'normal',
    size: '6x6',
    sha256: 'ed1ff9d3775ddb67b818ff75efc249b2b817d28be29a1f0e8c2f3919abd44c6c',
    text: '''
case book-cat-06-56
title The Old Collar Bell in the Bridge
setting ship
area A Deck
area B Cabin
area C Hold
area D Bridge
area E Bow
kind k block crate
kind b sit bed
kind l sit barrel
kind m block cargo net
kind x block ship wheel
kind y sit deckchair
climb k
grid Ship 6 6
D.. E.. Bb1 Bb1 B.. B..
Dx. Ey. B.. B.. B.. B..
C.. E.. E.. E.. E.. Ey.
C.. C.. C.. C.. C.. C..
C.. Cl. C.. Cl. C.. C..
A.. Ak. C.. Cm2 Cm2 Cm2
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
silent V Vanda f
clue A is on y
clue B offset A * -2
clue B is beside m
clue C dir D 0 -1
clue D is areacorner
clue E only on b
extra B is line col b
extra C is col 1
extra C is in C
extra D is in A
solution A=1:3:6 B=1:5:4 C=1:4:1 D=1:6:2 E=1:1:3 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 56,
    id: 'book-cat-06-55',
    tier: 'normal',
    size: '6x6',
    sha256: '038295a67589911fdc4e63986ff5df505153dc3df027998dcaaca8550226126b',
    text: '''
case book-cat-06-55
title The Old Toy Bird in the Bow
setting ship
area A Galley
area B Hold
area C Bridge
area D Deck
area E Bow
kind e block corner counter
kind l sit barrel
kind x block ship wheel
kind p sit rope coil
kind a block anchor winch
climb e
grid Ship 6 6
A.. Ae1 C.. Cx. C.. C..
A.. Ae1 Ae1 C.. C.. C..
A.. A.. B.. B.. C.. C..
A.. A.. B.. B.. Cx. D..
Ea. B.. B.. Bl. Dp. D..
E.. B.. B.. Bl. Dp. D..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Viola f
clue A dir D 1 -1
clue A alone
clue B offset E -3 *
clue B is line col l
clue C is in B
clue D is not beside x
clue D is line col p
clue E is in E
extra A is line col e
extra B is areacorner
extra C is col 3
extra C only beside l
solution A=1:4:2 B=1:3:4 C=1:5:3 D=1:2:5 E=1:6:1 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 57,
    id: 'book-cat-06-57',
    tier: 'normal',
    size: '7x7',
    sha256: '354126ca61f0fe69fb723563f1c4268556e8d1235e51dce2c53fd2129f6da3a4',
    text: '''
case book-cat-06-57
title The Old Feather Toy in the Cabin
setting ship
area A Bow
area B Hold
area C Bridge
area D Cabin
area E Deck
area F Galley
kind p sit rope coil
kind k block crate
kind x block ship wheel
kind b sit bed
kind n sit long bench
kind y sit deckchair
kind i block kitchen worktop
climb k i
grid Ship 7 7
E.. Ey. E.. E.. C.. C.. C..
E.. E.. E.. E.. E.. C.. C..
Ek. E.. En2 Ek. A.. Cx. Bk.
E.. E.. En2 Ey. A.. A.. B..
D.. E.. En2 A.. Ap. Ap. B..
D.. D.. F.. Fi3 F.. B.. B..
Db1 Db1 D.. Fi3 F.. Bk. B..
open Ship 3 7 W door
open Ship 4 6 E door
open Ship 6 2 N door
open Ship 5 5 S door
open Ship 7 6 W door
open Ship 7 2 S window
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Val m
clue A is in A
clue B offset E * -3
clue B is beside y
clue C is front door
clue D is front window
clue E dir A 1 0
clue E is col 6
clue F is line row k
extra A is beside p
extra A is areacorner
extra B is line row y
extra C is line col k
extra E is line col p
extra F is line row n
solution A=1:5:4 B=1:1:3 C=1:4:7 D=1:7:2 E=1:6:6 F=1:3:5 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 58,
    id: 'book-cat-06-58',
    tier: 'normal',
    size: '7x7',
    sha256: '44487c3d5bc7ede9494b4ab702aa92d192ea10dd563aa310af4a2ff52bf9fe42',
    text: '''
case book-cat-06-58
title The Old Cat Treat Bag in the Galley
setting ship
area A Deck
area B Bow
area C Galley
area D Bridge
area E Hold
area F Cabin
kind l sit barrel
kind n sit long bench
kind i block kitchen worktop
kind x block ship wheel
kind k block crate
kind b sit bed
kind r sit rug
climb i k
grid Ship 7 7
F.. F.. F.. F.. E.. E.. E..
F.. Fr. Dx. D.. Ek. E.. Ek.
F.. Fb3 A.. D.. B.. B.. B..
F.. Fb3 Al. A.. Bn1 Bn1 Bn1
F.. A.. A.. Al. A.. B.. B..
C.. C.. C.. Ci2 Ci2 B.. B..
C.. C.. C.. C.. C.. B.. B..
open Ship 2 3 W door
open Ship 2 4 E door
open Ship 3 7 N door
open Ship 6 6 W door
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Vicky f
clue A is on b
clue B only beside i
clue C offset E * 2
clue C is line row x
clue D only beside n
clue E is on l
clue F is front door
extra B is line col i
extra C is on k
extra D is border
extra F is in B
solution A=1:3:2 B=1:7:4 C=1:2:5 D=1:5:7 E=1:4:3 F=1:6:6 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 59,
    id: 'book-cat-06-59',
    tier: 'hard',
    size: '7x7',
    sha256: '5c91f05d30906994244cbc737938612f194a0b6ac694e800f2975ab62aaedea0',
    text: '''
case book-cat-06-59
title The Old Sardine Tin in the Bow
setting ship
area A Deck
area B Galley
area C Bow
area D Cabin
area E Hold
area F Bridge
kind a block anchor winch
kind i block kitchen worktop
kind y sit deckchair
kind b sit bed
kind k block crate
kind j sit cargo pallet
kind x block ship wheel
kind s block corner desk
kind c sit chair
climb i k s
grid Ship 7 7
Fx. F.. F.. F.. F.. F.. F..
F.. Fs4 Fs4 F.. F.. F.. F..
Fc. F.. Fs4 Fc. F.. E.. C..
B.. B.. Ek. E.. Ej3 E.. C..
Bi1 Bi1 E.. E.. Ej3 E.. Cy.
D.. D.. D.. E.. E.. Aa. Aa.
Db2 Db2 D.. E.. A.. A.. A..
open Ship 3 7 N door
open Ship 4 2 N door
open Ship 5 2 E door
open Ship 6 6 N door
person A Adam m hat,scarf
person B Bea f hat
person C Carl m
person D Dan m scarf
person E Eva f hat
person F Finn m hat
silent V Vlad m
clue A with E
clue A is front door
clue B is col 1
clue C is in B|D
clue D is row 6
clue D is beside j
clue E is line col a
clue F is in D
clue * count 0 on i
extra A is in B|F
extra B is in F
extra C is line row j
extra C is line col i
extra E is border
extra E is in A|F
extra F is row 7
extra F is line col s
solution A=1:2:7 B=1:3:1 C=1:4:2 D=1:6:5 E=1:1:6 F=1:7:3 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 60,
    id: 'book-cat-06-60',
    tier: 'hard',
    size: '7x7',
    sha256: '5fe2df9e554de07abc710b6fd6d560395e355151aa4e6ec8a59cd6654cede82b',
    text: '''
case book-cat-06-60
title The Old Sock in the Bow
setting ship
area A Deck
area B Bow
area C Bridge
area D Hold
area E Cabin
area F Galley
kind y sit deckchair
kind p sit rope coil
kind x block ship wheel
kind l sit barrel
kind b sit bed
kind c sit chair
kind e block corner counter
climb e
grid Ship 7 7
Cx. C.. C.. B.. B.. Bp. B..
Cx. C.. C.. C.. F.. B.. Dl.
C.. F.. F.. C.. F.. D.. D..
Fe2 Fe2 F.. F.. F.. D.. D..
Fe2 Fl. F.. F.. F.. Dl. A..
E.. Eb1 Eb1 E.. F.. A.. A..
E.. Ec. E.. E.. E.. Ay. A..
person A Anna f hat,scarf
person B Ben m scarf
person C Carl m
person D Dana f hat,glasses
person E Eli m scarf
person F Finn m hat,glasses
silent V Val m
clue A is col 6
clue A is beside l
clue B is in A|F
clue C is not border
clue D offset C * 2
clue D is line row b
clue E is beside c
clue F is in A|C
clue F is in A|D
extra B is col 5
extra C is in C
extra C is line row x
extra D is in E
extra E is line row y
extra F is col 7
solution A=1:4:6 B=1:3:5 C=1:2:2 D=1:6:4 E=1:7:1 F=1:5:7 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 61,
    id: 'book-cat-07-61',
    tier: 'easy',
    size: '6x6',
    sha256: '375f80a86ee2ab865590aa6a75fbc41f58508d8774a958ec8a4f95f14b21f651',
    text: '''
case book-cat-07-61
title The Little Mouse in the Dunes
setting beach
area A Cafe
area B Dunes
area C Rocks
area D Sea
area E Sand
closed D
kind o block long table
kind c sit chair
kind y sit dune
kind k sit rock
kind x sit big rock
kind v block volleyball net
climb o
grid Beach 6 6
By. B.. B.. B.. Ac. A..
B.. Bk. B.. B.. Ao1 A..
Bk. Ck. B.. B.. Ao1 A..
B.. C.. By. B.. Ev3 A..
D.. Dx2 E.. E.. Ev3 E..
D.. Dx2 E.. E.. Ev3 E..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Vera f
clue A is corner
clue B is beside k
clue C is on c
clue D is on y
clue E is in C
extra A is col 6
extra B is col 1
solution A=1:6:6 B=1:2:1 C=1:1:5 D=1:4:3 E=1:3:2 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 62,
    id: 'book-cat-07-62',
    tier: 'easy',
    size: '6x6',
    sha256: 'bce513930c6b462362d4a93755609d014943545de20cfdc3c86cbec423db0f14',
    text: '''
case book-cat-07-62
title The Little Kitten in the Rocks
setting beach
area A Sand
area B Sea
area C Dunes
area D Cafe
area E Rocks
closed B
kind w sit towel
kind v block volleyball net
kind m block air mattress
kind y sit dune
kind t block table
kind c sit chair
kind k sit rock
kind i sit picnic blanket
climb t
grid Beach 6 6
C.. Dt. A.. B.. B.. B..
Cy. Dc. A.. Bm2 Bm2 E..
Av1 A.. A.. E.. E.. E..
Av1 A.. A.. E.. Ek. E..
Av1 A.. A.. Ei3 E.. E..
A.. Aw. Aw. Ei3 E.. Ek.
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Victor m
clue A is beside k
clue B is on i
clue C is on y
clue D is col 6
clue D is on k
clue E is beside v
extra A is col 5
extra E is col 2
solution A=1:3:5 B=1:5:4 C=1:2:1 D=1:6:6 E=1:4:2 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 63,
    id: 'book-cat-07-63',
    tier: 'easy',
    size: '6x6',
    sha256: 'bb4df346824351d96ba35b5d9a1eef3899ba193133e622191cc1be94bd7b76b8',
    text: '''
case book-cat-07-63
title The Tiny Fish in the Dunes
setting beach
area A Sand
area B Sea
area C Pier
area D Dunes
area E Rocks
closed B
kind j block beach ball
kind x sit big rock
kind h sit corner bench
kind y sit dune
kind k sit rock
kind i sit picnic blanket
grid Beach 6 6
D.. D.. Dy. Dy. D.. A..
Ch2 Ch2 C.. C.. C.. A..
Ch2 C.. C.. C.. C.. A..
Bx1 Bx1 E.. Ek. E.. Aj.
B.. B.. E.. E.. E.. A..
B.. B.. B.. E.. Ei3 Ei3
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Victor m
clue A is corner
clue B is in B
clue C is beside h
clue D is row 6
clue D is beside i
clue E is row 3
clue E is beside j
extra A is row 1
solution A=1:1:1 B=1:4:2 C=1:2:3 D=1:6:4 E=1:3:6 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 64,
    id: 'book-cat-07-65',
    tier: 'normal',
    size: '6x6',
    sha256: 'c2c6ca6eccc0cadaf6a47991a1008337851b12f7ffd7ba6e4bf76a90cdb297e2',
    text: '''
case book-cat-07-65
title The Little Toy Bird in the Pier
setting beach
area A Dunes
area B Sand
area C Cafe
area D Pier
area E Sea
closed E
kind y sit dune
kind i sit picnic blanket
kind 3 sit deckchair
kind p block palm
kind t block table
kind c sit chair
kind x sit big rock
kind k sit rock
climb t
grid Beach 6 6
Ay. A.. A.. E.. Ct. Bi1
A.. E.. E.. Ek. Cc. Bi1
Ex2 Ex2 E.. E.. E.. B..
E.. E.. E.. B.. Bp. B..
E.. D.. D.. B3. B.. B..
D3. D3. D.. D.. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Viola f
clue A dir B -1 1
clue B is not in A
clue C dir D -1 1
clue C only on 3
clue D is beside 3
clue E is row 2
clue E is not in C
extra A is line row y
extra A is areacorner
extra B is on x
extra D is border
extra E is line row i
solution A=1:1:5 B=1:3:2 C=1:5:4 D=1:6:3 E=1:2:1 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 65,
    id: 'book-cat-07-66',
    tier: 'normal',
    size: '6x6',
    sha256: 'ccb507da889c24c5681f51eb4462fb5e9fed51ba77a0cd4af53b016823c10bae',
    text: '''
case book-cat-07-66
title The Little Collar Bell in the Dunes
setting beach
area A Sand
area B Sea
area C Dunes
area D Pier
area E Cafe
closed B
kind p block palm
kind e sit raft
kind j block beach ball
kind y sit dune
kind 1 sit barrel
kind o block long table
kind c sit chair
climb o
grid Beach 6 6
E.. E.. D.. B.. Bj. Be1
E.. Eo2 D.. B.. B.. Be1
Ec. Eo2 D1. B.. B.. B..
E.. D.. D.. D.. C.. B..
E.. A.. A.. Cy. C.. C..
E.. A.. Ap. Cy. C.. C..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vince m
clue A offset D -2 *
clue A is border
clue B is row 5
clue C is line row o
clue D is in D
clue D is areacorner
clue E is col 6
clue E with B
extra A is in E
extra B is beside y
extra C is line col p
extra D is row 4
extra E is line col e
solution A=1:2:1 B=1:5:5 C=1:3:3 D=1:4:4 E=1:6:6 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 66,
    id: 'book-cat-07-67',
    tier: 'normal',
    size: '7x7',
    sha256: '51b2f224ef4a968868ec6f18c98e3e471907c00e6eb4fcb447e560873f451088',
    text: '''
case book-cat-07-67
title The Little Feather Toy in the Dunes
setting beach
area A Sand
area B Rocks
area C Cafe
area D Sea
area E Dunes
area F Pier
closed D
kind v block volleyball net
kind k sit rock
kind i sit picnic blanket
kind t block table
kind c sit chair
kind n block counter
kind m block air mattress
kind y sit dune
kind h sit corner bench
climb t n
grid Beach 7 7
Cn3 Cn3 C.. C.. C.. E.. E..
C.. Av1 Cc. C.. E.. E.. Ey.
A.. Av1 Ct. C.. C.. E.. Bk.
A.. Av1 A.. F.. Fh5 Fh5 Bi2
A.. A.. F.. F.. F.. Fh5 Bi2
D.. A.. Dm4 D.. B.. F.. B..
D.. D.. Dm4 D.. B.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
person F Faye f
silent V Vicky f
clue A only on k
clue B offset E * -1
clue C is line col v
clue D is line row v
clue E is beside c
clue F is in E
extra B is not border
extra B is line row i
extra C is in A
extra D is row 4
extra D is border
extra F is row 1
solution A=1:3:7 B=1:5:3 C=1:6:2 D=1:4:1 E=1:2:4 F=1:1:6 V=1:7:5
''',
  ),
  FrozenBookCase(
    number: 67,
    id: 'book-cat-07-68',
    tier: 'normal',
    size: '7x7',
    sha256: 'fce26a5962338997a75d66331f135261f608310531d4e7967ad4445d2860c863',
    text: '''
case book-cat-07-68
title The Little Cat Treat Bag in the Sand
setting beach
area A Pier
area B Sea
area C Rocks
area D Sand
area E Dunes
area F Cafe
closed B
kind f sit fence
kind 0 sit rope coil
kind a sit canoe
kind j block beach ball
kind e sit raft
kind k sit rock
kind s sit surfboard
kind y sit dune
kind o block long table
kind c sit chair
climb o
grid Beach 7 7
D.. Ds4 D.. Ey. Fc. Fo5 F..
D.. Ds4 D.. E.. E.. Fo5 F..
B.. Ba2 Ba2 A0. A.. Ck. C..
B.. B.. B.. Af1 Af1 Af1 A..
B.. B.. B.. A.. A.. A.. A..
B.. B.. Bj. A.. A.. A.. A..
Be3 Be3 B.. B.. A.. A.. A..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Vera f
clue A offset D -1 *
clue B only beside f
clue C only beside s
clue D is line col s
clue E is beside c
clue F is col 4
extra A is in A
extra A is col 7
extra B is line col c
extra C is col 1
extra F is line col y
extra F is line col 0
solution A=1:6:7 B=1:5:5 C=1:2:1 D=1:7:2 E=1:1:6 F=1:4:4 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 68,
    id: 'book-cat-07-69',
    tier: 'hard',
    size: '7x7',
    sha256: '6ea2a3c9919a13c4d3c7ffde84431fec41176c8e4f85d4cc118e9bab9f5fff78',
    text: '''
case book-cat-07-69
title The Little Sardine Tin in the Sand
setting beach
area A Rocks
area B Sand
area C Dunes
area D Cafe
area E Sea
area F Pier
closed E
kind x sit big rock
kind u block umbrella
kind y sit dune
kind o block long table
kind c sit chair
kind j block beach ball
kind h sit corner bench
kind 0 sit rope coil
kind 1 sit barrel
climb o
grid Beach 7 7
F.. F.. D.. D.. D.. Cy. C..
F.. F.. Dc. Do2 Do2 C.. C..
Fh3 Fh3 F.. E.. E.. B.. Bu.
Fh3 F.. Ej. E.. E.. E.. Ej.
F.. F.. E.. E.. E.. Ax1 A..
F.. F.. F0. F1. E.. Ax1 A..
F.. F.. F.. F.. F.. A.. A..
person A Adam m glasses
person B Ben m
person C Cora f hat,glasses
person D Dana f glasses
person E Eli m hat,glasses
person F Finn m
silent V Victor m
clue A is border
clue B is on 0
clue C is col 1
clue D is line col h
clue E is line col 1
clue F is row 2
clue * count 1 on x
extra A is in A
extra C is on h
extra D is beside h
extra D is not border
extra E is in D
extra F only on o
solution A=1:7:7 B=1:6:3 C=1:3:1 D=1:4:2 E=1:1:4 F=1:2:5 V=1:5:6
''',
  ),
  FrozenBookCase(
    number: 69,
    id: 'book-cat-07-70',
    tier: 'hard',
    size: '8x8',
    sha256: '1d9f2b5e71a3c79fbe61ddab2af569c7721ed3508c4d43569fa4a642df175349',
    text: '''
case book-cat-07-70
title The Little Sock in the Cafe
setting beach
area A Cafe
area B Sea
area C Sand
area D Rocks
area E Dunes
area F Pier
closed B
kind t block table
kind c sit chair
kind s sit surfboard
kind q block swim ring
kind v block volleyball net
kind k sit rock
kind y sit dune
kind z block beach grass
kind f sit fence
kind 0 sit rope coil
kind 3 sit deckchair
climb t
grid Beach 8 8
F.. F3. F.. F.. B.. B.. At. Ac.
F.. F.. F.. B.. B.. B.. D.. D..
F0. Ff4 Ff4 Ff4 B.. B.. D.. Dk.
F0. F.. F.. F3. F.. B.. Bq. B..
F.. F.. F.. F.. B.. Bq. E.. E..
F.. F.. Cv2 F.. Bs1 Bs1 Ez3 Ez3
C.. C.. Cv2 C.. E.. E.. E.. E..
C.. C.. Cv2 E.. E.. E.. Ey. E..
person A Anna f hat
person B Bea f
person C Cora f hat,glasses
person D Dan m scarf
person E Eva f hat,glasses,scarf
person F Faye f scarf
person G Gina f
silent V Vlad m
clue A is not beside z
clue B only beside t
clue C only beside 0
clue D is line row y
clue E dir A -1 -1
clue E is on 3
clue F is row 3
clue G is beside q
extra A is in C|E
extra A is col 5
extra C is line col 0
extra D is in A|C
extra F only on f
solution A=1:7:5 B=1:1:8 C=1:2:1 D=1:8:2 E=1:4:4 F=1:3:3 G=1:6:6 V=1:5:7
''',
  ),
  FrozenBookCase(
    number: 70,
    id: 'book-cat-07-64',
    tier: 'easy',
    size: '6x6',
    sha256: '2a93c6d77026446c65e39a6c025de32c98725520f0936f83ae5c8e66832ae98b',
    text: '''
case book-cat-07-64
title The Little Ball of Wool in the Pier
setting beach
area A Pier
area B Sand
area C Sea
area D Rocks
area E Cafe
closed C
kind 3 sit deckchair
kind i sit picnic blanket
kind p block palm
kind k sit rock
kind x sit big rock
kind w sit towel
kind t block table
kind c sit chair
climb t
grid Beach 6 6
A3. A.. B.. B.. B.. Ec.
C.. Ck. B.. B.. Bp. Et.
C.. C.. B.. B.. B.. B..
C.. Ck. Bi1 Bi1 B.. Dx2
D.. D.. D.. D.. D.. Dx2
D.. D.. D.. D.. D.. Dw.
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Vlad m
clue A is on t
clue B is in C
clue C is beside p
clue D is corner
clue E is beside i
clue E is col 3
extra C is col 5
extra D is in D
solution A=1:2:6 B=1:4:2 C=1:1:5 D=1:6:1 E=1:3:3 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 71,
    id: 'book-cat-08-71',
    tier: 'easy',
    size: '6x6',
    sha256: 'd12f72c6a7a58729977389b2af293f5353ab12e3abcba7e41ca2dcdee206f026',
    text: '''
case book-cat-08-71
title The Tiny Mouse in the Tea Garden
setting flowers
area A Canal Side
area B Greenhouse
area C Flower Rows
area D Tea Garden
area E Tulip Beds
kind k sit long bench
kind b sit bench
kind p block plant
kind a sit cart
kind t block table
kind h sit chair
kind g block flower bed
kind e sit basket
climb t
grid Flower_Market 6 6
Dh. Dt. A.. A.. A.. A..
Ca. C.. A.. A.. A.. A..
B.. E.. Ab. A.. A.. Ak1
Bp. E.. E.. Ee. E.. Ak1
B.. B.. E.. E.. Eg2 Ak1
Bp. B.. E.. Eg2 Eg2 E..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Vera f
clue A is in A
clue B is beside b
clue C is on e
clue D is col 1
clue E is on k
clue E is row 3
extra A is row 1
extra D is beside p
solution A=1:1:5 B=1:2:3 C=1:4:4 D=1:5:1 E=1:3:6 V=1:6:2
''',
  ),
  FrozenBookCase(
    number: 72,
    id: 'book-cat-08-72',
    tier: 'easy',
    size: '6x6',
    sha256: '76fdeb4cf25d268443eb347962c7756d4fc0a733aa1941defe1fd4a5415770f9',
    text: '''
case book-cat-08-72
title The Tiny Kitten in the Canal Side
setting flowers
area A Tea Garden
area B Greenhouse
area C Tulip Beds
area D Canal Side
area E Potting Shed
kind q block long table
kind h sit chair
kind p block plant
kind g block flower bed
kind e sit basket
kind b sit bench
kind f block planter
climb q
grid Flower_Market 6 6
E.. D.. D.. Db. Bp. B..
Ef3 Ef3 E.. B.. B.. B..
E.. E.. Cg2 C.. C.. C..
E.. E.. Cg2 Cg2 C.. C..
E.. C.. C.. Aq1 C.. A..
C.. C.. Ce. Aq1 Ah. A..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eva f
silent V Victor m
clue A is on b
clue B is in A
clue C is on e
clue D is row 2
clue E is beside f
clue E is col 1
extra B is row 5
extra D is in B
solution A=1:1:4 B=1:5:6 C=1:6:3 D=1:2:5 E=1:3:1 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 73,
    id: 'book-cat-08-74',
    tier: 'normal',
    size: '6x6',
    sha256: '913d25cfada1c8ff05c93b24606a59e2b79ab7cc57b09d1d5dc1f38022942f33',
    text: '''
case book-cat-08-74
title The Tiny Ball of Wool in the Flower Rows
setting flowers
area A Potting Shed
area B Tea Garden
area C Tulip Beds
area D Flower Rows
area E Greenhouse
kind f block planter
kind c block crate
kind o sit stool
kind t block table
kind h sit chair
kind g block flower bed
kind 2 block flower stall
kind p block plant
climb c t 2
grid Flower_Market 6 6
D.. E.. Ep. E.. A.. A..
D2. A.. A.. A.. A.. A..
D.. C.. A.. A.. A.. Ac.
D.. C.. C.. A.. A.. Af1
D.. C.. C.. C.. Cg2 Af1
Bh. Bt. C.. Cg2 Cg2 Ao.
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Val m
clue A with E
clue A is col 2
clue B is border
clue C dir B -1 -1
clue C is line col 2
clue D is beside p
clue E dir A -1 0
extra A is in C
extra B is beside f
extra C is in D
extra E is row 4
extra E is not border
solution A=1:5:2 B=1:6:6 C=1:3:1 D=1:1:4 E=1:4:3 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 74,
    id: 'book-cat-08-75',
    tier: 'normal',
    size: '7x7',
    sha256: 'a3e5eab150fde0d7155fb916b1cadfbe11a66c4702ed628c00bf836318514eb4',
    text: '''
case book-cat-08-75
title The Tiny Toy Bird in the Greenhouse
setting flowers
area A Canal
area B Greenhouse
area C Potting Shed
area D Canal Side
area E Flower Rows
area F Tulip Beds
closed A
kind d sit boat
kind p block plant
kind c block crate
kind f block planter
kind g block flower bed
kind a sit cart
climb c
grid Flower_Market 7 7
Fa. F.. F.. Fg4 Fg4 F.. Cp.
F.. F.. F.. Fg4 F.. F.. C..
F.. F.. D.. B.. F.. C.. C..
Fa. D.. Df2 Bp. B.. Cc. C..
E.. E.. Df2 E.. Ef3 Ef3 C..
A.. Ec. E.. E.. E.. Cp. C..
Ad1 Ad1 A.. E.. E.. C.. C..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eli m
person F Finn m
silent V Vlad m
clue A is beside g
clue B dir C 0 -1
clue B alone
clue C dir D -1 -1
clue C only beside c
clue D is line col f
clue E only on a
clue F is in E
extra A is row 2
extra B is line col c
extra C is line row c
extra D is beside p
extra F is line col p
extra F is not border
solution A=1:2:5 B=1:4:2 C=1:6:3 D=1:7:6 E=1:1:1 F=1:5:4 V=1:3:7
''',
  ),
  FrozenBookCase(
    number: 75,
    id: 'book-cat-08-76',
    tier: 'normal',
    size: '7x7',
    sha256: '0bdbd697b9af3e48e97cb002dfab902d29115c5b3cf094f1b5d538ccfa95e618',
    text: '''
case book-cat-08-76
title The Tiny Collar Bell in the Potting Shed
setting flowers
area A Greenhouse
area B Potting Shed
area C Canal
area D Flower Rows
area E Tea Garden
area F Canal Side
closed C
kind f block planter
kind p block plant
kind z sit raft
kind t block table
kind h sit chair
kind u block hedge
kind l block lamp
climb t
grid Flower_Market 7 7
Cz2 Cz2 C.. C.. C.. E.. E..
E.. E.. C.. E.. E.. E.. Et.
A.. E.. E.. E.. E.. E.. Eh.
A.. Fl. F.. Eu4 Eu4 E.. B..
Af1 F.. Df3 D.. D.. Bp. B..
Af1 F.. Df3 D.. D.. Bp. B..
A.. A.. D.. D.. B.. B.. B..
open Flower_Market 6 6 W door
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eva f
person F Finn m
silent V Victor m
clue A is line col l
clue B offset F 1 *
clue B is front door
clue C offset A 3 *
clue D is in A
clue E is on h
clue F is not in A
extra A is border
extra C is line col f
extra C is row 4
extra D is beside f
extra F is row 5
extra F is not border
solution A=1:1:2 B=1:6:5 C=1:4:3 D=1:7:1 E=1:3:7 F=1:5:4 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 76,
    id: 'book-cat-08-77',
    tier: 'normal',
    size: '7x7',
    sha256: 'dc6e63befae157e47fe01b074294f7154cc62e5df6a88e7c5679ca256f500c7a',
    text: '''
case book-cat-08-77
title The Tiny Feather Toy in the Greenhouse
setting flowers
area A Potting Shed
area B Canal Side
area C Flower Rows
area D Greenhouse
area E Tea Garden
area F Canal
closed F
kind f block planter
kind n sit fence
kind l block lamp
kind a sit cart
kind j sit wagon
kind p block plant
kind q block long table
kind h sit chair
kind d sit boat
climb q
grid Flower_Market 7 7
B.. Bn2 Bn2 Bn2 Ca. Cj3 C..
B.. B.. B.. B.. C.. Cj3 C..
B.. B.. B.. A.. C.. C.. C..
Bl. B.. A.. Af1 Af1 E.. E..
B.. B.. A.. A.. A.. E.. E..
F.. F.. D.. Dp. D.. Eq4 E..
Fd5 Fd5 F.. D.. D.. Eq4 Eh.
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Vanda f
clue A is not beside l
clue B is beside q
clue C offset A * 3
clue C is beside p
clue D offset F * 2
clue D is in C
clue E only beside a
clue F is row 5
extra A is line col d
extra A is line row j
extra B is border
extra C is line col n
extra D is line col f
extra F is in A
extra F is areacorner
solution A=1:2:1 B=1:6:7 C=1:7:4 D=1:3:5 E=1:1:6 F=1:5:3 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 77,
    id: 'book-cat-08-78',
    tier: 'hard',
    size: '7x7',
    sha256: '1667f241d50fe9aea6e3a339c19ff34dbfa03df5073320a14b9954648dad0543',
    text: '''
case book-cat-08-78
title The Tiny Cat Treat Bag in the Greenhouse
setting flowers
area A Potting Shed
area B Canal Side
area C Greenhouse
area D Canal
area E Flower Rows
area F Tulip Beds
closed D
kind p block plant
kind o sit stool
kind f block planter
kind x sit rock
kind e sit basket
kind g block flower bed
grid Flower_Market 7 7
Cp. C.. A.. Fg3 Fg3 F.. F..
A.. A.. A.. F.. Fg3 F.. F..
Ao. A.. A.. Ap. F.. F.. F..
A.. Ap. A.. E.. E.. E.. Ef2
B.. B.. B.. E.. E.. E.. Ef2
Bf1 B.. B.. D.. D.. E.. E..
Bf1 B.. B.. Dx. D.. D.. Ee.
person A Anna f scarf
person B Ben m
person C Cora f glasses,scarf
person D Dana f
person E Eli m glasses,scarf
person F Faye f hat
silent V Val m
clue A is in A|F
clue B offset D * -3
clue B is line row g
clue B is areacorner
clue C is border
clue D is in B|F
clue E is row 5
clue E is line col p
clue F is col 1
clue F others m 1
extra A is in F
extra A is line row o
extra C is in B|D
extra C is beside f
extra D is beside g
extra D is col 6
extra E is not border
extra F is line col o
solution A=1:3:5 B=1:1:3 C=1:7:2 D=1:2:6 E=1:5:4 F=1:4:1 V=1:6:7
''',
  ),
  FrozenBookCase(
    number: 78,
    id: 'book-cat-08-79',
    tier: 'hard',
    size: '7x7',
    sha256: '284ea6299578ee75ff274ea0086249b84f52435ba9095c9fa4ba3ac25a17f0d3',
    text: '''
case book-cat-08-79
title The Lost Sardine Tin in the Potting Shed
setting flowers
area A Canal Side
area B Greenhouse
area C Flower Rows
area D Tea Garden
area E Canal
area F Potting Shed
closed E
kind l block lamp
kind g block flower bed
kind 2 block flower stall
kind t block table
kind h sit chair
kind y sit canoe
kind p block plant
kind f block planter
climb 2 t
grid Flower_Market 7 7
A.. A.. F.. F.. Fp. F.. F..
A.. A.. Al. Fp. F.. F.. F..
Al. F.. F.. F.. Ff3 Ff3 B..
A.. A.. F.. F.. B.. B.. Bg1
A.. A.. C.. C2. B.. Bg1 Bg1
D.. D.. D.. C.. B.. B.. B..
Dt. Dh. D.. Ey2 Ey2 E.. E..
person A Adam m hat,scarf
person B Ben m hat
person C Carl m glasses
person D Dan m scarf
person E Eli m hat,glasses
person F Faye f hat
silent V Vanda f
clue A only on t
clue B is in A|C
clue C is col 7
clue D is beside g
clue D is line col y
clue E is row 1
clue E is line col p
clue F is line row f
extra B is line row g
extra B is not border
extra C is line row l
extra F is in C|F
solution A=1:7:1 B=1:4:2 C=1:2:7 D=1:5:5 E=1:1:4 F=1:3:3 V=1:6:6
''',
  ),
  FrozenBookCase(
    number: 79,
    id: 'book-cat-08-80',
    tier: 'hard',
    size: '8x8',
    sha256: 'ee8de63201fa6d0dac729198e7d8d204cd85150b90b7bef58ee3d17eee6b14cb',
    text: '''
case book-cat-08-80
title The Tiny Sock in the Potting Shed
setting flowers
area A Greenhouse
area B Flower Rows
area C Canal Side
area D Tulip Beds
area E Canal
area F Potting Shed
area G Tea Garden
closed E
kind p block plant
kind 2 block flower stall
kind c block crate
kind f block planter
kind g block flower bed
kind z sit raft
kind x sit rock
kind q block long table
kind h sit chair
climb 2 c q
grid Flower_Market 8 8
E.. E.. E.. E.. F.. Fp. F.. D..
E.. E.. E.. E.. Ex. D.. D.. D..
Ez3 Ez3 Ex. C.. C.. D.. D.. D..
A.. Ap. E.. C.. Cf1 D.. D.. Dg2
A.. G.. Gq4 C.. Cf1 B.. Dg2 Dg2
G.. G.. Gq4 Gh. B.. B.. B.. B..
G.. G.. Bc. B.. B.. B.. B.. B..
G.. G.. B.. B.. Bc. B2. B2. B..
person A Anna f hat,glasses,scarf
person B Ben m hat
person C Cora f glasses
person D Dana f scarf
person E Eva f hat
person F Faye f glasses
person G Gina f hat,glasses,scarf
silent V Vlad m
clue A dir B 1 -1
clue B is in G
clue B offset F -1 *
clue C is beside z
clue D is in C|G
clue E is on 2
clue F is border
clue G offset E * 1
extra A is in A|G
extra A is line row c
extra B is line row q
extra D is line row f
extra D is in C|D
extra F is in A|B
extra F is col 8
extra G only beside p
extra G is in F|G
solution A=1:7:1 B=1:5:2 C=1:3:3 D=1:4:4 E=1:8:6 F=1:6:8 G=1:1:7 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 80,
    id: 'book-cat-08-73',
    tier: 'easy',
    size: '6x6',
    sha256: '05830274cd1214240d5e0cf922b7efcb7a142a89234dcc955022bf837f53faa8',
    text: '''
case book-cat-08-73
title The Curious Fish in the Flower Rows
setting flowers
area A Flower Rows
area B Potting Shed
area C Tea Garden
area D Tulip Beds
area E Greenhouse
kind f block planter
kind q block long table
kind h sit chair
kind g block flower bed
kind p block plant
climb q
grid Flower_Market 6 6
D.. D.. D.. D.. D.. D..
D.. D.. D.. Dg4 Dg4 D..
B.. B.. D.. Dg4 A.. A..
B.. B.. E.. Cq3 A.. Af1
B.. B.. Ep. Cq3 A.. Af1
Bf2 Bf2 C.. Ch. C.. C..
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Val m
clue A is beside f
clue A is col 2
clue B is col 4
clue C is beside h
clue D is in A
clue E is row 3
clue E is in B
extra C is row 6
extra D is col 5
solution A=1:5:2 B=1:1:4 C=1:6:3 D=1:4:5 E=1:3:1 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 81,
    id: 'book-cat-09-81',
    tier: 'easy',
    size: '6x6',
    sha256: '53a459ef9841c4c773a98cbede6cd14a7e0bb5956b4d80d120d6a73e4d99b18e',
    text: '''
case book-cat-09-81
title The Curious Mouse in the Boulevard
setting paris
area A Boulevard
area B Terrace
area C Kiosk Corner
area D Plaza
area E Bakery
kind t sit tree
kind h sit chair
kind k block kiosk
kind e sit statue
kind x block corner counter
climb k x
grid Paris 6 6
D.. De. A.. A.. A.. A..
C.. C.. C.. E.. At. Ex1
C.. C.. C.. E.. Ex1 Ex1
C.. C.. Ck. E.. E.. E..
B.. B.. B.. B.. E.. E..
B.. Bh. Bh. B.. E.. E..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Vlad m
clue A is beside t
clue B is row 2
clue B is on x
clue C is in C
clue D is on h
clue E is row 4
clue E is beside k
extra C is col 1
solution A=1:1:5 B=1:2:6 C=1:3:1 D=1:6:3 E=1:4:2 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 82,
    id: 'book-cat-09-82',
    tier: 'easy',
    size: '6x6',
    sha256: '2b0eb9b151eb8020749a38e3bc197699912db73e9e48b112c5f2594b729c5eb0',
    text: '''
case book-cat-09-82
title The Curious Kitten in the Bookshop
setting paris
area A Bistro
area B Bakery
area C Boulevard
area D Bookshop
area E Kiosk Corner
kind a block table
kind h sit chair
kind v block counter
kind t sit tree
kind 2 block bookcase
kind k block kiosk
kind o block hedge
climb a v 2 k
grid Paris 6 6
C.. C.. D.. D.. D22 D22
C.. Ct. D.. D.. Ah. Aa.
C.. C.. Ct. B.. A.. A..
C.. C.. E.. B.. B.. B..
Eo3 E.. E.. E.. Bv1 Bv1
Eo3 Ek. E.. E.. B.. B..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Val m
clue A is beside v
clue B is in C
clue C is beside a
clue C is col 6
clue D is beside k
clue E is on t
extra A is col 5
extra B is row 1
solution A=1:4:5 B=1:1:1 C=1:3:6 D=1:6:3 E=1:2:2 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 83,
    id: 'book-cat-09-84',
    tier: 'normal',
    size: '6x6',
    sha256: '504e487910d3a57ac690e8581e979937a87c6d4c27903ed5d9cd314afca9be10',
    text: '''
case book-cat-09-84
title The Curious Ball of Wool in the Bakery
setting paris
area A Plaza
area B Kiosk Corner
area C Terrace
area D Boulevard
area E Bakery
kind e sit statue
kind k block kiosk
kind u block umbrella
kind t sit tree
kind x block corner counter
climb k x
grid Paris 6 6
A.. A.. D.. B.. B.. Bk.
A.. A.. Dt. B.. C.. B..
A.. A.. D.. D.. C.. C..
A.. A.. Dt. E.. C.. C..
Ae. Ex1 Ex1 E.. Cu. Cu.
E.. Ex1 E.. E.. C.. C..
open Paris 6 4 S window
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vicky f
clue A only beside u
clue B only beside t
clue C is beside k
clue D is front window
clue E dir B -1 0
clue E is not border
extra A is line row t
extra E is in A
solution A=1:4:6 B=1:3:3 C=1:1:5 D=1:6:4 E=1:2:2 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 84,
    id: 'book-cat-09-85',
    tier: 'normal',
    size: '7x7',
    sha256: 'ede13f95e4cec1ba1a3e169317bab0826cd0e8e4711af75ee3f6614760812a62',
    text: '''
case book-cat-09-85
title The Curious Toy Bird in the Kiosk Corner
setting paris
area A Kiosk Corner
area B Bakery
area C Bistro
area D Bookshop
area E Boulevard
area F Terrace
kind k block kiosk
kind o block hedge
kind x block corner counter
kind y block long table
kind h sit chair
kind d block bookshelf
kind 2 block bookcase
kind t sit tree
kind a block table
climb k x y d 2 a
grid Paris 7 7
B.. Bx2 B.. B.. A.. A.. A..
Bx2 Bx2 B.. B.. A.. A.. Ao1
F.. C.. Ch. Cy3 A.. A.. Ao1
F.. C.. C.. Cy3 D.. D24 Ak.
F.. Fh. Fa. D.. Dd. D24 D..
E.. Et. Et. E.. D.. D.. D..
E.. E.. E.. E.. D.. D.. Dd.
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Vera f
clue A dir C 1 1
clue B is on h
clue C only on 2
clue D offset B * 1
clue D is border
clue E is row 6
clue E is not on t
clue F is in D
clue F is line row k
extra A is corner
extra A is col 7
extra D is row 1
extra E is beside t
solution A=1:7:7 B=1:3:3 C=1:5:6 D=1:1:4 E=1:6:1 F=1:4:5 V=1:2:2
''',
  ),
  FrozenBookCase(
    number: 85,
    id: 'book-cat-09-86',
    tier: 'normal',
    size: '7x7',
    sha256: '3a3f6b9c255f781de1d00a8e948423a9100a685e028d5c4114353244150f7b58',
    text: '''
case book-cat-09-86
title The Curious Collar Bell in the Terrace
setting paris
area A Plaza
area B Boulevard
area C Bistro
area D Terrace
area E Bookshop
area F Kiosk Corner
kind 1 block flower bed
kind e sit statue
kind m sit bus
kind l block lamp
kind a block table
kind h sit chair
kind u block umbrella
kind 2 block bookcase
kind k block kiosk
climb a 2 k
grid Paris 7 7
A.. A.. E.. E.. D.. D.. Du.
Ae. A11 E.. E.. Du. D.. D..
A.. A11 A11 E23 E23 E.. B..
A.. A.. Ca. B.. B.. B.. B..
A.. A.. Ch. B.. Bm2 B.. Bl.
A.. A.. C.. B.. Bm2 B.. B..
F.. Fk. F.. Bl. Bm2 B.. B..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
person F Finn m
silent V Vicky f
clue A offset C -1 *
clue A is beside 2
clue B is line row a
clue C with B
clue D only on m
clue E is beside k
clue F is col 6
extra B is in A
extra C is beside e
extra D is line row l
extra F is in D
solution A=1:2:4 B=1:4:2 C=1:3:1 D=1:5:5 E=1:7:3 F=1:1:6 V=1:6:7
''',
  ),
  FrozenBookCase(
    number: 86,
    id: 'book-cat-09-87',
    tier: 'normal',
    size: '7x7',
    sha256: '53dd06c6e6afb16ef2dea19746d4252d771394eb5fc7607d13debe32077ab838',
    text: '''
case book-cat-09-87
title The Curious Feather Toy in the Bakery
setting paris
area A Bistro
area B Bakery
area C Bookshop
area D Plaza
area E Kiosk Corner
area F Terrace
kind y block long table
kind h sit chair
kind v block counter
kind 5 block bread rack
kind 2 block bookcase
kind b sit bench
kind k block kiosk
kind 0 block planter
climb y v 2 k
grid Paris 7 7
F.. F.. F.. E.. E.. E.. E..
F04 F04 F.. F.. E.. E.. E..
F.. F.. B.. B.. Ek. B.. Bv2
Fh. F.. B5. B.. B.. B5. Bv2
A.. A.. A.. B.. B.. B.. D..
C.. C23 Ay1 Ay1 A.. D.. Db.
C.. C23 C.. Ah. A.. Db. D..
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eli m
person F Finn m
silent V Vince m
clue A only beside 5
clue A offset E * -1
clue B alone
clue C with A
clue D is col 2
clue D is line row 5
clue E is in A
clue F is beside b
clue F is line row y
extra A is row 3
extra B is line col b
extra B is col 7
extra C is line col k
extra E is col 4
solution A=1:3:3 B=1:2:7 C=1:5:5 D=1:4:2 E=1:7:4 F=1:6:6 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 87,
    id: 'book-cat-09-88',
    tier: 'hard',
    size: '7x7',
    sha256: '2dfbb7b7da056b242ae4ff0389428795f7b0f7def2ed3fa9cbe87eb1f7736ae1',
    text: '''
case book-cat-09-88
title The Curious Cat Treat Bag in the Bistro
setting paris
area A Plaza
area B Kiosk Corner
area C Boulevard
area D Bookshop
area E Bistro
area F Bakery
kind n sit long bench
kind f block fountain
kind k block kiosk
kind t sit tree
kind d block bookshelf
kind 6 block shop counter
kind r sit armchair
kind a block table
kind h sit chair
kind v block counter
climb k d 6 a v
grid Paris 7 7
A.. An1 Bk. B.. Fv3 F.. Ct.
A.. An1 D.. D.. Fv3 F.. C..
A.. An1 A.. D.. D.. F.. E..
A.. A.. D.. D.. D.. D.. Eh.
A.. A.. D.. Dd. D.. D.. Ea.
A.. Af. D.. D.. D62 Dd. D..
A.. D.. D.. D.. D62 Dr. D..
person A Adam m
person B Bea f hat,glasses
person C Cora f
person D Dan m hat
person E Eli m glasses,scarf
person F Finn m hat
silent V Vlad m
clue A is line row h
clue B is not on r
clue C is col 1
clue C is line row a
clue D notwith E
clue E is line row n
clue E dir D 1 -1
clue F is in A|E
clue F offset B * -2
clue * group glasses not border
extra A is in A
extra B is beside d
extra D is in C|F
extra D is in B|C
extra E is in B|F
extra F is beside n
solution A=1:4:2 B=1:6:5 C=1:5:1 D=1:1:7 E=1:2:6 F=1:3:3 V=1:7:4
''',
  ),
  FrozenBookCase(
    number: 88,
    id: 'book-cat-09-89',
    tier: 'hard',
    size: '8x8',
    sha256: '938eb9bc4fd0533a9f49b01b1e00ca3fe71240c306c08a5bd7d8efdf43a8bf2c',
    text: '''
case book-cat-09-89
title The Curious Sardine Tin in the Bistro
setting paris
area A Bakery
area B Plaza
area C Bookshop
area D Terrace
area E Bistro
area F Boulevard
area G Kiosk Corner
kind v block counter
kind q sit basket
kind e sit statue
kind d block bookshelf
kind 0 block planter
kind h sit chair
kind y block long table
kind t sit tree
kind k block kiosk
climb v d y k
grid Paris 8 8
E.. E.. E.. Ft. Gk. G.. G.. G..
E.. E.. F.. F.. B.. G.. B.. A..
Eh. Ey5 C.. C.. B.. Be. B.. A..
E.. Ey5 C.. Cd. D03 D03 Av2 Av2
E.. C.. Cd. Dh. D.. D.. D.. A..
D.. D.. D.. D.. D.. A.. A.. A..
D.. D04 D04 D.. A.. A.. A.. Aq.
D.. A.. A.. Av1 Av1 A.. A.. A..
person A Anna f scarf
person B Bea f
person C Carl m
person D Dan m hat,scarf
person E Eva f
person F Faye f hat
person G Gus m hat
silent V Viola f
clue A is in B|C
clue B is on q
clue C is line col e
clue D dir F 0 1
clue E only beside y
clue F is col 2
clue G is not beside h
clue G is line row h
clue * group m not border
clue * count 1 on t
extra A is line col v
extra A is in B|E
extra C is in A|F
extra C is not border
extra D is row 2
extra D is in C|F
extra E is line row y
extra F is in A|D
extra G is in B|D
solution A=1:3:5 B=1:7:8 C=1:6:6 D=1:2:3 E=1:4:1 F=1:8:2 G=1:5:7 V=1:1:4
''',
  ),
  FrozenBookCase(
    number: 89,
    id: 'book-cat-09-90',
    tier: 'hard',
    size: '8x8',
    sha256: '7bf1b994286fa4cf22b4b31a938025036bfa74bb30ea78629daa109916d971a6',
    text: '''
case book-cat-09-90
title The Curious Sock in the Boulevard
setting paris
area A Terrace
area B Bookshop
area C Bakery
area D Boulevard
area E Plaza
area F Kiosk Corner
area G Bistro
kind h sit chair
kind 2 block bookcase
kind v block counter
kind 4 block bread oven
kind t sit tree
kind o block hedge
kind n sit long bench
kind f block fountain
kind k block kiosk
kind a block table
climb 2 v k a
grid Paris 8 8
Dn4 Dn4 Dn4 Dt. D.. D.. D.. D..
D.. D.. D.. D.. G.. G.. C.. D..
E.. Do3 Do3 D.. Gh. Ga. C4. C..
E.. E.. E.. G.. G.. F.. A.. C..
Ef. E.. E.. Fk. F.. F.. A.. C..
B21 E.. E.. A.. A.. A.. Ah. C4.
B21 E.. E.. A.. Ah. C.. C.. C..
B.. B.. B.. C.. Cv2 Cv2 C.. C..
open Paris 8 3 E door
person A Anna f
person B Bea f
person C Carl m hat
person D Dana f scarf
person E Eli m scarf
person F Faye f hat
person G Gina f scarf
silent V Val m
clue A is front door
clue B dir G -1 1
clue B is in C|F
clue C offset A -1 *
clue D offset E * 1
clue E is row 5
clue F alonewith B
clue G is line col o
clue * count 1 on 2
clue * group hat not border
extra B is in C|G
extra C is in A|C
extra C is in A|E
extra D is line row n
extra D is line col v
extra E is in E|F
extra E is in A|F
extra F is col 7
extra F is in C
extra G is row 4
solution A=1:8:3 B=1:3:8 C=1:7:4 D=1:1:6 E=1:5:5 F=1:2:7 G=1:4:2 V=1:6:1
''',
  ),
  FrozenBookCase(
    number: 90,
    id: 'book-cat-09-83',
    tier: 'easy',
    size: '6x6',
    sha256: '9e92e4545c2382320b618ec00b72ecce56168ae41e7fa4a8e7e6f78f1d9d2287',
    text: '''
case book-cat-09-83
title The Mysterious Fish in the Kiosk Corner
setting paris
area A Bakery
area B Terrace
area C Bistro
area D Boulevard
area E Kiosk Corner
kind v block counter
kind 5 block bread rack
kind 0 block planter
kind h sit chair
kind a block table
kind t sit tree
kind k block kiosk
kind o block hedge
climb v a k
grid Paris 6 6
C.. Bh. B.. B02 B02 B..
C.. B.. B.. A.. A.. B..
C.. Ch. B.. E.. A.. A..
C.. Ca. E.. Ek. A.. Av1
Dt. E.. E.. A.. A.. Av1
D.. Eo3 Eo3 E.. A.. A5.
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Vera f
clue A is beside k
clue B is in A
clue C is on t
clue D is beside h
clue E is col 3
clue E is in E
extra B is beside 5
extra D is in B
solution A=1:3:4 B=1:6:5 C=1:5:1 D=1:2:2 E=1:4:3 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 91,
    id: 'book-cat-10-91',
    tier: 'easy',
    size: '6x6',
    sha256: '6536bd85fe5fdda474a21f76e8bc545afa6bddf5c8e4baa7a23a3df6f4c90be9',
    text: '''
case book-cat-10-91
title The Mysterious Mouse in the Courtyard
setting flats
area A Courtyard
area B Roof Terrace
area C Laundry
area D Stairwell
area E Bedroom
kind n sit bench
kind u sit sunbed
kind w block washer
kind 3 block clothes rack
kind r sit rug
kind e sit bed
climb w
grid Apartment_Building 6 6
C31 C31 C.. Ee2 E.. A..
C.. C.. E.. Ee2 E.. An.
C.. C.. Bu. B.. D.. D..
Cw. B.. Bu. B.. D.. Dr.
C.. B.. B.. B.. B.. B..
B.. B.. B.. B.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Vera f
clue A is row 1
clue A is beside e
clue B is in B
clue B is col 2
clue C is on r
clue D is beside w
clue E is on u
solution A=1:1:5 B=1:6:2 C=1:4:6 D=1:5:1 E=1:3:3 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 92,
    id: 'book-cat-10-92',
    tier: 'easy',
    size: '6x6',
    sha256: 'e523c7bee301c244fa9b9365393dea5336c21293741af771bc66956615ec9e8d',
    text: '''
case book-cat-10-92
title The Mysterious Kitten in the Courtyard
setting flats
area A Roof Terrace
area B Stairwell
area C Laundry
area D Cellar
area E Courtyard
kind p block plant
kind b block bicycle
kind w block washer
kind 3 block clothes rack
kind z block wardrobe
kind a sit tree
climb w z
grid Apartment_Building 6 6
C.. C31 C31 C.. C.. Ea.
Cw. C.. D.. Dz2 Dz2 E..
C.. B.. B.. A.. D.. E..
Bb. B.. B.. A.. E.. E..
B.. B.. B.. Ap. E.. Ea.
B.. Bb. B.. E.. E.. E..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Vera f
clue A is row 4
clue A is in E
clue B is on a
clue C is on w
clue D is beside 3
clue E is col 2
extra D is row 1
extra E is in B
solution A=1:4:5 B=1:5:6 C=1:2:1 D=1:1:4 E=1:3:2 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 93,
    id: 'book-cat-10-93',
    tier: 'normal',
    size: '7x7',
    sha256: 'c28036b85923866f027e563868c666ef247f72d33d3da3d3a5c33db247531382',
    text: '''
case book-cat-10-93
title The Peculiar Fish in the Laundry
setting flats
area A Bedroom
area B Courtyard
area C Laundry
area D Roof Terrace
area E Stairwell
area F Living Room
kind e sit bed
kind n sit bench
kind w block washer
kind 3 block clothes rack
kind z block wardrobe
kind u sit sunbed
kind j sit steps
kind s sit sofa
kind r sit rug
climb w z
grid Apartment_Building 7 7
B.. B.. E.. E.. C.. C.. C..
Bn. B.. E.. E.. C.. C.. Cz3
Ej4 Ej4 Ej4 C.. C.. C32 Cz3
E.. E.. Cw. C.. C.. C32 A..
F.. E.. C.. C.. C.. A.. A..
F.. Fs5 C.. C.. D.. Ae1 A..
Fr. Fs5 F.. C.. Du. Ae1 A..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Vince m
clue A is beside 3
clue B only on z
clue C offset B 3 *
clue C is in A
clue D alone
clue D is line col w
clue E is line row r
clue F is line row w
extra A is line row z
extra C is areacorner
extra D is line col j
extra E is in F
extra F is in C
solution A=1:3:5 B=1:2:7 C=1:5:6 D=1:1:3 E=1:7:2 F=1:4:4 V=1:6:1
''',
  ),
  FrozenBookCase(
    number: 94,
    id: 'book-cat-10-94',
    tier: 'normal',
    size: '7x7',
    sha256: '21215a68e3d861b8bb8136f65aabf60e6647793ce7d1a6a9ee8885c0f7b13b39',
    text: '''
case book-cat-10-94
title The Mysterious Ball of Wool in the Cellar
setting flats
area A Roof Terrace
area B Stairwell
area C Bedroom
area D Cellar
area E Laundry
area F Courtyard
kind 4 block planter
kind p block plant
kind g sit long bench
kind b block bicycle
kind e sit bed
kind d block crate
kind w block washer
kind 7 block flower bed
climb d w
grid Apartment_Building 7 7
E.. Ew. E.. A.. A.. F.. F74
Ce3 E.. Dd. A.. A.. F74 F74
Ce3 E.. D.. A.. A.. F.. F..
C.. C.. C.. A.. A.. F.. F..
Ap. C.. A.. A.. A.. B.. B..
Ap. C.. Ag2 Ag2 Ag2 B.. B..
A41 A41 A.. A.. A.. Bb. B..
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eva f
person F Finn m
silent V Vince m
clue A only beside d
clue B is not beside b
clue C is row 2
clue D dir B -1 -1
clue D is col 4
clue E is in A
clue E is not beside g
clue F is on w
extra B is line col b
extra B is areacorner
extra C is line col 4
extra D is line col g
extra E is not border
solution A=1:3:3 B=1:5:6 C=1:2:1 D=1:4:4 E=1:6:5 F=1:1:2 V=1:7:7
''',
  ),
  FrozenBookCase(
    number: 95,
    id: 'book-cat-10-95',
    tier: 'normal',
    size: '7x7',
    sha256: '7f9586645636a09ae760f07bd42505a8615cda916b6e079b7ebf204fc676faff',
    text: '''
case book-cat-10-95
title The Mysterious Toy Bird in the Stairwell
setting flats
area A Roof Terrace
area B Living Room
area C Cellar
area D Courtyard
area E Stairwell
area F Bedroom
kind 4 block planter
kind u sit sunbed
kind s sit sofa
kind r sit rug
kind 9 sit log pile
kind b block bicycle
kind e sit bed
grid Apartment_Building 7 7
D.. Db. F.. Fe4 B.. B.. Bs2
Eb. D.. D.. Fe4 B.. Br. Bs2
E.. D.. Db. F.. Au. B.. A..
E.. E.. Eb. F.. A.. A.. A..
E.. E.. A.. A41 A41 A.. A..
C.. C.. C.. C93 C93 C93 C..
C.. C.. C.. C.. C.. C.. C..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
person F Faye f
silent V Vanda f
clue A offset D -3 *
clue A is line col s
clue B dir E 0 -1
clue C is on e
clue D is beside 9
clue E is in E
clue E only beside b
clue F is on r
extra A is line row b
extra B is areacorner
extra B is col 1
extra D is line row 9
solution A=1:3:7 B=1:5:1 C=1:1:4 D=1:6:3 E=1:4:2 F=1:2:6 V=1:7:5
''',
  ),
  FrozenBookCase(
    number: 96,
    id: 'book-cat-10-96',
    tier: 'normal',
    size: '7x7',
    sha256: '577a5e92c90b3e39a77d45d30ab5fa16f0f4ae4c5996443671eb3de092ed5109',
    text: '''
case book-cat-10-96
title The Mysterious Collar Bell in the Bedroom
setting flats
area A Living Room
area B Bedroom
area C Stairwell
area D Laundry
area E Cellar
area F Courtyard
kind s sit sofa
kind r sit rug
kind e sit bed
kind y sit cat bed
kind b block bicycle
kind w block washer
kind z block wardrobe
kind 1 sit basket
kind 9 sit log pile
kind n sit bench
climb w z
grid Apartment_Building 7 7
E.. E.. E.. E.. E.. B.. B..
F.. E94 E94 E94 B.. B.. Be2
Fn. F.. F.. B.. B.. B.. Be2
F.. F.. Fn. By. D.. D.. D..
Ar. As1 Cb. C.. D.. Dz3 D..
A.. As1 C.. Cb. D1. Dz3 Dw.
A.. A.. C.. C.. C.. D.. D..
open Apartment_Building 1 4 N window
open Apartment_Building 1 6 N window
open Apartment_Building 7 1 W window
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
person F Faye f
silent V Vlad m
clue A is not border
clue B dir C 0 1
clue B only beside 1
clue C is row 2
clue D is line col s
clue E dir C -1 -1
clue E is front window
clue F is beside n
extra A is line row e
extra A is line col b
extra C is in B
extra D is border
extra E is row 1
extra F is line col r
solution A=1:3:3 B=1:6:6 C=1:2:5 D=1:7:2 E=1:1:4 F=1:4:1 V=1:5:7
''',
  ),
  FrozenBookCase(
    number: 97,
    id: 'book-cat-10-97',
    tier: 'normal',
    size: '7x7',
    sha256: 'df512c9beb857893c1f45b2599128f213964f56e5d0283eceb64e923f02aeba4',
    text: '''
case book-cat-10-97
title The Mysterious Feather Toy in the Cellar
setting flats
area A Cellar
area B Living Room
area C Laundry
area D Courtyard
area E Bedroom
area F Stairwell
kind z block wardrobe
kind d block crate
kind s sit sofa
kind r sit rug
kind w block washer
kind 2 block cardboard box
kind i block bin
kind e sit bed
kind y sit cat bed
kind b block bicycle
climb z d w 2
grid Apartment_Building 7 7
E.. Ey. Ee3 E.. E.. Di. D..
E.. E.. Ee3 E.. E.. E.. E..
A.. A.. Az1 A.. E.. E.. E..
B.. A.. Az1 Ad. Ee4 Ee4 F..
B.. B.. A.. A.. C.. F.. Fb.
B.. C.. C.. C.. C.. C2. C..
Br. Bs2 Bs2 C.. C2. Cw. C..
open Apartment_Building 1 1 N window
open Apartment_Building 3 1 W window
open Apartment_Building 4 1 W window
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Vanda f
clue A is line col e
clue B offset D -1 *
clue B is col 4
clue C offset A 1 *
clue C is front window
clue D with E
clue D is line col z
clue E is beside w
clue F is beside b
extra A is line col 2
extra A is line row e
extra B is line col d
extra C is line row z
extra D is line col s
extra E is on 2
solution A=1:2:6 B=1:5:4 C=1:3:1 D=1:6:3 E=1:7:5 F=1:4:7 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 98,
    id: 'book-cat-10-98',
    tier: 'hard',
    size: '7x7',
    sha256: 'd2dfe248891c8601942f7d881c097b738a8bc7dbd3772ff315933ca15ff4d15d',
    text: '''
case book-cat-10-98
title The Peculiar Cat Treat Bag in the Bedroom
setting flats
area A Cellar
area B Courtyard
area C Living Room
area D Laundry
area E Bedroom
area F Roof Terrace
kind 8 block ladder
kind b block bicycle
kind i block bin
kind s sit sofa
kind r sit rug
kind w block washer
kind e sit bed
kind 4 block planter
kind u sit sunbed
climb w
grid Apartment_Building 7 7
Cr. Cs2 Cs2 E.. Ee3 Ee3 E..
C.. Bb. C.. E.. E.. E.. A81
B.. B.. C.. E.. A.. A.. A81
B.. B.. B.. Dw. A.. A.. A81
Bi. Bb. B.. D.. A.. A.. A..
B.. F.. F.. F.. F44 F.. F..
B.. Fu. F.. F.. F44 F.. F..
open Apartment_Building 5 3 E door
open Apartment_Building 5 5 W door
person A Anna f scarf
person B Bea f hat
person C Carl m hat,glasses
person D Dana f glasses,scarf
person E Eva f hat
person F Faye f
silent V Vince m
clue A is front door
clue B is col 4
clue C dir D 0 -1
clue C is in B
clue C is areacorner
clue D is beside s
clue E is line col s
clue E is row 3
clue F is in F
extra A is in A|D
extra B is in E
extra F is line col 8
solution A=1:5:5 B=1:1:4 C=1:7:1 D=1:2:3 E=1:3:2 F=1:6:7 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 99,
    id: 'book-cat-10-99',
    tier: 'hard',
    size: '8x8',
    sha256: '28c1727e385d50001a7d9ff6b52262f7a565458faeff5cc0cb6e87e7bcee8a25',
    text: '''
case book-cat-10-99
title The Peculiar Sardine Tin in the Cellar
setting flats
area A Living Room
area B Courtyard
area C Cellar
area D Roof Terrace
area E Stairwell
area F Laundry
area G Bedroom
kind s sit sofa
kind r sit rug
kind 6 block hedge
kind a sit tree
kind h block shelf
kind p block plant
kind g sit long bench
kind w block washer
kind e sit bed
climb h w
grid Apartment_Building 8 8
C.. C.. B.. B.. B62 B62 A.. Ar.
C.. Ch. B.. B.. B.. G.. As1 As1
C.. B.. B.. Ba. G.. G.. G.. G..
C.. B.. B.. E.. G.. Ge4 Ge4 G..
F.. F.. E.. E.. Eg3 Eg3 Eg3 E..
F.. F.. E.. E.. E.. E.. E.. E..
F.. Fw. Dp. D.. D.. D.. D.. D..
F.. D.. D.. D.. D.. D.. Dp. D..
person A Anna f hat,glasses
person B Ben m scarf
person C Carl m hat,glasses
person D Dana f hat
person E Eli m
person F Faye f hat
person G Gus m
silent V Viola f
clue A is on a
clue B is row 5
clue B is not beside g
clue C only on h
clue C dir D 1 0
clue D dir F 0 1
clue D is line col p
clue E is corner
clue F is row 7
clue F is not border
clue G only on e
extra B is in B|E
extra D is in A|D
extra E is in C|F
extra F is line row w
solution A=1:3:4 B=1:5:3 C=1:2:2 D=1:1:7 E=1:8:1 F=1:7:5 G=1:4:6 V=1:6:8
''',
  ),
  FrozenBookCase(
    number: 100,
    id: 'book-cat-10-100',
    tier: 'hard',
    size: '8x8',
    sha256: 'e4e5e3c94ab1d458bb074e31f64d8893ca4c56e42e86f392252db46d567790ab',
    text: '''
case book-cat-10-100
title The Mysterious Sock in the Cellar
setting flats
area A Courtyard
area B Bedroom
area C Cellar
area D Living Room
area E Laundry
area F Stairwell
area G Roof Terrace
kind 6 block hedge
kind e sit bed
kind z block wardrobe
kind l sit barrel
kind h block shelf
kind s sit sofa
kind r sit rug
kind w block washer
kind p block plant
kind g sit long bench
climb z h w
grid Apartment_Building 8 8
G.. Dr. Ds5 Ch. Cz3 A.. A.. A..
G.. D.. Ds5 C.. Cz3 C.. A61 A61
G.. G.. G.. G.. C.. C.. A.. A61
B.. Gg6 G.. C.. C.. C.. A.. A..
B.. Gg6 Ew. C.. C.. C.. C.. A..
Be2 Gg6 E.. E.. Cz4 Cz4 C.. C..
Be2 B.. E.. E.. F.. F.. C.. C..
B.. B.. E.. E.. Fp. F.. Fp. Cl.
person A Adam m hat,glasses,scarf
person B Ben m
person C Carl m
person D Dana f hat,glasses
person E Eli m glasses
person F Finn m glasses
person G Gina f
silent V Vera f
clue A offset D 3 *
clue B dir C 1 0
clue C is in A|D
clue D only on z
clue E dir B -1 1
clue E only beside r
clue F is beside z
clue G is beside w
clue * count 0 on e
extra A is line col l
extra B is in B|D
extra B is areacorner
extra C is line col p
extra C is beside 6
extra D is line row s
extra F is line row w
solution A=1:4:8 B=1:8:1 C=1:3:7 D=1:1:5 E=1:2:2 F=1:5:6 G=1:6:3 V=1:7:4
''',
  ),
  FrozenBookCase(
    number: 101,
    id: 'book-cat-11-101',
    tier: 'easy',
    size: '6x6',
    sha256: '70aa4086abfc1277c726369c80de4196096d37fa930cda0e3766e18a92a397e3',
    text: '''
case book-cat-11-101
title The Peculiar Mouse in the Reading Nook
setting catcafe
area A Kitchen
area B Play Room
area C Nap Room
area D Hall
area E Reading Nook
kind u block corner counter
kind t block shelf
kind k sit cat tree
kind j sit cat bed
kind y sit long bench
kind r block bookshelf
climb u t r
grid Cat_Cafe 6 6
C.. C.. B.. Bk2 Bk2 B..
Cj. C.. C.. C.. B.. B..
E.. E.. Er. Cj. Au1 Au1
D.. D.. A.. A.. Au1 A..
D.. D.. A.. At. A.. A..
Dy3 Dy3 Dy3 D.. A.. A..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Vicky f
clue A is on j
clue B is beside k
clue B is col 5
clue C is beside y
clue D is in C
clue D is col 2
clue E is corner
extra C is row 5
extra E is col 6
solution A=1:3:4 B=1:2:5 C=1:5:1 D=1:1:2 E=1:6:6 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 102,
    id: 'book-cat-11-103',
    tier: 'normal',
    size: '7x7',
    sha256: '3c793b9fb110cffe88bbda103cd8962f9b12a43887ea80def4f2f300a1d41dd1',
    text: '''
case book-cat-11-103
title The Precious Fish in the Play Room
setting catcafe
area A Kitchen
area B Hall
area C Cafe Room
area D Reading Nook
area E Garden
area F Play Room
kind u block corner counter
kind w block plant
kind b block table
kind a sit chair
kind s block bookcase
kind k sit cat tree
kind i block cardboard box
climb u b s i
grid Cat_Cafe 7 7
B.. B.. Bw. Ew. A.. Au1 Au1
B.. D.. D.. E.. A.. Au1 A..
Ds2 Ds2 D.. D.. A.. A.. A..
C.. C.. C.. C.. A.. A.. F..
Ca. Cb. C.. F.. Fi. F.. F..
Cb. Ca. C.. F.. F.. F.. F..
C.. C.. C.. F.. Fk3 Fk3 F..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
person F Finn m
silent V Vanda f
clue A is in C
clue B is in B
clue C is row 6
clue C is line col u
clue D is on u
clue E with A
clue F dir E 1 0
clue F only on a
extra A is line row k
extra B is line row w
extra D is col 6
extra E is row 4
extra E is areacorner
solution A=1:7:3 B=1:1:2 C=1:6:7 D=1:2:6 E=1:4:4 F=1:5:1 V=1:3:5
''',
  ),
  FrozenBookCase(
    number: 103,
    id: 'book-cat-11-104',
    tier: 'normal',
    size: '7x7',
    sha256: '8805e3373c5e864639ca7e71c3238fdb86668001c5786376b2303513a08714da',
    text: '''
case book-cat-11-104
title The Peculiar Ball of Wool in the Cafe Room
setting catcafe
area A Hall
area B Garden
area C Nap Room
area D Cafe Room
area E Kitchen
area F Reading Nook
kind x block clothes rack
kind 0 sit tree
kind j sit cat bed
kind b block table
kind a sit chair
kind v block kitchen worktop
kind r block bookshelf
climb b v r
grid Cat_Cafe 7 7
D.. D.. D.. Db. D.. B0. B..
D.. D.. A.. Da. D.. D.. D..
A.. A.. Ax2 Ax2 D.. D.. D..
Ax1 Ax1 A.. A.. Da. Db. D..
A.. A.. A.. Fr. F.. E.. E..
C.. A.. A.. A.. F.. Ev3 Ev3
C.. Cj. A.. Fr. F.. F.. F..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
person F Faye f
silent V Vanda f
clue A offset E -2 *
clue A is col 2
clue B is beside r
clue B with D
clue C is line col b
clue D dir E 1 0
clue E is on b
clue F is in D
extra A is line col j
extra C is line col a
extra D is areacorner
extra D is line row j
extra F is row 1
extra F only beside b
solution A=1:2:2 B=1:5:5 C=1:6:4 D=1:7:7 E=1:4:6 F=1:1:3 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 104,
    id: 'book-cat-11-105',
    tier: 'normal',
    size: '7x7',
    sha256: '083a1648df79aaba5a51f132b1f6cd2afa6804e2e55ad24b303b6706e3890c1f',
    text: '''
case book-cat-11-105
title The Peculiar Toy Bird in the Garden
setting catcafe
area A Kitchen
area B Garden
area C Nap Room
area D Hall
area E Cafe Room
area F Play Room
kind v block kitchen worktop
kind w block plant
kind j sit cat bed
kind n sit rug
kind b block table
kind a sit chair
kind k sit cat tree
kind h block scratching post
climb v b
grid Cat_Cafe 7 7
E.. C.. Cj. B.. Bw. F.. F..
E.. C.. Cj. C.. F.. Fh. F..
Ea. Eb. E.. C.. F.. Fh. F..
D.. D.. Av1 A.. A.. F.. Fk2
D.. Dw. Av1 A.. A.. F.. Fk2
D.. D.. Dw. Dn. D.. F.. F..
D.. D.. Dn. D.. D.. F.. F..
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eva f
person F Faye f
silent V Viola f
clue A is line col n
clue B offset F * 3
clue B is beside w
clue C dir A 1 -1
clue C is row 4
clue D only beside k
clue E only beside n
clue F is corner
extra A is line col j
extra B is line row w
extra C is in D
extra D is col 6
extra F is line col a
solution A=1:3:3 B=1:1:4 C=1:4:2 D=1:5:6 E=1:6:5 F=1:7:1 V=1:2:7
''',
  ),
  FrozenBookCase(
    number: 105,
    id: 'book-cat-11-106',
    tier: 'normal',
    size: '7x7',
    sha256: '185ae94850527b016de52b02a3a3401d5d044d08c15cb06642c5aaecbd491d9d',
    text: '''
case book-cat-11-106
title The Peculiar Collar Bell in the Hall
setting catcafe
area A Play Room
area B Nap Room
area C Hall
area D Reading Nook
area E Cafe Room
area F Kitchen
kind k sit cat tree
kind j sit cat bed
kind h block scratching post
kind i block cardboard box
kind r block bookshelf
kind d block counter
kind u block corner counter
climb i r d u
grid Cat_Cafe 7 7
Dr. D.. A.. A.. Aj. A.. A..
D.. D.. A.. A.. A.. Aj. Ah.
A.. A.. A.. A.. Ak1 Ak1 B..
E.. Ed2 F.. Fu3 F.. B.. B..
E.. Ed2 F.. Fu3 Fu3 B.. Bj.
E.. Ci. C.. F.. F.. Bj. B..
C.. C.. Ci. F.. F.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Val m
clue A offset D -2 *
clue A is on k
clue B is on r
clue C only on j
clue D only on u
clue E is line row i
clue F is in D
extra C is in B
extra D is col 4
extra E is line col h
extra F is line col d
solution A=1:3:5 B=1:1:1 C=1:6:6 D=1:5:4 E=1:7:7 F=1:2:2 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 106,
    id: 'book-cat-11-107',
    tier: 'hard',
    size: '7x7',
    sha256: 'd4e940c393a9d8f4d94bcf74462dc50d193d52357d9973e435327bfd3b07d45f',
    text: '''
case book-cat-11-107
title The Peculiar Feather Toy in the Kitchen
setting catcafe
area A Cafe Room
area B Play Room
area C Hall
area D Nap Room
area E Kitchen
area F Reading Nook
kind d block counter
kind k sit cat tree
kind i block cardboard box
kind x block clothes rack
kind j sit cat bed
kind v block kitchen worktop
kind r block bookshelf
climb d i v r
grid Cat_Cafe 7 7
Cx4 C.. Fr. F.. F.. Fr. F..
Cx4 C.. C.. F.. F.. F.. F..
C.. C.. C.. D.. Ad1 Ad1 A..
B.. B.. C.. Dj. E.. A.. A..
B.. Bi. B.. D.. E.. A.. A..
B.. B.. B.. E.. E.. Ad2 A..
B.. Bk3 Bk3 Ev5 Ev5 Ad2 A..
open Cat_Cafe 7 7 S window
open Cat_Cafe 7 1 S window
open Cat_Cafe 7 4 S window
person A Adam m
person B Bea f
person C Carl m hat
person D Dan m hat
person E Eva f
person F Finn m glasses
silent V Viola f
clue A is row 5
clue A is in C|E
clue B is line row r
clue C is not beside j
clue D offset C * -1
clue D is line row j
clue E is in A
clue E alone
clue F is front window
clue F others any 1
clue * group f border
extra B is line col v
extra C is in C|D
extra C is in C|F
extra D is in B|E
extra E is line row d
extra F is in A|B
solution A=1:5:5 B=1:1:4 C=1:3:3 D=1:4:2 E=1:6:7 F=1:7:1 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 107,
    id: 'book-cat-11-108',
    tier: 'hard',
    size: '7x7',
    sha256: 'd7b6f2f89a1ceec62d1291b025cd766ecdf9cb433156243eea6138229167193f',
    text: '''
case book-cat-11-108
title The Peculiar Cat Treat Bag in the Garden
setting catcafe
area A Hall
area B Nap Room
area C Cafe Room
area D Garden
area E Play Room
area F Reading Nook
kind r block bookshelf
kind j sit cat bed
kind b block table
kind a sit chair
kind w block plant
kind k sit cat tree
kind s block bookcase
climb r b s
grid Cat_Cafe 7 7
Ca. Cb. C.. E.. Ek1 Ek1 E..
Cb. Ca. C.. E.. E.. Ej. E..
A.. Ar. C.. Ej. E.. B.. Bj.
C.. C.. C.. E.. E.. Bj. B..
C.. C.. C.. E.. E.. B.. B..
D.. D.. Dw. D.. Fs2 Fs2 B..
D.. D.. D.. Dw. F.. F.. F..
person A Anna f scarf
person B Ben m
person C Carl m
person D Dana f
person E Eli m hat
person F Finn m hat
silent V Vanda f
clue A with D
clue A is line col s
clue B offset E 3 *
clue B is not in F
clue C dir E 1 -1
clue C is areacorner
clue D is in B
clue E is on j
clue F is line row k
clue * count 2 on j
extra A is in B|E
extra B is beside w
extra C is in A|D
extra D is border
extra D is line col j
extra E is in D|E
extra F is line row a
extra F is line row b
solution A=1:4:6 B=1:6:2 C=1:7:1 D=1:5:7 E=1:3:4 F=1:1:3 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 108,
    id: 'book-cat-11-109',
    tier: 'hard',
    size: '8x8',
    sha256: '59d0a4d16e39fc0408a086cdaa6d697fc3b5c365ae3102471609ab6678c2499b',
    text: '''
case book-cat-11-109
title The Peculiar Sardine Tin in the Hall
setting catcafe
area A Nap Room
area B Kitchen
area C Hall
area D Reading Nook
area E Cafe Room
area F Play Room
area G Garden
kind j sit cat bed
kind o sit armchair
kind v block kitchen worktop
kind x block clothes rack
kind i block cardboard box
kind s block bookcase
kind n sit rug
kind d block counter
kind k sit cat tree
kind 0 sit tree
climb v i s d
grid Cat_Cafe 8 8
C.. Ci. C.. C.. B.. Bv1 Bv1 Ao.
C.. C.. C.. Aj. B.. B.. B.. Aj.
Cx2 Cx2 D.. A.. A.. A.. A.. A..
Ds3 Dn. Ds4 A.. A.. A.. A.. A..
Ds3 D.. Ds4 D.. G.. G0. A.. A..
D.. D.. D.. D.. D.. G.. G.. G..
D.. D.. D.. D.. E.. Fk6 Fk6 F..
Dn. D.. E.. E.. Ed5 Ed5 F.. F..
person A Adam m hat,glasses
person B Ben m
person C Carl m hat
person D Dana f
person E Eva f scarf
person F Finn m hat
person G Gus m hat
silent V Vince m
clue A is col 7
clue B is col 3
clue C is on i
clue D is beside 0
clue E is row 5
clue F alonewith A
clue F is line row s
clue G is in C|G
extra A is in A
extra B is border
extra E is beside s
extra F is in A|G
extra G is line col n
solution A=1:3:7 B=1:8:3 C=1:1:2 D=1:6:6 E=1:5:4 F=1:4:8 G=1:2:1 V=1:7:5
''',
  ),
  FrozenBookCase(
    number: 109,
    id: 'book-cat-11-110',
    tier: 'hard',
    size: '8x8',
    sha256: '4cd4c400f7e15ead7434e91f252893d125912f172e1e86248fae441389acfb57',
    text: '''
case book-cat-11-110
title The Peculiar Sock in the Hall
setting catcafe
area A Hall
area B Kitchen
area C Garden
area D Nap Room
area E Cafe Room
area F Reading Nook
area G Play Room
kind r block bookshelf
kind v block kitchen worktop
kind w block plant
kind j sit cat bed
kind b block table
kind a sit chair
kind k sit cat tree
climb r v b
grid Cat_Cafe 8 8
E.. E.. F.. F.. Fr. F.. Fr. C..
Ea. Eb. E.. F.. A.. F.. F.. Cw.
E.. E.. E.. E.. Ar. Gk2 C.. C..
E.. Eb. E.. E.. G.. Gk2 G.. G..
E.. Ea. E.. E.. G.. G.. G.. G..
B.. Bv1 E.. Dj. G.. G.. G.. G..
B.. Bv1 D.. D.. Gj. G.. G.. G..
B.. Dj. D.. D.. G.. G.. Gk3 Gk3
person A Adam m hat,glasses,scarf
person B Ben m hat,glasses
person C Carl m hat
person D Dan m
person E Eva f
person F Faye f hat
person G Gina f
silent V Vera f
clue A is line row a
clue B with D
clue B is beside k
clue C offset D 2 *
clue D others glasses 1
clue E is row 3
clue F is on b
clue F dir G -1 0
clue G is areacorner
clue * group glasses border
extra A is in C|E
extra B is line row k
extra C is on j
extra C is in D|F
extra D is in D|G
extra D is in F|G
extra E is in B|C
extra G is line row v
extra G is in D|E
solution A=1:5:1 B=1:8:6 C=1:6:4 D=1:4:5 E=1:3:7 F=1:2:2 G=1:7:3 V=1:1:8
''',
  ),
  FrozenBookCase(
    number: 110,
    id: 'book-cat-11-102',
    tier: 'easy',
    size: '6x6',
    sha256: '1236358283a540435e5e081de4610b44f08d3742e32f0047aa873e364e5fd79b',
    text: '''
case book-cat-11-102
title The Peculiar Kitten in the Cafe Room
setting catcafe
area A Play Room
area B Reading Nook
area C Hall
area D Cafe Room
area E Garden
kind k sit cat tree
kind h block scratching post
kind r block bookshelf
kind i block cardboard box
kind d block counter
kind 1 block hedge
kind w block plant
climb r i d
grid Cat_Cafe 6 6
E13 Ew. B.. Br. B.. Dd2
E13 E.. E.. E.. D.. Dd2
E.. E.. E.. Ci. C.. D..
E.. A.. Ah. C.. C.. C..
A.. A.. A.. A.. C.. C..
A.. A.. Ah. Ak1 Ak1 Ci.
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Victor m
clue A is beside w
clue B is on i
clue C is beside h
clue D is on k
clue E is on d
solution A=1:2:2 B=1:3:4 C=1:5:3 D=1:6:5 E=1:1:6 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 111,
    id: 'book-cat-12-111',
    tier: 'easy',
    size: '6x6',
    sha256: 'ec6b620d41261ecc2d99009d1650f37668cb5fc791f458edba7d97c613aa1454',
    text: '''
case book-cat-12-111
title The Precious Mouse in the Bakery
setting rooftops
area A Alley
area B Balcony
area C Back Yard
area D Bakery
area E Roofs
kind p block bin
kind g block planter
kind j block crate
kind w block counter
kind a block chimney
climb j w
grid Rooftops 6 6
C.. Cp. Cj. C.. Ap. A..
C.. C.. Cj. C.. Ap. A..
C.. C.. C.. Ea. A.. A..
Cp. Bg1 B.. E.. E.. A..
B.. Bg1 B.. Dw2 E.. E..
B.. B.. B.. Dw2 D.. D..
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Vicky f
clue A is beside p
clue B is beside g
clue C is beside a
clue D is corner
clue D is in C
clue E is on j
extra A is in A
solution A=1:3:5 B=1:6:2 C=1:4:4 D=1:1:1 E=1:2:3 V=1:5:6
''',
  ),
  FrozenBookCase(
    number: 112,
    id: 'book-cat-12-112',
    tier: 'easy',
    size: '6x6',
    sha256: '67a9704bafb2f3b1d8441a96e15365d946614ba71212c3dfb62c8aa5042ea1c3',
    text: '''
case book-cat-12-112
title The Precious Kitten in the Roofs
setting rooftops
area A Bakery
area B Alley
area C Roofs
area D Back Yard
area E Balcony
kind w block counter
kind k block cardboard box
kind a block chimney
kind z block hedge
kind j block crate
kind b block plant
kind g block planter
climb w k j
grid Rooftops 6 6
A.. E.. E.. Eg3 Eg3 E..
A.. E.. E.. Eb. Dz2 Dz2
A.. A.. B.. D.. D.. Dz2
A.. Aw1 Bk. D.. D.. Dj.
A.. Aw1 B.. D.. D.. D..
A.. A.. A.. D.. C.. Ca.
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Vanda f
clue A is beside w
clue A is row 4
clue B is in C
clue C is col 4
clue D is beside j
clue E is beside b
solution A=1:4:1 B=1:6:5 C=1:3:4 D=1:5:6 E=1:2:3 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 113,
    id: 'book-cat-12-113',
    tier: 'normal',
    size: '7x7',
    sha256: '94795f3699d90ab0c78c79772c145bd9b58b682ed099d6799d9a3cac54dd89c3',
    text: '''
case book-cat-12-113
title The Treasured Fish in the Balcony
setting rooftops
area A Roofs
area B Back Yard
area C Bakery
area D Balcony
area E Alley
area F Attic
kind a block chimney
kind b block plant
kind p block bin
kind w block counter
kind g block planter
kind k block cardboard box
climb w k
grid Rooftops 7 7
A.. A.. A.. A.. A.. A.. D..
Ab. A.. Aa. A.. A.. Aa. D..
A.. F.. Fk. A.. Db. D.. D..
B.. B.. E.. D.. D.. Dg2 Dg2
Bp. B.. Ep. D.. D.. D.. D..
E.. E.. Ep. D.. Db. D.. D..
E.. C.. C.. Cw1 Cw1 C.. C..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Vince m
clue A dir B -1 -1
clue A only beside p
clue B is not beside b
clue C dir A -1 1
clue D is row 5
clue E is line col w
clue E is row 3
clue F is beside g
extra A is line row p
extra B is line col a
extra B is line row w
extra C is in D
extra C is line col g
extra D is not border
extra F is beside b
solution A=1:6:2 B=1:7:3 C=1:2:7 D=1:5:6 E=1:3:4 F=1:4:5 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 114,
    id: 'book-cat-12-114',
    tier: 'normal',
    size: '7x7',
    sha256: 'c1b0d2b0597462410ab6154fa7f653cbb19b868a839cd5b14250091618ce1a29',
    text: '''
case book-cat-12-114
title The Precious Ball of Wool in the Alley
setting rooftops
area A Back Yard
area B Attic
area C Alley
area D Bakery
area E Roofs
area F Balcony
kind p block bin
kind o sit window seat
kind r sit fence
kind w block counter
kind v sit basket
kind a block chimney
kind f block bicycle
climb w
grid Rooftops 7 7
C.. A.. Ap. A.. Ap. B.. Bo1
C.. C.. A.. D.. Dv. B.. Bo1
Cr2 Cr2 Cr2 D.. Dw3 B.. B..
C.. C.. C.. D.. Dw3 D.. D..
F.. C.. C.. D.. D.. D.. D..
F.. E.. Ea. Ea. E.. E.. E..
F.. Ff. E.. E.. E.. E.. E..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Vicky f
clue A with B
clue B is on w
clue C with D
clue D is on r
clue E is beside v
clue F is corner
extra A is row 5
extra A is in D
extra C is line row o
extra C is line row p
extra D is not border
extra F is col 7
solution A=1:5:6 B=1:4:5 C=1:1:1 D=1:3:3 E=1:2:4 F=1:7:7 V=1:6:2
''',
  ),
  FrozenBookCase(
    number: 115,
    id: 'book-cat-12-115',
    tier: 'normal',
    size: '7x7',
    sha256: 'e5a6d9001caea68fcbb1a0138c3dae71cb0e8fb6435f5bf26cd8ebe6fa60e344',
    text: '''
case book-cat-12-115
title The Precious Toy Bird in the Attic
setting rooftops
area A Attic
area B Back Yard
area C Alley
area D Balcony
area E Bakery
area F Roofs
kind k block cardboard box
kind f block bicycle
kind p block bin
kind j block crate
kind b block plant
kind w block counter
kind a block chimney
kind d block washing line
climb k j w
grid Rooftops 7 7
E.. E.. E.. E.. E.. C.. D..
E.. E.. Ew1 Ew1 E.. Cj. D..
Bp. Bp. B.. B.. D.. D.. Db.
B.. B.. B.. Bf. B.. Bf. D..
F.. Fd2 B.. B.. B.. Ak. A..
F.. Fd2 F.. Fa. F.. F.. A..
F.. Fd2 F.. F.. F.. F.. F..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Vera f
clue A dir E 1 0
clue B is not border
clue B is line row k
clue C is row 4
clue C is in D
clue D offset A -1 *
clue D is beside a
clue E is line row b
clue F is beside w
clue F is areacorner
extra A is line col p
extra A is beside d
extra B is line col w
extra D is line row a
extra E is line col f
solution A=1:7:1 B=1:5:4 C=1:4:7 D=1:6:3 E=1:3:6 F=1:2:5 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 116,
    id: 'book-cat-12-116',
    tier: 'normal',
    size: '7x7',
    sha256: '1135866c9d6d2f795eaedf149e1fb12f23d24e377d250dbb78bdeb6ea136ad8a',
    text: '''
case book-cat-12-116
title The Precious Collar Bell in the Bakery
setting rooftops
area A Back Yard
area B Roofs
area C Bakery
area D Alley
area E Balcony
area F Attic
kind f block bicycle
kind a block chimney
kind w block counter
kind v sit basket
kind q sit barrel
kind l block wardrobe
climb w l
grid Rooftops 7 7
C.. C.. C.. B.. B.. Ba. Ba.
C.. C.. C.. C.. B.. B.. D..
C.. C.. C.. Cw1 B.. B.. Dq.
C.. Cw2 C.. Cw1 Dq. D.. D..
C.. Cw2 Cv. E.. F.. D.. D..
Cv. Af. C.. E.. Fl3 F.. F..
A.. A.. Ef. E.. Fl3 F.. F..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Vlad m
clue A dir D 1 -1
clue B is on q
clue C is on v
clue D offset C * 3
clue D is in E
clue E is col 5
clue F is beside w
extra A only beside f
extra D is areacorner
extra E is in B
extra F is col 3
solution A=1:7:2 B=1:3:7 C=1:6:1 D=1:5:4 E=1:1:5 F=1:4:3 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 117,
    id: 'book-cat-12-117',
    tier: 'hard',
    size: '7x7',
    sha256: '30dcfe24ba6bf6a255db9bb4c2e68694313303cbcb5f7803f44f77d1f6773416',
    text: '''
case book-cat-12-117
title The Precious Feather Toy in the Balcony
setting rooftops
area A Balcony
area B Alley
area C Back Yard
area D Roofs
area E Attic
area F Bakery
kind f block bicycle
kind g block planter
kind j block crate
kind a block chimney
kind k block cardboard box
kind i block trunk
kind w block counter
kind s block table
kind t sit chair
climb j k i w s
grid Rooftops 7 7
B.. Bg1 Bg1 B.. A.. Af. A..
B.. B.. B.. E.. E.. E.. E..
Cj. B.. E.. E.. E.. E.. E..
C.. C.. C.. E.. Ei. Ek. Ek.
C.. C.. Cj. F.. F.. F.. Fs.
Da. D.. D.. F.. F.. F.. Ft.
Da. D.. D.. F.. F.. Fw2 Fw2
person A Anna f hat
person B Ben m scarf
person C Carl m
person D Dana f hat,scarf
person E Eva f scarf
person F Faye f hat
silent V Val m
clue A dir E 1 -1
clue A with E
clue B is in A|E
clue B is line col s
clue C alonewith D
clue C is line row s
clue D is line col j
clue E is col 6
clue F only beside f
extra A is in A|F
extra B is line col k
extra C is in A|C
extra D is beside j
extra E is not border
extra E is in C|F
solution A=1:7:4 B=1:2:7 C=1:5:2 D=1:4:1 E=1:6:6 F=1:1:5 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 118,
    id: 'book-cat-12-118',
    tier: 'hard',
    size: '8x8',
    sha256: 'e66b94e1874ba9b6166192930448257186a6c7c33765873b6e7cbe329779c7bc',
    text: '''
case book-cat-12-118
title The Precious Cat Treat Bag in the Roofs
setting rooftops
area A Bakery
area B Attic
area C Roofs
area D Balcony
area E Alley
area F Back Yard
kind w block counter
kind m block bookcase
kind a block chimney
kind b block plant
kind g block planter
kind q sit barrel
kind d block washing line
kind f block bicycle
kind j block crate
climb w m j
grid Rooftops 8 8
F.. F.. F.. F.. F.. F.. F.. F..
Ff. F.. F.. F.. F.. F.. F.. F..
D.. D.. F.. Fd5 Fd5 Fd5 F.. F..
B.. Db. D.. Db. D.. A.. Ff. Fj.
Bm3 D.. D.. C.. Ca. A.. F.. F..
Bm3 D.. D.. C.. C.. A.. Aw1 Aw1
B.. Dg4 Dg4 Aw2 A.. A.. A.. A..
E.. Eq. E.. Aw2 A.. A.. A.. A..
person A Anna f
person B Bea f glasses
person C Cora f
person D Dan m hat
person E Eva f hat,scarf
person F Finn m hat
person G Gina f hat,glasses
silent V Victor m
clue A offset B * 2
clue A only beside w
clue B is beside d
clue C is beside b
clue D is on q
clue E is beside f
clue F is not beside g
clue G is line row g
extra A is not border
extra B is line col d
extra C is line row b
extra E is line col f
extra E is line col w
extra F is in D|F
extra F is border
extra G is areacorner
solution A=1:6:6 B=1:2:4 C=1:4:5 D=1:8:2 E=1:3:7 F=1:1:8 G=1:7:1 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 119,
    id: 'book-cat-12-119',
    tier: 'hard',
    size: '8x8',
    sha256: 'e450cd3ded05c10fd7923cbfdeead78f59da2312a68acfa54d3583206f0b1ece',
    text: '''
case book-cat-12-119
title The Treasured Sardine Tin in the Balcony
setting rooftops
area A Roofs
area B Attic
area C Alley
area D Bakery
area E Back Yard
area F Balcony
kind a block chimney
kind i block trunk
kind g block planter
kind q sit barrel
kind w block counter
kind v sit basket
kind d block washing line
kind b block plant
climb i w
grid Rooftops 8 8
C.. C.. C.. A.. A.. A.. F.. Fb.
Cg1 C.. C.. A.. A.. F.. F.. B..
Cg1 C.. Cq. Aa. A.. F.. B.. Bi.
C.. C.. C.. E.. E.. D.. D.. Dw2
E.. C.. Ed3 Ed3 Ed3 E.. Dv. Dw2
E.. E.. E.. E.. E.. E.. D.. D..
E.. E.. E.. E.. E.. E.. E.. D..
Ed4 Ed4 Ed4 E.. E.. E.. E.. D..
person A Adam m
person B Ben m
person C Cora f hat
person D Dan m hat
person E Eli m
person F Faye f
person G Gina f glasses,scarf
silent V Val m
clue A is line col a
clue A is not beside d
clue B dir F 1 0
clue C is not beside a
clue D is in F
clue E is line col g
clue F is line row a
clue F is col 8
clue G alonewith C E
clue G is line row b
extra A is not border
extra B is in D|F
extra B is in C|D
extra C is line col d
extra C is in A|C
extra D is col 6
extra E is in C
extra G is in C|F
solution A=1:7:4 B=1:6:7 C=1:5:2 D=1:2:6 E=1:4:1 F=1:3:8 G=1:1:3 V=1:8:5
''',
  ),
  FrozenBookCase(
    number: 120,
    id: 'book-cat-12-120',
    tier: 'hard',
    size: '8x8',
    sha256: '95cfb41d05e6f172896ae85730eea2f5710dcc3d84b56d163510e439d00ad0e6',
    text: '''
case book-cat-12-120
title The Precious Sock in the Attic
setting rooftops
area A Balcony
area B Bakery
area C Back Yard
area D Attic
area E Alley
area F Roofs
kind g block planter
kind y block corner counter
kind p block bin
kind i block trunk
kind j block crate
kind q sit barrel
kind a block chimney
kind b block plant
climb y i j
grid Rooftops 8 8
E.. E.. C.. C.. C.. Cp. D.. D..
E.. Eq. E.. C.. C.. Cp. Di. Di.
F.. F.. E.. E.. E.. Ej. D.. D..
Fa. F.. E.. E.. E.. E.. E.. D..
F.. Fb. F.. Eg3 Eg3 Ej. E.. D..
F.. F.. Fa. B.. By2 By2 E.. D..
A.. A.. A.. B.. By2 B.. B.. B..
Ag1 Ag1 A.. B.. B.. B.. B.. B..
open Rooftops 6 8 E window
person A Anna f hat,scarf
person B Ben m glasses
person C Carl m hat
person D Dana f hat,glasses,scarf
person E Eva f hat
person F Faye f
person G Gina f scarf
silent V Vera f
clue A only beside a
clue A is not beside b
clue B is beside p
clue C is not beside y
clue D dir G 0 -1
clue E offset C * -1
clue E is line row b
clue E others scarf 1
clue F alone
clue G is front window
clue * group m border
extra C is in B|E
extra C is in B|F
extra D is line col a
extra D is in E|F
extra F is in A|F
extra F is in A|E
solution A=1:3:1 B=1:1:5 C=1:8:7 D=1:4:3 E=1:5:6 F=1:7:2 G=1:6:8 V=1:2:4
''',
  ),
];
