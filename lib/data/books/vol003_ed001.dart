// FROZEN by `dart run tool/freeze_book.dart` - never edit by hand.
//
// Volume 3, edition 1: the christmas book (docs/features/BookCodes.md, GEN-083).
// DRAFT of edition 1 (2026-12-09): frozen before the owner approved the
// final PDFs; frozen again while it is a draft, then never again.

import 'book_case.dart';

const List<FrozenBookCase> vol003Ed001 = <FrozenBookCase>[
  FrozenBookCase(
    number: 1,
    id: 'book-christmas-01-01',
    tier: 'tutorial',
    size: '4x4',
    sha256: '8056e052781c0cbb08c71f0152c79e362084db4ec4f8a811f99e535eaf660ef7',
    text: '''
case book-christmas-01-01
title The Missing Present in the Porch
setting cabin
lost present
area A Pantry
area B Porch
area C Kitchen
kind k block barrel
kind c sit chair
kind o block stove
grid Cabin 4 4
C.. Bc. B.. B..
Co. B.. Bc. B..
Ak. A.. Ak. B..
A.. A.. A.. A..
person D Dasher m
person P Pebble f
person M Mrs_Claus f
silent ? Present m
barred animals D A C off c
clue D is in B
clue P is in C
clue M is col 2
clue M is beside k
extra D is row 2
solution D=1:2:4 P=1:1:1 M=1:3:2 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 2,
    id: 'book-christmas-01-02',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'cafaaec671b2d73a4c6e8ffbc1dea93d282399a84967e8e092be211d106f6abb',
    text: '''
case book-christmas-01-02
title The Missing Star in the Hall
setting cabin
lost star
area A Porch
area B Bedroom
area C Hall
kind c sit chair
kind b sit bed
kind r sit rug
grid Cabin 4 4
B.. Bb1 Bb1 Ac.
B.. B.. B.. A..
C.. C.. B.. A..
Cr. C.. C.. Cr.
person J Juniper f
person V Vixen f
person P Pebble f
silent ? Star m
barred animals V B C off c b
clue J is on r
clue V is row 3
clue P is on b
clue P is col 2
solution J=1:4:1 V=1:3:4 P=1:1:2 ?=1:2:3
''',
  ),
  FrozenBookCase(
    number: 3,
    id: 'book-christmas-01-03',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'ac2ba450df52c931536da127dfcae39450785a592db96f8172641136560f304c',
    text: '''
case book-christmas-01-03
title The Missing Sleigh Bell in the Snowy Yard
setting cabin
lost bell
area A Parlour
area B Porch
area C Snowy Yard
kind 3 block piano
kind c sit chair
kind g sit sleigh
grid Cabin 4 4
B.. B.. Bc. B..
Cg2 Bc. B.. A..
Cg2 C.. A31 A..
C.. C.. A31 A..
person M Mrs_Claus f
person B Blitzen m
person F Frosty m
silent ? Bell m
barred animals B A off c g
barred outdoors F A off g
clue M is row 4
clue M is in A
clue B is beside g
clue F is beside c
solution M=1:4:4 B=1:3:2 F=1:2:3 ?=1:1:1
''',
  ),
  FrozenBookCase(
    number: 4,
    id: 'book-christmas-01-04',
    tier: 'tutorial',
    size: '4x4',
    sha256: '97a47d99522a8811867f6375fca2c6fb618e5069a2cf82c2935aa28531053f2b',
    text: '''
case book-christmas-01-04
title The Missing Mitten in the Hall
setting cabin
lost mitten
area A Hall
area B Porch
area C Kitchen
kind x block fir tree
kind n block snow pile
kind j block kitchen worktop
kind t block table
kind c sit chair
grid Cabin 4 4
Ax. A.. C.. Cc.
A.. A.. C.. Ct.
A.. Bn. C.. Cj1
B.. B.. C.. Cj1
person D Dasher m
person S Santa m
person J Juniper f
silent ? Mitten m
barred animals D A C off c
clue D is beside n
clue S is in A
clue J is col 3
clue J is beside t
extra S is col 1
solution D=1:4:2 S=1:3:1 J=1:2:3 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 5,
    id: 'book-christmas-01-06',
    tier: 'easy',
    size: '5x5',
    sha256: 'b2de4ca909020f2744efa570b0bfaabac744708c1052f7197a2805a05069260a',
    text: '''
case book-christmas-01-06
title The Missing Snow Globe in the Kitchen
setting cabin
lost snow_globe
area A Parlour
area B Snowy Yard
area C Pantry
area D Kitchen
kind x block fir tree
kind m block hedge
kind e block crate
kind o block stove
grid Cabin 5 5
C.. C.. C.. B.. B..
Do. C.. C.. B.. B..
D.. C.. B.. B.. B..
D.. C.. Bm1 Bm1 A..
Ce. Ce. Bm1 A.. Ax.
person M Mrs_Claus f
person S Santa m
person P Pebble f
person B Blitzen m
silent ? Snow_globe m
barred animals B A C D
clue M is beside e
clue S is in D
clue P is in A
clue B is row 2
solution M=1:4:2 S=1:3:1 P=1:5:4 B=1:2:5 ?=1:1:3
''',
  ),
  FrozenBookCase(
    number: 6,
    id: 'book-christmas-01-05',
    tier: 'easy',
    size: '5x5',
    sha256: 'a3c17289ea065f90d2e54590cb2e477d031bd7f85bd77f02c1a511a3b7175acb',
    text: '''
case book-christmas-01-05
title The Missing Candy Cane in the Snowy Yard
setting cabin
lost candy_cane
area A Kitchen
area B Snowy Yard
area C Bedroom
area D Pantry
kind j block kitchen worktop
kind c sit chair
kind n block snow pile
kind b sit bed
kind s block shelf
grid Cabin 5 5
D.. D.. D.. B.. Bn.
Aj1 Ds. Bn. B.. B..
Aj1 A.. A.. A.. A..
C.. C.. A.. A.. Ac.
C.. C.. Cb2 Cb2 C..
person M Mrs_Claus f
person N Noel m
person V Vixen f
person F Frosty m
silent ? Candy_cane m
barred animals V A C D off c b
barred outdoors F A C D
clue M is beside j
clue N is corner
clue V is beside n
clue F is col 5
extra N is in C
extra V is col 4
solution M=1:3:2 N=1:5:1 V=1:1:4 F=1:2:5 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 7,
    id: 'book-christmas-01-07',
    tier: 'easy',
    size: '6x6',
    sha256: '42b7656c8478f01c0e81f119c977513d00a66d1d8ce92ce723cb4ec68053ce17',
    text: '''
case book-christmas-01-07
title The Missing Stocking in the Snowy Yard
setting cabin
lost stocking
area A Parlour
area B Kitchen
area C Bedroom
area D Snowy Yard
area E Hall
kind a sit armchair
kind w block corner counter
kind b sit bed
kind r sit rug
kind g sit sleigh
kind 2 block clothes rack
grid Cabin 6 6
B.. B.. B.. Bw1 D.. Dg3
B.. B.. Bw1 Bw1 D.. Dg3
C.. C.. Cb2 B.. D.. D..
C.. C.. Cb2 A.. A.. Aa.
C.. C.. C.. E24 E.. E..
C.. C.. Cr. E24 E.. E..
person C Comet m
person B Blitzen m
person T Tinsel m
person G Ginger m
person M Mrs_Claus f
silent ? Stocking m
barred animals CB A B C E off a b g
clue C is row 1
clue B is in D
clue T is corner
clue G is in B
clue M is col 4
extra B is beside g
extra T is col 1
extra G is beside w
solution C=1:1:5 B=1:3:6 T=1:6:1 G=1:2:2 M=1:4:4 ?=1:5:3
''',
  ),
  FrozenBookCase(
    number: 8,
    id: 'book-christmas-01-08',
    tier: 'easy',
    size: '6x6',
    sha256: '6bbb6a8d59cb8ae636ef9f11f8cb0fc2687fe12335c8712fe8cf43ef66f645bf',
    text: '''
case book-christmas-01-08
title The Missing Wreath in the Bedroom
setting cabin
lost wreath
area A Pantry
area B Porch
area C Snowy Yard
area D Parlour
area E Bedroom
kind e block crate
kind 5 sit corner bench
kind n block snow pile
kind g sit sleigh
kind 6 block pine tree
kind i sit sofa
kind r sit rug
kind b sit bed
grid Cabin 6 6
C.. C.. A.. Ae. B.. B..
C.. C.. B.. B.. B.. B..
C6. C.. Bn. B51 Bn. B..
C.. Cg2 B.. B51 B51 B..
C.. Cg2 E.. E.. Di3 Di3
C.. C.. Eb4 Eb4 D.. Dr.
person C Comet m
person S Santa m
person N Noel m
person D Dasher m
person J Juniper f
silent ? Wreath m
barred animals CD A D E off 5 g i b
clue C is row 4
clue S is on i
clue N is beside e
clue D is beside 5
clue J is beside i
clue J is corner
extra C is in C
solution C=1:4:1 S=1:5:5 N=1:1:3 D=1:2:4 J=1:6:6 ?=1:3:2
''',
  ),
  FrozenBookCase(
    number: 9,
    id: 'book-christmas-01-09',
    tier: 'normal',
    size: '6x6',
    sha256: 'befb2d4277e4096b29c77c53b76776bb3014b3aee4f8aa0561a8f7ebe844680e',
    text: '''
case book-christmas-01-09
title The Missing Toy Train in the Parlour
setting cabin
lost toy_train
area A Porch
area B Bedroom
area C Parlour
area D Kitchen
area E Snowy Yard
kind n block snow pile
kind l block lantern
kind b sit bed
kind i sit sofa
kind a sit armchair
kind j block kitchen worktop
kind 7 sit sledge
grid Cabin 6 6
An. Al. A.. D.. D.. D..
A.. An. A.. D.. Dj3 Dj3
A.. A.. A.. C.. C.. C..
E7. E.. A.. C.. C.. C..
Bb1 B.. Ci2 C.. C.. C..
Bb1 B.. Ci2 Ca. C.. C..
person T Tinsel m
person J Juniper f
person P Pebble f
person F Frosty m
person B Blitzen m
silent ? Toy_train m
barred animals B B C D off b i a 7
barred outdoors F B C D
clue T is line row a
clue J is col 3
clue P is line col j
clue P is areacorner
clue F dir B 0 -1
clue B only beside n
extra T is beside a
extra J is in C
extra P is corner
extra F is line col b
extra B is line col n
solution T=1:6:5 J=1:5:3 P=1:1:6 F=1:4:1 B=1:3:2 ?=1:2:4
''',
  ),
  FrozenBookCase(
    number: 10,
    id: 'book-christmas-01-10',
    tier: 'normal',
    size: '6x6',
    sha256: 'f8c55813e6389a36d50403cc039d51daae494d6a6cb7c75c4fccd93fdd54aa97',
    text: '''
case book-christmas-01-10
title The Missing Toy Drum in the Porch
setting cabin
lost toy_drum
area A Parlour
area B Hall
area C Porch
area D Snowy Yard
area E Pantry
kind 3 block piano
kind f block fireplace
kind x block fir tree
kind c sit chair
kind m block hedge
kind 7 sit sledge
kind k block barrel
grid Cabin 6 6
D.. D.. Cc. C.. B.. B..
D.. D.. D.. C.. B.. B..
Dm2 D.. D.. B.. Bx. E..
Dm2 D.. A.. Af. A.. Ek.
D7. D.. A.. A.. A.. A..
A.. A.. A.. A.. A31 A31
person M Mrs_Claus f
person B Blitzen m
person P Pebble f
person S Santa m
person N Noel m
silent ? Toy_drum m
barred animals B A B E off c 7
clue M is in A
clue B is line col m
clue P is beside x
clue S only beside m
clue S offset M * -2
clue N with B
extra M is beside 3
extra M is border
extra B is areacorner
extra S is not border
extra N is line row x
solution M=1:6:4 B=1:1:1 P=1:2:5 S=1:4:2 N=1:3:3 ?=1:5:6
''',
  ),
  FrozenBookCase(
    number: 11,
    id: 'book-christmas-02-11',
    tier: 'tutorial',
    size: '4x4',
    sha256: '7267403e441ea7a880d7e17d5d18234402dbcd0152f11822faebbdb1bc3f5d69',
    text: '''
case book-christmas-02-11
title The Lost Present in the Break Room
setting workshop
lost present
area A Toy Bench
area B Break Room
area C Wrapping Room
kind w block workbench
kind a sit armchair
kind 6 block wrapping table
grid Workshop 4 4
A.. B.. B.. Ba.
A.. A.. A.. C..
A.. Aw. C.. C61
C.. C.. C.. C61
person S Santa m
person N Noel m
person G Ginger m
silent ? Present m
clue S is in A
clue N is col 4
clue G is beside a
extra S is beside w
solution S=1:3:1 N=1:2:4 G=1:1:3 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 12,
    id: 'book-christmas-02-12',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'a6afae008174a45fdfee6dcb432534d8c5d46d57d958059a76fbf93ed4e7483f',
    text: '''
case book-christmas-02-12
title The Lost Star in the Toy Bench
setting workshop
lost star
area A Loading Bay
area B Toy Bench
area C Mail Room
kind 0 sit wagon
kind w block workbench
kind 2 block postbox
grid Workshop 4 4
A01 C.. C2. C..
A01 C.. C.. B..
A.. A.. A.. Bw.
A.. B.. B.. B..
person F Frosty m
person S Santa m
person G Ginger m
silent ? Star m
barred outdoors F B C off 0
clue F is col 2
clue S is in C
clue G is in B
clue G is col 3
extra S is row 1
solution F=1:3:2 S=1:1:4 G=1:4:3 ?=1:2:1
''',
  ),
  FrozenBookCase(
    number: 13,
    id: 'book-christmas-02-13',
    tier: 'easy',
    size: '5x5',
    sha256: 'f99b3e29d09bfd31644fb8810d8f2f7733b9d150fd24a0a829bb1ce9c3925683',
    text: '''
case book-christmas-02-13
title The Lost Sleigh Bell in the Loading Bay
setting workshop
lost bell
area A Wrapping Room
area B Mail Room
area C Loading Bay
area D Toy Bench
kind 6 block wrapping table
kind 2 block postbox
kind 1 block service counter
kind q block crate
kind w block workbench
grid Workshop 5 5
Cq. Dw. D.. B.. B..
C.. D.. D.. B.. B..
A61 D.. D.. B12 B12
A61 A.. A.. B.. B2.
A.. A.. A.. B.. B..
person G Ginger m
person M Mrs_Claus f
person D Dasher m
person S Santa m
silent ? Bell m
barred animals D A B D
clue G is in D
clue M is beside w
clue D is beside q
clue S is corner
extra G is col 2
extra S is in B
solution G=1:3:2 M=1:1:3 D=1:2:1 S=1:5:5 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 14,
    id: 'book-christmas-02-14',
    tier: 'easy',
    size: '5x5',
    sha256: '1166b8c218f113be3e364dc068d5eae9aff697ed82e9f05322eab0d50a02962f',
    text: '''
case book-christmas-02-14
title The Lost Mitten in the Loading Bay
setting workshop
lost mitten
area A Loading Bay
area B Toy Bench
area C Mail Room
area D Wrapping Room
kind q block crate
kind w block workbench
kind 2 block postbox
kind c sit chair
kind 6 block wrapping table
grid Workshop 5 5
Bw. B.. B.. A.. A..
C.. Cc. C.. C2. A..
Cc. C.. C.. A.. A..
C.. C.. C.. D.. Aq.
C.. C.. D.. D61 D61
person V Vixen f
person N Noel m
person T Tinsel m
person C Comet m
silent ? Mitten m
barred animals VC B C D off c
clue V is in A
clue N is beside 6
clue T is row 2
clue T is beside c
clue C is beside q
extra V is col 4
solution V=1:1:4 N=1:5:3 T=1:2:1 C=1:3:5 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 15,
    id: 'book-christmas-02-15',
    tier: 'easy',
    size: '5x5',
    sha256: '1474856683efb65886484430d0b9c85a0bf6b34b318683d870238f57227455f3',
    text: '''
case book-christmas-02-15
title The Lost Candy Cane in the Store Room
setting workshop
lost candy_cane
area A Store Room
area B Wrapping Room
area C Break Room
area D Paint Room
kind k block sack
kind 6 block wrapping table
kind e sit sofa
kind r sit rug
kind j block paint pot
grid Workshop 5 5
C.. Cr. Ce2 A.. Ak.
C.. C.. Ce2 Ak. A..
Dj. B.. B.. A.. A..
D.. B.. B.. B.. B..
Dj. D.. D.. B61 B61
person P Pebble f
person G Ginger m
person M Mrs_Claus f
person N Noel m
silent ? Candy_cane m
clue P is col 1
clue G is on e
clue M is in A
clue N is beside k
clue N is col 5
extra M is col 4
solution P=1:4:1 G=1:1:3 M=1:3:4 N=1:2:5 ?=1:5:2
''',
  ),
  FrozenBookCase(
    number: 16,
    id: 'book-christmas-02-16',
    tier: 'easy',
    size: '6x6',
    sha256: 'aa4e2d1e9615ee32c39be934bc17b7a2f15ee3889ecfc89fcff4dbb9b76c9e34',
    text: '''
case book-christmas-02-16
title The Lost Snow Globe in the Store Room
setting workshop
lost snow_globe
area A Store Room
area B Loading Bay
area C Wrapping Room
area D Paint Room
area E Break Room
kind q block crate
kind 6 block wrapping table
kind j block paint pot
kind o sit corner bench
kind x block fir tree
grid Workshop 6 6
D.. D.. Bq. B.. D.. D..
D.. D.. B.. D.. Do2 Do2
D.. Dj. D.. D.. D.. Do2
Aq. E.. E.. E.. E.. C..
A.. E.. E.. E.. C.. C..
A.. Ex. E.. C.. C61 C61
person T Tinsel m
person M Mrs_Claus f
person B Blitzen m
person S Santa m
person D Dasher m
silent ? Snow_globe m
barred animals BD A C D E off o
clue T is beside x
clue M is col 1
clue B is in B
clue S is on o
clue D is col 4
extra M is in A
extra S is col 6
solution T=1:5:2 M=1:6:1 B=1:2:3 S=1:3:6 D=1:1:4 ?=1:4:5
''',
  ),
  FrozenBookCase(
    number: 17,
    id: 'book-christmas-02-17',
    tier: 'easy',
    size: '6x6',
    sha256: '55b017c305ab2fcbf57af640475ec7f986eaa8aa59f1c430ae12a10af88632be',
    text: '''
case book-christmas-02-17
title The Lost Stocking in the Store Room
setting workshop
lost stocking
area A Loading Bay
area B Toy Bench
area C Store Room
area D Paint Room
area E Mail Room
kind q block crate
kind w block workbench
kind y block ladder
kind j block paint pot
kind u sit stool
kind 2 block postbox
kind d block desk
kind c sit chair
grid Workshop 6 6
D.. Dj. Dj. D.. Bw. B..
D.. D.. Du. D.. D.. Aq.
C.. Cy1 C.. D.. E.. A..
C.. Cy1 E.. E.. E2. E..
C.. Cy1 Ec. E.. E.. Ec.
C.. C.. Ed. E.. E.. Ed.
person T Tinsel m
person N Noel m
person C Comet m
person P Pebble f
person G Ginger m
silent ? Stocking m
barred animals C B C D E off u c
clue T is in C
clue N is row 5
clue N is beside y
clue C is in A
clue P is col 5
clue G is beside c
extra T is row 6
extra G is row 4
solution T=1:6:2 N=1:5:1 C=1:3:6 P=1:2:5 G=1:4:3 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 18,
    id: 'book-christmas-02-18',
    tier: 'easy',
    size: '6x6',
    sha256: '7c8f4b1e8f17e21602eba848b9d9767f202f1cdd8a63da2d920975cb94991569',
    text: '''
case book-christmas-02-18
title The Lost Wreath in the Toy Bench
setting workshop
lost wreath
area A Store Room
area B Mail Room
area C Wrapping Room
area D Paint Room
area E Toy Bench
kind s block shelf
kind 2 block postbox
kind 6 block wrapping table
kind r sit rug
kind j block paint pot
kind w block workbench
grid Workshop 6 6
A.. A.. As. B.. B.. C..
A.. B2. B.. B.. B.. C..
E.. E.. E.. C.. C61 C..
E.. E.. Ew. C.. C61 Dj.
C.. C.. C.. C.. Cr. D..
C.. C.. C.. C62 C62 D..
person G Ginger m
person N Noel m
person S Santa m
person M Mrs_Claus f
person J Juniper f
silent ? Wreath m
clue G is beside w
clue N is in D
clue S is on r
clue M is beside 2
clue J is corner
extra J is col 1
solution G=1:4:2 N=1:6:6 S=1:5:5 M=1:2:3 J=1:1:1 ?=1:3:4
''',
  ),
  FrozenBookCase(
    number: 19,
    id: 'book-christmas-02-19',
    tier: 'normal',
    size: '6x6',
    sha256: 'a57a6e3be82bdb3e461be1adf1581a5094030366b7923935e06eabb70f9250ae',
    text: '''
case book-christmas-02-19
title The Lost Toy Train in the Loading Bay
setting workshop
lost toy_train
area A Loading Bay
area B Break Room
area C Wrapping Room
area D Store Room
area E Paint Room
kind 0 sit wagon
kind z block pool table
kind 6 block wrapping table
kind s block shelf
kind j block paint pot
grid Workshop 6 6
C.. C.. E.. E.. E.. E..
C.. C.. C.. C.. E.. Ej.
A.. C.. C.. C63 E.. E..
A.. D.. D.. C63 B.. E..
A01 D.. D.. Bz2 B.. E..
A01 A.. Ds. Bz2 B.. Ej.
person G Ginger m
person C Comet m
person T Tinsel m
person N Noel m
person P Pebble f
silent ? Toy_train m
barred animals C B C D E off 0
clue G offset T * 1
clue C is row 3
clue T dir G 1 -1
clue T is line col z
clue N is beside s
clue P is not in E
extra G is in E
extra G is col 5
extra P is line row j
extra P is in A
solution G=1:1:5 C=1:3:1 T=1:2:4 N=1:5:3 P=1:6:2 ?=1:4:6
''',
  ),
  FrozenBookCase(
    number: 20,
    id: 'book-christmas-02-20',
    tier: 'normal',
    size: '6x6',
    sha256: '6d1cfcefb292f21cd82af58ac5e7227a42f27a75772496b7ed21236df9b4420a',
    text: '''
case book-christmas-02-20
title The Lost Toy Drum in the Store Room
setting workshop
lost toy_drum
area A Toy Bench
area B Mail Room
area C Store Room
area D Break Room
area E Wrapping Room
kind w block workbench
kind 2 block postbox
kind m block wardrobe
kind q block crate
kind l block long table
kind c sit chair
kind 6 block wrapping table
grid Workshop 6 6
B.. B.. B.. B.. B.. B..
B.. D.. D.. Dl2 Dl2 B2.
Aw. A.. A.. Dc. D.. D..
A.. A.. C.. C.. Cq. C..
E.. E.. E63 C.. C.. C..
E.. E.. E63 Cm1 Cm1 C..
open Workshop 4 2 E door
person N Noel m
person J Juniper f
person T Tinsel m
person M Mrs_Claus f
person P Pebble f
silent ? Toy_drum m
clue N is line row 6
clue J only beside m
clue T dir J -1 -1
clue T is beside c
clue M is in B
clue P is front door
clue P is col 2
extra N is in E
extra N is row 5
extra M is line col l
solution N=1:5:1 J=1:6:6 T=1:3:5 M=1:1:4 P=1:4:2 ?=1:2:3
''',
  ),
  FrozenBookCase(
    number: 21,
    id: 'book-christmas-03-21',
    tier: 'easy',
    size: '5x5',
    sha256: '400b169a7996c22b218fba4c59d8aa937194ecfda0d4acff07e008e66db83f2c',
    text: '''
case book-christmas-03-21
title The Hidden Present in the Tack Room
setting stable
lost present
area A Sleigh Shed
area B Tack Room
area C Hay Loft
area D Frozen Pond
kind g sit sleigh
kind u sit stool
kind 0 block saddle rack
kind h sit hay bale
kind i block ice hole
grid Stable 5 5
Di. D.. D.. A.. Au.
C.. C.. D.. A.. A..
Ch. C.. D.. A.. A..
C.. C.. A.. Ag1 A..
B.. B0. B.. Ag1 A..
person T Tinsel m
person D Dasher m
person J Juniper f
person V Vixen f
silent ? Present m
barred animals DV off g u
clue T is on g
clue D is row 1
clue J is in C
clue J is row 2
clue V is beside 0
clue V is corner
extra D is in D
solution T=1:4:4 D=1:1:3 J=1:2:2 V=1:5:1 ?=1:3:5
''',
  ),
  FrozenBookCase(
    number: 22,
    id: 'book-christmas-03-22',
    tier: 'easy',
    size: '5x5',
    sha256: 'ec746c1cd6834ecd223e741051600dfa2cc552cf26ae2c6160e480f1eb13524c',
    text: '''
case book-christmas-03-22
title The Hidden Star in the Paddock
setting stable
lost star
area A Paddock
area B Stalls
area C Frozen Pond
area D Pine Wood
kind f block fence
kind t block trough
kind i block ice hole
kind e block pine tree
grid Stable 5 5
A.. Af1 Af1 Af1 C..
A.. A.. A.. A.. Ci.
B.. B.. A.. A.. A..
D.. Bt2 Bt2 De. D..
D.. D.. De. D.. D..
person C Comet m
person D Dasher m
person G Ginger m
person P Pebble f
silent ? Star m
clue C is beside e
clue D is in A
clue G is col 4
clue G is beside f
clue P is beside i
extra C is row 5
extra D is col 3
solution C=1:5:2 D=1:3:3 G=1:2:4 P=1:1:5 ?=1:4:1
''',
  ),
  FrozenBookCase(
    number: 23,
    id: 'book-christmas-03-23',
    tier: 'easy',
    size: '6x6',
    sha256: '13bdc7cee251eac4be2d996085be6a60baca2b1862134554d83690262bfa0d1a',
    text: '''
case book-christmas-03-23
title The Hidden Sleigh Bell in the Sleigh Shed
setting stable
lost bell
area A Stalls
area B Tack Room
area C Frozen Pond
area D Sleigh Shed
area E Hay Loft
kind t block trough
kind 0 block saddle rack
kind x block reeds
kind i block ice hole
kind g sit sleigh
kind h sit hay bale
grid Stable 6 6
E.. E.. D.. D.. Dg3 D..
E.. Eh. C.. D.. Dg3 D..
A.. C.. C.. D.. B.. D..
At1 C.. Cx2 B.. B0. B..
At1 Cx2 Cx2 C.. C.. C..
A.. C.. C.. Ci. C.. C..
person F Frosty m
person V Vixen f
person C Comet m
person S Santa m
person J Juniper f
silent ? Bell m
barred animals VC off g
barred outdoors F A B D E off g
clue F is row 2
clue V is beside h
clue C is beside t
clue S is in B
clue J is col 4
clue J is in D
extra S is row 4
solution F=1:2:3 V=1:1:2 C=1:6:1 S=1:4:6 J=1:3:4 ?=1:5:5
''',
  ),
  FrozenBookCase(
    number: 24,
    id: 'book-christmas-03-24',
    tier: 'easy',
    size: '6x6',
    sha256: 'a77a4b64cc8bbd9b208e1f74b35e129cf5b598f0cfcf8a38461b469163b05826',
    text: '''
case book-christmas-03-24
title The Hidden Mitten in the Hay Loft
setting stable
lost mitten
area A Sleigh Shed
area B Tack Room
area C Stalls
area D Frozen Pond
area E Hay Loft
kind g sit sleigh
kind q block crate
kind 0 block saddle rack
kind h sit hay bale
kind x block reeds
kind i block ice hole
grid Stable 6 6
D.. D.. Dx2 A.. A.. A..
D.. Dx2 Dx2 A.. A.. A..
D.. D.. Ch. Ag1 Ag1 Aq.
Di. D.. C.. Eh. E.. Eh.
D.. D.. B0. E.. E.. E..
D.. D.. B.. B.. B.. B..
person D Dasher m
person M Mrs_Claus f
person T Tinsel m
person B Blitzen m
person S Santa m
silent ? Mitten m
barred animals DB off g
clue D is beside i
clue M is beside x
clue T is col 4
clue T is on g
clue B is beside h
clue B is col 6
clue S is col 3
solution D=1:4:2 M=1:2:1 T=1:3:4 B=1:5:6 S=1:6:3 ?=1:1:5
''',
  ),
  FrozenBookCase(
    number: 25,
    id: 'book-christmas-03-25',
    tier: 'easy',
    size: '6x6',
    sha256: '66452a786f66fac55b2bde75c5b14de5b13a15e2dfdf18cac9707e8b9a3be65e',
    text: '''
case book-christmas-03-25
title The Hidden Candy Cane in the Paddock
setting stable
lost candy_cane
area A Frozen Pond
area B Stalls
area C Sleigh Shed
area D Hay Loft
area E Paddock
kind x block reeds
kind t block trough
kind g sit sleigh
kind h sit hay bale
kind f block fence
grid Stable 6 6
D.. Dh. Ax1 A.. A.. A..
D.. Dh. Ax1 Ax1 A.. A..
C.. D.. E.. A.. A.. A..
Cg3 Cg3 E.. E.. Bt2 Bt2
C.. E.. Ef4 Ef4 Ef4 B..
C.. E.. E.. E.. B.. B..
person C Comet m
person S Santa m
person T Tinsel m
person F Frosty m
person B Blitzen m
silent ? Candy_cane m
barred animals CB off g
barred outdoors F B C D off g
clue C is beside t
clue S is corner
clue T is in B
clue F is beside x
clue B is row 4
extra S is col 1
extra T is row 6
extra F is col 4
solution C=1:5:6 S=1:1:1 T=1:6:5 F=1:3:4 B=1:4:3 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 26,
    id: 'book-christmas-03-26',
    tier: 'easy',
    size: '6x6',
    sha256: 'c6802fa3d8ad5d80ad46b7b274e9690dd51c21b665bff09ce1fb173a7032ea40',
    text: '''
case book-christmas-03-26
title The Hidden Snow Globe in the Hay Loft
setting stable
lost snow_globe
area A Frozen Pond
area B Tack Room
area C Pine Wood
area D Hay Loft
area E Paddock
kind x block reeds
kind n block snow pile
kind 0 block saddle rack
kind e block pine tree
kind h sit hay bale
kind t block trough
kind l block lantern
grid Stable 6 6
E.. E.. A.. Ax1 A.. An.
E.. El. A.. Ax1 Ax1 A..
Et2 Ce. C.. A.. A.. A..
Et2 E.. E.. A.. A.. A..
E.. E.. E.. D.. Dh. D..
El. E.. B.. B.. B.. B0.
person F Frosty m
person N Noel m
person G Ginger m
person S Santa m
person T Tinsel m
silent ? Snow_globe m
barred outdoors F B D
clue F is row 3
clue F is beside x
clue N is in B
clue G is on h
clue S is beside t
clue T is corner
solution F=1:3:4 N=1:6:3 G=1:5:5 S=1:4:2 T=1:1:1 ?=1:2:6
''',
  ),
  FrozenBookCase(
    number: 27,
    id: 'book-christmas-03-27',
    tier: 'normal',
    size: '6x6',
    sha256: '8746cdd36ca6c62cb5ea2c5a9762fb45ece07a98f1eca91e6434144615364ee1',
    text: '''
case book-christmas-03-27
title The Hidden Stocking in the Stalls
setting stable
lost stocking
area A Stalls
area B Tack Room
area C Frozen Pond
area D Hay Loft
area E Sleigh Shed
kind t block trough
kind q block crate
kind 0 block saddle rack
kind i block ice hole
kind h sit hay bale
kind g sit sleigh
kind k block sack
grid Stable 6 6
Ci. C.. C.. C.. D.. D..
E.. E.. E.. E.. D.. D..
E.. Eg2 Eg2 E.. E.. Dh.
A.. A.. A.. Aq. Ek. D..
A.. A.. A.. B.. B0. B..
At1 At1 A.. B.. B.. B0.
open Stable 1 4 E door
open Stable 4 4 S door
open Stable 5 6 N door
person N Noel m
person P Pebble f
person C Comet m
person V Vixen f
person F Frosty m
silent ? Stocking m
barred animals CV off g
barred outdoors F A B D E off g
clue N is not in A
clue P is col 2
clue C is front door
clue V is on h
clue F dir N 0 1
extra N is col 1
extra P is in A
extra C is line row 0
extra F is line col g
solution N=1:2:1 P=1:4:2 C=1:5:4 V=1:3:6 F=1:1:3 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 28,
    id: 'book-christmas-03-28',
    tier: 'normal',
    size: '6x6',
    sha256: '52342dcfeeb705bb11b7dc495d7a4d851fb4c80d6ae8c1ed0c7a4669ae09b2b0',
    text: '''
case book-christmas-03-28
title The Hidden Wreath in the Pine Wood
setting stable
lost wreath
area A Hay Loft
area B Stalls
area C Sleigh Shed
area D Pine Wood
area E Paddock
kind h sit hay bale
kind t block trough
kind g sit sleigh
kind k block sack
kind e block pine tree
grid Stable 6 6
Ck. Ck. C.. D.. Dg3 Dg3
C.. C.. Et4 Et4 D.. D..
C.. C.. B.. E.. D.. D..
C.. Cg2 B.. E.. E.. De.
C.. Cg2 B.. E.. E.. A..
C.. C.. Bt1 Bt1 A.. Ah.
open Stable 5 3 E door
open Stable 5 6 N door
open Stable 6 5 W door
person D Dasher m
person J Juniper f
person T Tinsel m
person V Vixen f
person C Comet m
silent ? Wreath m
barred animals DVC off g
clue D is beside e
clue J only on g
clue T is not in E
clue T alone
clue V is front door
clue C is corner
extra J is in D
extra T is line row e
extra V is line col t
solution D=1:3:6 J=1:1:5 T=1:4:3 V=1:5:4 C=1:6:1 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 29,
    id: 'book-christmas-03-29',
    tier: 'normal',
    size: '7x7',
    sha256: '66872e1557c5e0653dc15340d7a326e6cc64bcf3bf0ebbfbfe13d598a1288c2b',
    text: '''
case book-christmas-03-29
title The Hidden Toy Train in the Paddock
setting stable
lost toy_train
area A Frozen Pond
area B Sleigh Shed
area C Pine Wood
area D Stalls
area E Tack Room
area F Paddock
kind i block ice hole
kind c block snow bank
kind g sit sleigh
kind u sit stool
kind e block pine tree
kind h sit hay bale
kind 0 block saddle rack
kind t block trough
grid Stable 7 7
Ce. C.. C.. C.. C.. D.. D..
B.. B.. Ce. C.. C.. Dh. Dh.
Bu. B.. B.. A.. A.. D.. D..
Bg2 B.. A.. Ai. A.. D.. F..
Bg2 B.. Ai. Ac1 A.. A.. Ft3
B.. B.. E0. Ac1 A.. A.. Ft3
B.. B.. E.. A.. A.. F.. F..
person F Frosty m
person B Blitzen m
person S Santa m
person P Pebble f
person J Juniper f
person N Noel m
silent ? Toy_train m
barred animals B off g u
barred outdoors F B D E off g
clue F is areacorner
clue B is beside t
clue S offset F 1 *
clue S is col 4
clue P is beside u
clue J with P
clue N is line row h
extra F is line row t
extra S is in A
extra J is on g
extra N is in C
solution F=1:6:6 B=1:4:7 S=1:7:4 P=1:3:2 J=1:5:1 N=1:2:5 ?=1:1:3
''',
  ),
  FrozenBookCase(
    number: 30,
    id: 'book-christmas-03-30',
    tier: 'normal',
    size: '7x7',
    sha256: '0920b8db491b1bba4f488196eba83aa5a68ff988518cea1678f658abad77f8ba',
    text: '''
case book-christmas-03-30
title The Hidden Toy Drum in the Pine Wood
setting stable
lost toy_drum
area A Paddock
area B Pine Wood
area C Sleigh Shed
area D Tack Room
area E Stalls
area F Hay Loft
kind t block trough
kind e block pine tree
kind n block snow pile
kind g sit sleigh
kind 0 block saddle rack
kind h sit hay bale
kind z block feed bin
grid Stable 7 7
A.. At1 E.. E.. E.. Eh. F..
A.. At1 E.. E.. E.. F.. F..
B.. A.. E.. Eh. D.. Fz3 Fz3
B.. Bn. Be. Be. D.. D0. Fh.
C.. C.. B.. B.. D.. F.. F..
Cg2 Cg2 B.. B.. F.. F.. F..
C.. C.. B.. Bn. F.. F.. Fh.
open Stable 1 6 N window
open Stable 6 7 E window
open Stable 5 1 W window
person F Frosty m
person N Noel m
person C Comet m
person D Dasher m
person J Juniper f
person S Santa m
silent ? Toy_drum m
barred animals CD off g
barred outdoors F C D E F off g
clue F offset D * -3
clue N is front window
clue C offset D * -2
clue D is not in E
clue J is beside z
clue S is line row z
clue S with C
extra F is line row g
extra N is areacorner
extra C is line row t
extra C is line row h
extra D is col 7
extra J is line col h
extra S is in E
solution F=1:6:4 N=1:5:1 C=1:1:5 D=1:4:7 J=1:2:6 S=1:3:3 ?=1:7:2
''',
  ),
  FrozenBookCase(
    number: 31,
    id: 'book-christmas-04-36',
    tier: 'easy',
    size: '6x6',
    sha256: '1b789a203947f0c70e34a09b7947e6f67f5436aee05ce0b67038bbd41a4048d7',
    text: '''
case book-christmas-04-36
title The Secret Snow Globe in the Bakery
setting village
lost snow_globe
area A Post Office
area B Snowy Lane
area C Inn
area D Ice Rink
area E Bakery
kind e block postbox
kind 5 block service counter
kind n block snow pile
kind h block long table
kind 9 block ice sculpture
kind u block counter
grid Village 6 6
B.. C.. Ch2 B.. B.. E..
B.. C.. Ch2 B.. E.. Eu4
B.. B.. B.. Bn. B.. Eu4
D.. D.. B.. Ae. B.. Bn.
D93 D.. A.. A.. A.. A..
D93 A51 A51 A.. A.. A..
person N Noel m
person D Dasher m
person S Santa m
person G Ginger m
person J Juniper f
silent ? Snow_globe m
barred animals D A C E
clue N is row 1
clue N is beside u
clue D is col 3
clue S is beside e
clue G is beside h
clue J is in D
extra J is beside 9
solution N=1:1:6 D=1:3:3 S=1:5:4 G=1:2:2 J=1:4:1 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 32,
    id: 'book-christmas-04-31',
    tier: 'easy',
    size: '6x6',
    sha256: '1d592c8a91c249860731c6566787ce168d7de857ebef0e7166b738d4dae2b3ce',
    text: '''
case book-christmas-04-31
title The Secret Present in the Snowy Lane
setting village
lost present
area A Inn
area B Ice Rink
area C Square
area D Snowy Lane
area E Bakery
kind 1 block piano
kind a sit armchair
kind j sit sledge
kind x block fir tree
kind 7 block pine tree
kind z block pastry case
kind s block bread rack
grid Village 6 6
E.. E.. E.. E.. B.. B..
E.. E.. Es. E.. B.. B..
D.. Es. E.. A.. A.. Bj.
D.. Ez2 A.. A.. A.. C..
D.. Ez2 A.. A.. C.. C..
D7. Aa. A11 A11 Cx. C..
person P Pebble f
person B Blitzen m
person C Comet m
person N Noel m
person F Frosty m
silent ? Present m
barred animals BC A E off a j
barred outdoors F A E
clue P is beside 1
clue B is row 5
clue C is beside j
clue N is row 1
clue N is beside s
clue F is row 4
extra B is in C
solution P=1:6:2 B=1:5:5 C=1:2:6 N=1:1:3 F=1:4:1 ?=1:3:4
''',
  ),
  FrozenBookCase(
    number: 33,
    id: 'book-christmas-04-32',
    tier: 'easy',
    size: '6x6',
    sha256: '7b4636cf4fb4d59888d8d28f5e2945cabf67d798c132d4560b0988716a614bf3',
    text: '''
case book-christmas-04-32
title The Secret Star in the Square
setting village
lost star
area A Square
area B Snowy Lane
area C Ice Rink
area D Bakery
area E Inn
kind l block lantern
kind 9 block ice sculpture
kind n block snow pile
kind o block bread oven
kind h block long table
kind a sit armchair
grid Village 6 6
C.. C.. C91 C91 E.. E..
C.. E.. E.. E.. Ea. Eh2
C.. C.. E.. E.. E.. Eh2
Cn. C.. E.. E.. E.. Ea.
C.. C.. Al. B.. D.. Do.
C.. C.. A.. B.. B.. Bl.
person B Blitzen m
person P Pebble f
person G Ginger m
person F Frosty m
person N Noel m
silent ? Star m
barred animals B D E off a
barred outdoors F D E
clue B is row 2
clue P is on a
clue G is in B
clue F is col 3
clue N is beside 9
extra G is col 4
solution B=1:2:1 P=1:4:6 G=1:5:4 F=1:6:3 N=1:1:2 ?=1:3:5
''',
  ),
  FrozenBookCase(
    number: 34,
    id: 'book-christmas-04-33',
    tier: 'easy',
    size: '6x6',
    sha256: '84a33502331a93ba15d450fa902d6aaaf8cd9e5369f36478ddd56f7fad20dced',
    text: '''
case book-christmas-04-33
title The Secret Sleigh Bell in the Bakery
setting village
lost bell
area A Post Office
area B Bakery
area C Square
area D Market
area E Ice Rink
kind e block postbox
kind 3 sit mail sacks
kind u block counter
kind i block hedge
kind y block stall
kind 2 sit toboggan
grid Village 6 6
A.. A.. D.. D.. Dy. D..
A.. A.. Dy. D.. C.. C..
A31 A31 A.. A.. Ci3 Ci3
A.. A.. B.. B.. B.. B..
A.. A.. B.. B.. Bu2 Bu2
Ae. E.. E.. E.. E24 E24
person S Santa m
person G Ginger m
person B Blitzen m
person N Noel m
person T Tinsel m
silent ? Bell m
barred animals B A B off 3 2
clue S is beside u
clue G is on 3
clue G is col 1
clue B is in C
clue N is in E
clue N is col 3
clue T is corner
extra T is col 6
solution S=1:5:4 G=1:3:1 B=1:2:5 N=1:6:3 T=1:1:6 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 35,
    id: 'book-christmas-04-34',
    tier: 'easy',
    size: '6x6',
    sha256: '3fbeffcff253c392403971a41433e78899ca3edcbf071499071b4eb79c294693',
    text: '''
case book-christmas-04-34
title The Secret Mitten in the Post Office
setting village
lost mitten
area A Post Office
area B Market
area C Snowy Lane
area D Ice Rink
area E Square
kind e block postbox
kind y block stall
kind 4 sit wagon
kind 0 block log pile
kind n block snow pile
kind x block fir tree
grid Village 6 6
E.. Ex. E.. C.. C.. Ae.
E.. E.. E.. C.. C.. A..
E.. D.. Dn. B.. C.. C..
B.. B.. B.. B.. C02 C..
B.. By. B41 B.. C02 C..
B.. B.. B41 B.. C02 C..
person P Pebble f
person J Juniper f
person B Blitzen m
person S Santa m
person C Comet m
silent ? Mitten m
barred animals BC A off 4
clue P is in E
clue J is in C
clue B is row 6
clue B is beside 0
clue S is beside x
clue S is row 1
clue C is row 5
clue C is beside y
extra P is row 2
extra J is row 3
solution P=1:2:2 J=1:3:5 B=1:6:6 S=1:1:3 C=1:5:1 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 36,
    id: 'book-christmas-04-35',
    tier: 'easy',
    size: '6x6',
    sha256: 'c2439df726dbdd0e5236055b914dac9b76e29683dc915a743708cb28c1bfad4a',
    text: '''
case book-christmas-04-35
title The Secret Candy Cane in the Market
setting village
lost candy_cane
area A Bakery
area B Market
area C Snowy Lane
area D Post Office
area E Inn
kind o block bread oven
kind y block stall
kind j sit sledge
kind e block postbox
kind 3 sit mail sacks
kind f block fireplace
kind k block bar counter
grid Village 6 6
E.. Ek2 Ek2 D.. D.. D..
E.. E.. E.. D.. De. D..
E.. E.. D.. D.. D31 C..
E.. Ef. D.. D.. D31 Cj.
B.. By. B.. A.. Ao. C..
B.. By. B.. B.. B.. B..
person P Pebble f
person G Ginger m
person V Vixen f
person T Tinsel m
person J Juniper f
silent ? Candy_cane m
barred animals V A D E off j 3
clue P is in E
clue G is beside 3
clue V is col 5
clue T is beside f
clue T is row 4
clue J is in B
extra P is row 2
extra P is beside k
extra J is col 3
solution P=1:2:2 G=1:3:4 V=1:6:5 T=1:4:1 J=1:5:3 ?=1:1:6
''',
  ),
  FrozenBookCase(
    number: 37,
    id: 'book-christmas-04-37',
    tier: 'normal',
    size: '6x6',
    sha256: 'ee013800acc44e09b87fd716b7d24dccf0cb456c5f7f58814c68142f7536f5e3',
    text: '''
case book-christmas-04-37
title The Secret Stocking in the Ice Rink
setting village
lost stocking
area A Market
area B Snowy Lane
area C Ice Rink
area D Post Office
area E Inn
kind y block stall
kind q block crate
kind 7 block pine tree
kind 8 block snow bank
kind e block postbox
kind 3 sit mail sacks
kind 1 block piano
grid Village 6 6
D.. D.. C81 E.. E.. E..
D.. D32 C81 E.. E.. E13
D.. D32 C.. C.. E.. E13
D.. D.. A.. A.. E.. A..
De. D.. A.. Ay. A.. A..
B7. B.. Aq. A.. Ay. A..
open Village 2 3 E door
open Village 3 3 W door
open Village 5 3 W door
open Village 4 4 E door
open Village 6 1 N door
person P Pebble f
person N Noel m
person T Tinsel m
person F Frosty m
person B Blitzen m
silent ? Stocking m
barred animals B D E off 3
barred outdoors F D E
clue P is line col 3
clue N with P
clue N is beside 3
clue T alone
clue F is front door
clue B only beside 8
extra P is line row y
extra N is line row 3
extra T is in E
extra T is line row 8
extra F is line col y
solution P=1:5:2 N=1:2:1 T=1:1:5 F=1:4:4 B=1:3:3 ?=1:6:6
''',
  ),
  FrozenBookCase(
    number: 38,
    id: 'book-christmas-04-38',
    tier: 'normal',
    size: '6x6',
    sha256: '33b43b74b58544cf1024b7b663eed9b020e879aeaf4a4337b9a4ce5d35b578c4',
    text: '''
case book-christmas-04-38
title The Secret Wreath in the Market
setting village
lost wreath
area A Ice Rink
area B Snowy Lane
area C Market
area D Post Office
area E Square
kind 2 sit toboggan
kind n block snow pile
kind j sit sledge
kind y block stall
kind h block long table
kind e block postbox
kind d block desk
kind l block lantern
grid Village 6 6
E.. D.. D.. Dd. D.. D..
El. D.. D.. D.. Bj. B..
A.. A.. D.. Dd. De. B..
A.. A.. A.. C.. C.. C..
A.. A21 An. C.. C.. Cy.
A.. A21 A.. A.. Ch2 Ch2
person C Comet m
person T Tinsel m
person F Frosty m
person S Santa m
person N Noel m
silent ? Wreath m
barred animals C D off 2 j
barred outdoors F D off 2
clue C is line col h
clue T is row 1
clue F is line row n
clue S is line col y
clue N only beside n
clue N with F
extra C is line col j
extra T is in D
extra T is areacorner
extra F is in A
extra S is line row d
extra N is line col n
solution C=1:4:5 T=1:1:2 F=1:5:1 S=1:3:6 N=1:6:3 ?=1:2:4
''',
  ),
  FrozenBookCase(
    number: 39,
    id: 'book-christmas-04-39',
    tier: 'normal',
    size: '7x7',
    sha256: '98ff27bd93a6b21c7851afec78d72fa2a3d9c963adbfd8c7da93e52972baa4ea',
    text: '''
case book-christmas-04-39
title The Secret Toy Train in the Post Office
setting village
lost toy_train
area A Inn
area B Bakery
area C Post Office
area D Market
area E Square
area F Snowy Lane
kind a sit armchair
kind u block counter
kind e block postbox
kind y block stall
kind w sit long bench
kind x block fir tree
kind m sit bench
kind p block fence
grid Village 7 7
B.. B.. A.. Aa. A.. D.. D..
Bu1 Bu1 B.. Dw2 Dw2 Dw2 D..
C.. B.. B.. D.. D.. E.. E..
C.. F.. D.. Dy. D.. E.. Em.
Ce. F.. D.. D.. D.. E.. Em.
C.. Fp3 Fp3 Fp3 E.. E.. E..
C.. C.. F.. F.. F.. E.. Ex.
person M Mrs_Claus f
person V Vixen f
person F Frosty m
person B Blitzen m
person G Ginger m
person P Pebble f
silent ? Toy_train m
barred animals VB A B C off a w m
barred outdoors F A B C
clue M offset F 1 *
clue M is col 2
clue V offset B -2 *
clue F is col 5
clue B is line row y
clue G is in C
clue P only beside a
extra M is border
extra V is beside w
extra F is areacorner
extra F is not border
extra B is line col w
extra G is line col e
solution M=1:7:2 V=1:2:7 F=1:6:5 B=1:4:6 G=1:3:1 P=1:1:3 ?=1:5:4
''',
  ),
  FrozenBookCase(
    number: 40,
    id: 'book-christmas-04-40',
    tier: 'hard',
    size: '7x7',
    sha256: '3fd5eb60d9b81df16886949976dafc6a92679dd9285ed60eb146cec8e642bc99',
    text: '''
case book-christmas-04-40
title The Secret Toy Drum in the Post Office
setting village
lost toy_drum
area A Post Office
area B Market
area C Bakery
area D Snowy Lane
area E Ice Rink
area F Inn
kind e block postbox
kind d block desk
kind y block stall
kind o block bread oven
kind l block lantern
kind 8 block snow bank
kind n block snow pile
kind j sit sledge
kind k block bar counter
kind a sit armchair
grid Village 7 7
E.. E.. Fa. F.. F.. F.. F..
En. E.. E.. Ej. C.. F.. F..
En. E.. E.. E.. Co. F.. F..
E81 E81 E.. E.. C.. F.. Fa.
A.. By. B.. C.. C.. F.. Fk2
A.. Ad. A.. A.. A.. F.. Fk2
Ad. A.. A.. A.. Ae. Dl. D..
person F Frosty m
person C Comet m
person J Juniper f
person G Ginger m
person V Vixen f
person T Tinsel m
silent ? Toy_drum m
barred animals CV A C F off j a
barred outdoors F A C F
clue F is beside j
clue C is line col d
clue J is in A|E
clue J with G
clue J is line col j
clue G is not on j
clue V is in D
clue T is col 5
extra C is line row n
extra G is in A|C
extra G is in A|B
extra T is line row a
solution F=1:2:3 C=1:3:2 J=1:6:4 G=1:5:1 V=1:7:7 T=1:1:5 ?=1:4:6
''',
  ),
  FrozenBookCase(
    number: 41,
    id: 'book-christmas-05-41',
    tier: 'easy',
    size: '6x6',
    sha256: '517c49d760648ddfea671bc7d3b8f53233d219d7aad5ff1e662567de7a297414',
    text: '''
case book-christmas-05-41
title The Forgotten Present in the Clock Square
setting wintertown
lost present
area A Carol Hall
area B Town Hall
area C Snowy Park
area D Clock Square
area E Christmas Market
kind k sit long bench
kind f block fir tree
kind h sit chair
kind n block snow pile
kind u block clock
kind s block stall
kind b sit bench
grid Winter_Town 6 6
E.. E.. E.. D.. Du. D..
E.. E.. Eb. D.. D.. B..
E.. E.. E.. C.. C.. B..
Es. Ak1 A.. Cn. Af. B..
Es. Ak1 A.. A.. A.. Bh.
A.. Ak1 A.. A.. A.. B..
person D Dasher m
person F Frosty m
person N Noel m
person M Mrs_Claus f
person J Juniper f
silent ? Present m
barred animals D A B off k h b
barred outdoors F A B
clue D is col 2
clue F is col 5
clue N is beside h
clue M is beside k
clue J is on b
extra M is row 6
solution D=1:1:2 F=1:3:5 N=1:4:6 M=1:6:1 J=1:2:3 ?=1:5:4
''',
  ),
  FrozenBookCase(
    number: 42,
    id: 'book-christmas-05-42',
    tier: 'easy',
    size: '6x6',
    sha256: '38dd64a3c10a39e0ca4d46439e91eb6d958f02165d892add592abeddac02e310',
    text: '''
case book-christmas-05-42
title The Forgotten Star in the Town Hall
setting wintertown
lost star
area A Clock Square
area B Snowy Park
area C Christmas Market
area D Town Hall
area E Toy Shop
kind u block clock
kind w block hedge
kind k sit long bench
kind s block stall
kind d sit wagon
kind r sit rug
kind v block toy counter
grid Winter_Town 6 6
B.. E.. Ev4 C.. C.. Cd3
B.. B.. Ev4 E.. C.. Cd3
Bk2 B.. D.. D.. C.. Cs.
Bk2 B.. D.. D.. Dr. C..
Bk2 B.. Au. Aw1 Aw1 A..
B.. A.. A.. A.. A.. A..
person C Comet m
person T Tinsel m
person N Noel m
person G Ginger m
person V Vixen f
silent ? Star m
barred animals CV D E off k d
clue C is beside s
clue T is col 1
clue T is beside k
clue N is in D
clue G is on d
clue V is col 3
extra N is row 4
solution C=1:3:5 T=1:2:1 N=1:4:4 G=1:1:6 V=1:6:3 ?=1:5:2
''',
  ),
  FrozenBookCase(
    number: 43,
    id: 'book-christmas-05-43',
    tier: 'easy',
    size: '6x6',
    sha256: '46cd2187a78e942538cdbbdb6209ca786df6731e3f95a70e23f1cc076bacadda',
    text: '''
case book-christmas-05-43
title The Forgotten Sleigh Bell in the Clock Square
setting wintertown
lost bell
area A Christmas Market
area B Toy Shop
area C Town Hall
area D Chocolate Shop
area E Clock Square
kind s block stall
kind v block toy counter
kind p sit long rug
kind z block praline counter
kind u block clock
grid Winter_Town 6 6
E.. E.. E.. Cp2 Bv1 B..
Eu. D.. D.. Cp2 Bv1 B..
E.. D.. D.. Cp2 C.. C..
As. Dz3 Dz3 D.. C.. C..
A.. A.. A.. D.. C.. C..
A.. As. A.. A.. C.. C..
person P Pebble f
person V Vixen f
person M Mrs_Claus f
person B Blitzen m
person S Santa m
silent ? Bell m
barred animals VB B C D
clue P is in C
clue P is row 4
clue V is corner
clue M is beside p
clue B is in E
clue B is col 3
clue S is row 2
clue S is in D
solution P=1:4:6 V=1:6:1 M=1:3:5 B=1:1:3 S=1:2:2 ?=1:5:4
''',
  ),
  FrozenBookCase(
    number: 44,
    id: 'book-christmas-05-44',
    tier: 'easy',
    size: '6x6',
    sha256: 'a1fd72dd36818ad9b77a093934469820a916cac047af728f34f5d735586ea29d',
    text: '''
case book-christmas-05-44
title The Forgotten Mitten in the Clock Square
setting wintertown
lost mitten
area A Christmas Market
area B Toy Shop
area C Carol Hall
area D Clock Square
area E Town Hall
kind s block stall
kind v block toy counter
kind k sit long bench
kind u block clock
kind x sit sleigh
kind q block bookcase
grid Winter_Town 6 6
A.. B.. B.. D.. Dx3 D..
As. B.. B.. D.. Dx3 Du.
E.. Bv1 Bv1 D.. D.. D..
E.. E.. C.. Ck2 D.. D..
Eq4 C.. C.. Ck2 C.. C..
Eq4 C.. C.. Ck2 C.. C..
person S Santa m
person G Ginger m
person D Dasher m
person B Blitzen m
person C Comet m
silent ? Mitten m
barred animals DBC B C E off k x
clue S is beside q
clue G is beside k
clue G is row 6
clue D is in D
clue B is row 2
clue C is col 5
extra D is beside u
solution S=1:4:1 G=1:6:3 D=1:1:6 B=1:2:4 C=1:3:5 ?=1:5:2
''',
  ),
  FrozenBookCase(
    number: 45,
    id: 'book-christmas-05-45',
    tier: 'easy',
    size: '6x6',
    sha256: '238af3f1bc9f08f14e217b156e508feec5bb175ab3a2b732fc65ff3f2bea23e6',
    text: '''
case book-christmas-05-45
title The Forgotten Candy Cane in the Clock Square
setting wintertown
lost candy_cane
area A Snowy Park
area B Toy Shop
area C Christmas Market
area D Clock Square
area E Chocolate Shop
kind i sit sledge
kind v block toy counter
kind o sit stool
kind y block toy shelf
kind s block stall
kind u block clock
kind z block praline counter
grid Winter_Town 6 6
E.. Cs. C.. C.. C.. C..
E.. E.. Ai. B.. D.. Du.
Ez2 E.. A.. B.. By. D..
Ez2 A.. A.. B.. B.. B..
A.. Ai. B.. B.. B.. Bv1
B.. B.. By. Bo. B.. Bv1
person C Comet m
person G Ginger m
person B Blitzen m
person F Frosty m
person V Vixen f
silent ? Candy_cane m
barred animals CBV B E off i o
barred outdoors F B E
clue C is in A
clue G is beside y
clue G is row 6
clue B is in D
clue F is on i
clue V is col 4
extra C is beside i
solution C=1:5:1 G=1:6:2 B=1:3:6 F=1:2:3 V=1:1:4 ?=1:4:5
''',
  ),
  FrozenBookCase(
    number: 46,
    id: 'book-christmas-05-46',
    tier: 'normal',
    size: '6x6',
    sha256: '5ebc2e0d5820d2f2c0e4625f5531da87f00487c7952c44d712c3dff5de5a22d7',
    text: '''
case book-christmas-05-46
title The Forgotten Snow Globe in the Clock Square
setting wintertown
lost snow_globe
area A Christmas Market
area B Snowy Park
area C Toy Shop
area D Clock Square
area E Chocolate Shop
kind s block stall
kind i sit sledge
kind v block toy counter
kind a block sack
kind u block clock
kind z block praline counter
grid Winter_Town 6 6
Ez2 Ez2 E.. E.. A.. A..
C.. C.. E.. E.. A.. As.
Bi. C.. C.. Ca. Cv1 Cv1
B.. Bi. C.. C.. C.. C..
B.. B.. B.. B.. D.. C..
Du. D.. D.. D.. D.. C..
person J Juniper f
person M Mrs_Claus f
person F Frosty m
person B Blitzen m
person S Santa m
silent ? Snow_globe m
barred animals B C E off i
barred outdoors F C E
clue J offset M -2 *
clue J alone
clue M is line col i
clue F is in A
clue B is areacorner
clue B is row 6
clue S only beside a
extra J is in E
extra M is col 1
extra M is in B
extra F is beside s
solution J=1:2:4 M=1:4:1 F=1:1:6 B=1:6:5 S=1:3:3 ?=1:5:2
''',
  ),
  FrozenBookCase(
    number: 47,
    id: 'book-christmas-05-47',
    tier: 'normal',
    size: '7x7',
    sha256: '45187a7fac0c5bf9c0ad9e860b29bc4673f55eca704957542b8f79ab48ec0881',
    text: '''
case book-christmas-05-47
title The Forgotten Stocking in the Clock Square
setting wintertown
lost stocking
area A Town Hall
area B Toy Shop
area C Snowy Park
area D Clock Square
area E Christmas Market
area F Chocolate Shop
kind r sit rug
kind v block toy counter
kind o sit stool
kind n block snow pile
kind u block clock
kind x sit sleigh
kind s block stall
kind z block praline counter
grid Winter_Town 7 7
B.. B.. B.. B.. B.. B.. B..
B.. Bv2 Bv2 B.. B.. Bv1 Bv1
Ar. A.. A.. B.. B.. B.. B..
Dx3 D.. D.. Bo. B.. B.. B..
Dx3 D.. D.. F.. Fz4 Fz4 B..
D.. Du. F.. F.. Cn. Cn. C..
D.. D.. E.. Es. C.. C.. C..
person D Dasher m
person G Ginger m
person M Mrs_Claus f
person T Tinsel m
person F Frosty m
person C Comet m
silent ? Stocking m
barred animals DC A B F off o x
barred outdoors F A B F off x
clue D dir G 1 1
clue D is in D
clue G is line row r
clue M is in F
clue T is col 6
clue F with C
clue F is line row n
clue C is not beside z
extra D is line col v
extra G is in A
extra M is line col s
extra T is border
extra F is areacorner
extra C is beside n
solution D=1:4:3 G=1:3:2 M=1:5:4 T=1:1:6 F=1:6:7 C=1:7:5 ?=1:2:1
''',
  ),
  FrozenBookCase(
    number: 48,
    id: 'book-christmas-05-48',
    tier: 'normal',
    size: '7x7',
    sha256: 'b258e3328b7bc0d69db6c19b8d62e137f9edb6d5ad39b1c245fca291ac39dbfe',
    text: '''
case book-christmas-05-48
title The Forgotten Wreath in the Snowy Park
setting wintertown
lost wreath
area A Snowy Park
area B Toy Shop
area C Chocolate Shop
area D Clock Square
area E Town Hall
area F Christmas Market
kind i sit sledge
kind 1 block fence
kind v block toy counter
kind z block praline counter
kind 5 block chocolate fountain
kind u block clock
kind q block bookcase
kind s block stall
grid Winter_Town 7 7
Ai. A.. Ai. A.. Du. C.. C..
A.. A.. A.. A.. D.. C.. C5.
A.. A.. A11 A11 A11 Cz3 Cz3
A.. A.. A.. E.. E.. E.. C..
F.. B.. B.. B.. Eq4 Eq4 C5.
Fs. F.. B.. Bv2 Bv2 C.. C..
Fs. F.. F.. F.. F.. C.. C..
person J Juniper f
person V Vixen f
person G Ginger m
person T Tinsel m
person N Noel m
person D Dasher m
silent ? Wreath m
barred animals VD B C E off i
clue J is line row v
clue J is line col q
clue V is not beside u
clue G is row 5
clue T dir N 0 -1
clue N only on i
clue D is beside 1
clue D is col 2
extra V is line row s
extra V is areacorner
extra G is line col 1
extra T only beside i
extra T is line col i
solution J=1:6:6 V=1:7:5 G=1:5:4 T=1:2:1 N=1:1:3 D=1:3:2 ?=1:4:7
''',
  ),
  FrozenBookCase(
    number: 49,
    id: 'book-christmas-05-49',
    tier: 'normal',
    size: '7x7',
    sha256: '4f67bbe25edbbdbaf492e11b84341153b1d0f97e63e4eca794b532290b1fdd3a',
    text: '''
case book-christmas-05-49
title The Forgotten Toy Train in the Town Hall
setting wintertown
lost toy_train
area A Christmas Market
area B Toy Shop
area C Snowy Park
area D Town Hall
area E Clock Square
area F Chocolate Shop
kind s block stall
kind v block toy counter
kind n block snow pile
kind r sit rug
kind u block clock
kind x sit sleigh
kind z block praline counter
grid Winter_Town 7 7
E.. F.. F.. Fz3 A.. A.. A..
E.. E.. F.. Fz3 F.. A.. A..
E.. Eu. F.. F.. F.. A.. A..
E.. E.. E.. Dr. D.. A.. As.
E.. Ex2 E.. D.. Bv1 As. B..
E.. Ex2 E.. Dr. Bv1 B.. B..
Cn. C.. D.. D.. B.. B.. B..
open Winter_Town 1 2 N window
person M Mrs_Claus f
person F Frosty m
person T Tinsel m
person J Juniper f
person C Comet m
person G Ginger m
silent ? Toy_train m
barred animals C B D F off x
barred outdoors F B D F off x
clue M is in B
clue F is col 7
clue T is line row x
clue J is front window
clue C is line col n
clue C only beside x
clue G is line col r
extra M is beside v
extra F is line row z
extra T is line col s
extra T is row 6
extra G is not border
solution M=1:7:5 F=1:2:7 T=1:6:6 J=1:1:2 C=1:5:1 G=1:3:4 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 50,
    id: 'book-christmas-05-50',
    tier: 'hard',
    size: '7x7',
    sha256: '9f5cbb3b05f300ddba32c87e639c96469bbcc55fd9e135b0afd7492360a42ae0',
    text: '''
case book-christmas-05-50
title The Forgotten Toy Drum in the Clock Square
setting wintertown
lost toy_drum
area A Christmas Market
area B Town Hall
area C Clock Square
area D Snowy Park
area E Toy Shop
area F Chocolate Shop
kind s block stall
kind p sit long rug
kind 3 block reception desk
kind u block clock
kind n block snow pile
kind v block toy counter
kind z block praline counter
grid Winter_Town 7 7
B.. Bp1 B.. A.. A.. As. A..
B.. Bp1 B.. F.. Fz4 Fz4 A..
B.. Bp1 B.. F.. F.. F.. F..
B.. B.. B.. B.. D.. E.. E..
B.. B.. B.. B.. D.. E.. Ev3
B.. B.. B32 B32 Dn. E.. Ev3
B.. B.. C.. C.. Cu. E.. E..
person V Vixen f
person B Blitzen m
person G Ginger m
person C Comet m
person N Noel m
person S Santa m
silent ? Toy_drum m
barred animals VBC B E F
clue V is areacorner
clue B dir G -1 1
clue G is beside z
clue C is in C
clue N is col 1
clue N is line row n
clue S others m 1
clue S is line col z
extra V is in C|D
extra B is in A|B
extra S is line col s
solution V=1:4:5 B=1:1:7 G=1:2:4 C=1:7:3 N=1:6:1 S=1:3:6 ?=1:5:2
''',
  ),
  FrozenBookCase(
    number: 51,
    id: 'book-christmas-06-51',
    tier: 'easy',
    size: '6x6',
    sha256: 'dd4ba9286ac299bde68ec75d7732f93f8ac719fd3d93bdf89dec884d5719c904',
    text: '''
case book-christmas-06-51
title The Old Present in the Avenue
setting wintercity
lost present
area A Avenue
area B Coffee House
area C Rooftop Garden
area D Department Store
area E Bus Stop
kind y block hedge
kind d block table
kind i sit chair
kind n block snow pile
kind x block clothes rack
kind p sit bus
grid Winter_City 6 6
E.. E.. E.. E.. B.. Bi.
Ep3 Ep3 Ep3 E.. B.. Bd.
E.. E.. Cn. E.. A.. A..
E.. D.. C.. A.. A.. A..
E.. D.. C.. Dx2 Ay1 Ay1
D.. D.. D.. Dx2 D.. D..
person D Dasher m
person P Pebble f
person S Santa m
person T Tinsel m
person M Mrs_Claus f
silent ? Present m
barred animals D B D off i p
clue D is in C
clue P is beside i
clue S is on p
clue S is col 1
clue T is in A
clue M is corner
extra T is row 4
extra M is col 6
solution D=1:5:3 P=1:1:5 S=1:2:1 T=1:4:4 M=1:6:6 ?=1:3:2
''',
  ),
  FrozenBookCase(
    number: 52,
    id: 'book-christmas-06-52',
    tier: 'easy',
    size: '6x6',
    sha256: '5c523efa0a4bdb712cfa140b05be9a35cefd8ee1e0d7c47872d8b37387074c34',
    text: '''
case book-christmas-06-52
title The Old Star in the Rooftop Garden
setting wintercity
lost star
area A Skating Rink
area B Station Hall
area C Rooftop Garden
area D Avenue
area E Department Store
kind j sit toboggan
kind 2 block suitcase
kind y block hedge
kind l block lantern
kind x block clothes rack
grid Winter_City 6 6
E.. E.. E.. E.. Aj1 Aj1
E.. E.. E.. E.. A.. A..
B2. Ex3 Ex3 E.. C.. A..
B.. D.. D.. Dl. C.. C..
B.. B.. D.. Dl. C.. Cy2
B2. B.. C.. C.. C.. Cy2
person B Blitzen m
person G Ginger m
person S Santa m
person F Frosty m
person C Comet m
silent ? Star m
barred animals BC B E off j
barred outdoors F B E off j
clue B is beside y
clue G is in B
clue S is col 3
clue F is col 2
clue C is beside j
extra B is col 5
extra G is col 1
extra S is in E
solution B=1:6:5 G=1:5:1 S=1:1:3 F=1:4:2 C=1:2:6 ?=1:3:4
''',
  ),
  FrozenBookCase(
    number: 53,
    id: 'book-christmas-06-53',
    tier: 'easy',
    size: '6x6',
    sha256: '160525898e674cd5c601796cf780b73d263e5a9a2d7ddb7e7c4c03eaa133444a',
    text: '''
case book-christmas-06-53
title The Old Sleigh Bell in the Rooftop Garden
setting wintercity
lost bell
area A Coffee House
area B Department Store
area C Avenue
area D Rooftop Garden
area E Bus Stop
kind d block table
kind o sit stool
kind h block service counter
kind y block hedge
kind b sit bench
kind p sit bus
kind n block snow pile
grid Winter_City 6 6
D.. D.. E.. E.. E.. Ep3
D.. Db. Cy2 E.. E.. Ep3
Ao. A.. Cy2 C.. E.. Ep3
Ad. A.. C.. E.. E.. E..
B.. B.. B.. E.. E.. En.
Bh1 Bh1 B.. B.. E.. E..
person D Dasher m
person V Vixen f
person C Comet m
person F Frosty m
person M Mrs_Claus f
silent ? Bell m
barred animals DVC A B off o b p
barred outdoors F A B off p
clue D is beside p
clue V is beside y
clue C is row 4
clue C is in C
clue F is col 2
clue F is beside b
clue M is in B
extra D is col 5
extra M is beside h
extra M is row 5
solution D=1:2:5 V=1:3:4 C=1:4:3 F=1:1:2 M=1:5:1 ?=1:6:6
''',
  ),
  FrozenBookCase(
    number: 54,
    id: 'book-christmas-06-54',
    tier: 'easy',
    size: '6x6',
    sha256: 'bb93374faeca9c6da7b206a15f84a6c0db4520309aba0e979fa8d47d4ad4862a',
    text: '''
case book-christmas-06-54
title The Old Mitten in the Station Hall
setting wintercity
lost mitten
area A Skating Rink
area B Coffee House
area C Department Store
area D Rooftop Garden
area E Station Hall
kind k block snow bank
kind d block table
kind o sit stool
kind x block clothes rack
kind q sit long bench
kind r block crate
grid Winter_City 6 6
C.. C.. C.. C.. A.. Ak1
C.. Cx2 Cx2 A.. A.. Ak1
C.. Bo. D.. A.. A.. A..
B.. Bd. D.. A.. A.. E..
D.. D.. D.. D.. E.. Er.
Dq3 Dq3 Dq3 D.. E.. E..
person J Juniper f
person F Frosty m
person D Dasher m
person N Noel m
person G Ginger m
silent ? Mitten m
barred animals D B C E off o q
barred outdoors F B C E
clue J is beside r
clue F is in D
clue D is row 2
clue N is corner
clue G is in C
clue G is row 3
extra F is col 3
extra N is row 6
solution J=1:5:5 F=1:4:3 D=1:2:4 N=1:6:6 G=1:3:1 ?=1:1:2
''',
  ),
  FrozenBookCase(
    number: 55,
    id: 'book-christmas-06-56',
    tier: 'normal',
    size: '6x6',
    sha256: '8947d1a1682e30a1b30e61c610aff40bba9935812f99ebd770480a5b11de36eb',
    text: '''
case book-christmas-06-56
title The Old Snow Globe in the Avenue
setting wintercity
lost snow_globe
area A Station Hall
area B Rooftop Garden
area C Avenue
area D Department Store
area E Skating Rink
kind 4 block barrier
kind 2 block suitcase
kind g block pine tree
kind h block service counter
kind a sit armchair
kind n block snow pile
grid Winter_City 6 6
Cg. C.. E.. D.. Dh2 Dh2
C.. Cg. En. D.. D.. Da.
C.. C.. A.. A.. D.. D..
A.. A2. A.. A.. D.. B..
A.. A.. A.. A.. B.. B..
A41 A41 A41 A.. Bg. Bg.
person T Tinsel m
person N Noel m
person M Mrs_Claus f
person C Comet m
person D Dasher m
silent ? Snow_globe m
barred animals CD A D off a
clue T offset C -2 *
clue T is col 1
clue N is areacorner
clue M is on a
clue C is beside g
clue D dir N -1 -1
extra T is in C
extra N is line row g
extra N is col 4
extra C is in B
extra D is border
extra D is line col 4
solution T=1:3:1 N=1:6:4 M=1:2:6 C=1:5:5 D=1:1:2 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 56,
    id: 'book-christmas-06-55',
    tier: 'normal',
    size: '6x6',
    sha256: 'a049bbd07c5926f145d51513fc6f1703b89fab04338df47485f7c3483d61b13f',
    text: '''
case book-christmas-06-55
title The Old Candy Cane in the Avenue
setting wintercity
lost candy_cane
area A Avenue
area B Rooftop Garden
area C Coffee House
area D Station Hall
area E Department Store
kind e sit sleigh
kind g block pine tree
kind f block fir tree
kind w block coffee bar
kind o sit stool
kind r block crate
kind x block clothes rack
grid Winter_City 6 6
C.. C.. Co. A.. Ag. B..
C.. C.. C.. A.. A.. B..
Cw2 Cw2 C.. Ae1 A.. B..
C.. C.. C.. Ae1 A.. B..
E.. Ex3 Ex3 E.. E.. B..
D.. Dr. D.. D.. B.. Bf.
person J Juniper f
person P Pebble f
person B Blitzen m
person V Vixen f
person F Frosty m
silent ? Candy_cane m
barred animals BV C D E off e o
barred outdoors F C D E off e
clue J dir F 1 0
clue P offset J -3 *
clue B is beside g
clue V is not beside o
clue F is line col e
extra J only beside r
extra P is in C
extra P is col 3
extra V is line col f
solution J=1:6:1 P=1:3:3 B=1:2:5 V=1:5:6 F=1:1:4 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 57,
    id: 'book-christmas-06-57',
    tier: 'normal',
    size: '7x7',
    sha256: 'fe9432924d9bbc5b45836391d83862427105073551b038efa3f1c4170430afc4',
    text: '''
case book-christmas-06-57
title The Old Stocking in the Skating Rink
setting wintercity
lost stocking
area A Avenue
area B Department Store
area C Coffee House
area D Skating Rink
area E Bus Stop
area F Station Hall
kind q sit long bench
kind g block pine tree
kind x block clothes rack
kind d block table
kind i sit chair
kind m block ice sculpture
kind p sit bus
kind h block service counter
grid Winter_City 7 7
B.. B.. Bx2 E.. E.. D.. Dm3
Ci. C.. Bx2 E.. Ep4 D.. Dm3
Cd. C.. C.. C.. Ep4 E.. E..
F.. C.. C.. E.. Ep4 Aq1 A..
F.. C.. Cd. Ci. E.. Aq1 A..
Fh5 F.. F.. A.. A.. Aq1 A..
Fh5 F.. A.. A.. A.. A.. Ag.
person C Comet m
person T Tinsel m
person S Santa m
person P Pebble f
person V Vixen f
person M Mrs_Claus f
silent ? Stocking m
barred animals CV B C F off q i p
clue C alone
clue T only beside d
clue S dir P -1 1
clue S is col 3
clue P with T
clue V is line col g
clue M is beside m
extra C is line row i
extra C is in E
extra T is on i
extra S is line row p
extra P is in C
extra P is line row q
extra V is beside q
solution C=1:5:5 T=1:2:1 S=1:3:3 P=1:4:2 V=1:6:7 M=1:1:6 ?=1:7:4
''',
  ),
  FrozenBookCase(
    number: 58,
    id: 'book-christmas-06-58',
    tier: 'normal',
    size: '7x7',
    sha256: '3a4f2ba92ad5175b4a91f18e99dfa62bcaf3a132a8a7c0e9146797477441e685',
    text: '''
case book-christmas-06-58
title The Old Wreath in the Skating Rink
setting wintercity
lost wreath
area A Skating Rink
area B Coffee House
area C Avenue
area D Department Store
area E Rooftop Garden
area F Station Hall
kind m block ice sculpture
kind s sit sledge
kind d block table
kind o sit stool
kind g block pine tree
kind y block hedge
kind h block service counter
kind 2 block suitcase
grid Winter_City 7 7
Bo. Bd. C.. Cg. C.. C.. C..
C.. C.. C.. Cy2 Cy2 C.. A..
C.. C.. C.. C.. A.. A.. A..
C.. C.. Cg. C.. A.. A.. A..
E.. E.. E.. Ey4 D.. A.. Am1
F.. F.. F2. Ey4 D.. As. Am1
F2. F.. F.. Dh3 Dh3 D.. A..
person G Ginger m
person T Tinsel m
person M Mrs_Claus f
person J Juniper f
person V Vixen f
person S Santa m
silent ? Wreath m
barred animals V B D F off s o
clue G dir V -1 1
clue T is in B
clue M only beside y
clue J is not border
clue V is row 3
clue S with J
extra G is row 2
extra G is areacorner
extra M is line col 2
extra J is in D
extra V is in C
extra S is row 7
solution G=1:2:7 T=1:1:1 M=1:5:3 J=1:6:5 V=1:3:2 S=1:7:6 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 59,
    id: 'book-christmas-06-59',
    tier: 'hard',
    size: '7x7',
    sha256: 'f2421e975062ef7da4f9f15ed33e8976b482fbc318f677a9c9b769aea129a2e9',
    text: '''
case book-christmas-06-59
title The Old Toy Train in the Station Hall
setting wintercity
lost toy_train
area A Coffee House
area B Rooftop Garden
area C Avenue
area D Station Hall
area E Skating Rink
area F Bus Stop
kind d block table
kind o sit stool
kind b sit bench
kind n block snow pile
kind l block lantern
kind 2 block suitcase
kind k block snow bank
kind p sit bus
grid Winter_City 7 7
F.. A.. Ao. A.. A.. Ao. Ad.
F.. Fp2 Ad. A.. A.. A.. A..
F.. Fp2 F.. A.. A.. A.. A..
F.. Fp2 F.. F.. B.. C.. Cl.
B.. B.. B.. Bb. Bn. E.. E..
Bb. B.. D.. D.. D2. E.. E..
B.. B.. D2. D.. D.. Ek1 Ek1
person N Noel m hat
person T Tinsel m hat,glasses
person P Pebble f hat
person C Comet m hat
person D Dasher m
person M Mrs_Claus f hat
silent ? Toy_train m
barred animals CD A D off o b p
clue N is col 3
clue N others f 1
clue T dir M 1 1
clue T is areacorner
clue P is line col n
clue C is in D|E
clue D only beside p
clue D is row 4
clue M is line row o
extra N is not border
extra T is in A|C
extra P is in B|D
extra C is line col o
extra M is in A|D
solution N=1:6:3 T=1:3:7 P=1:7:5 C=1:5:6 D=1:4:1 M=1:1:4 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 60,
    id: 'book-christmas-06-60',
    tier: 'hard',
    size: '7x7',
    sha256: 'd902baafb3bbf8a1940324fd060dbe79bfefff1ffdaa63b6551bcf1c2bb0adc1',
    text: '''
case book-christmas-06-60
title The Old Toy Drum in the Avenue
setting wintercity
lost toy_drum
area A Station Hall
area B Bus Stop
area C Skating Rink
area D Department Store
area E Avenue
area F Coffee House
kind 2 block suitcase
kind p sit bus
kind l block lantern
kind m block ice sculpture
kind s sit sledge
kind x block clothes rack
kind q sit long bench
kind d block table
kind o sit stool
grid Winter_City 7 7
E.. Eq4 A.. A.. A2. C.. C..
E.. Eq4 A.. A.. C.. Cm2 Cm2
E.. Eq4 E.. E.. C.. C.. Cs.
E.. E.. Fo. Fd. C.. C.. C..
E.. Bp1 Bp1 Bp1 C.. D.. D..
B.. B.. B.. B.. B.. B.. Dx3
B.. Bl. B.. B.. B.. B.. Dx3
person B Blitzen m
person M Mrs_Claus f hat
person P Pebble f glasses
person S Santa m glasses
person J Juniper f hat
person V Vixen f hat,scarf
silent ? Toy_drum m
barred animals BV A D F off p s q o
clue B is line row d
clue B offset J 2 *
clue M dir S 1 0
clue P is col 1
clue S with B
clue S only beside s
clue J is line col o
clue V others f 1
extra B is in A|C
extra M is line row p
extra M is in A|D
extra P is in B|C
extra J is in A|F
extra V only beside p
solution B=1:4:5 M=1:5:7 P=1:7:1 S=1:3:6 J=1:2:3 V=1:6:2 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 61,
    id: 'book-christmas-07-63',
    tier: 'easy',
    size: '6x6',
    sha256: '8bbf79ef41f101b410c70f13027193de9a41d855a5973f8edb8eb7d647c2a75a',
    text: '''
case book-christmas-07-63
title The Little Sleigh Bell in the Slope
setting ski
lost bell
area A Chalet
area B Sun Terrace
area C Summit
area D Rental Hut
area E Slope
kind f block fireplace
kind e block table
kind i sit chair
kind l block lantern
kind p block ski rack
kind j block pine tree
grid Ski_Slope 6 6
A.. A.. Af. A.. E.. E..
Ae. A.. A.. E.. Ej. Ej.
A.. A.. C.. Bi. D.. E..
A.. C.. C.. Be. D.. D..
A.. C.. Cl. B.. D.. D..
Ae. D.. D.. Dp1 Dp1 D..
person B Blitzen m
person G Ginger m
person C Comet m
person N Noel m
person V Vixen f
silent ? Bell m
barred animals BCV A D off i
clue B is col 5
clue G is beside p
clue C is beside e
clue N is row 2
clue V is in C
clue V is row 3
extra G is row 6
extra N is in A
solution B=1:1:5 G=1:6:6 C=1:5:4 N=1:2:2 V=1:3:3 ?=1:4:1
''',
  ),
  FrozenBookCase(
    number: 62,
    id: 'book-christmas-07-61',
    tier: 'easy',
    size: '6x6',
    sha256: '1225a3d8e0a1f393486dbbd64a14a92cae37c1661881d8f41b48f6dbc81b7fc5',
    text: '''
case book-christmas-07-61
title The Little Present in the Sun Terrace
setting ski
lost present
area A Chalet
area B Summit
area C Pine Forest
area D Sun Terrace
area E Rental Hut
kind u block long table
kind q sit long bench
kind 0 block rock
kind j block pine tree
kind i sit chair
kind p block ski rack
kind o sit stool
kind c block crate
grid Ski_Slope 6 6
A.. Eo. E.. E.. Ep3 E..
Au1 E.. E.. Ec. Ep3 E..
Au1 A.. C.. B.. B0. E..
A.. A.. Cj. B.. B.. B..
D.. D.. B.. B.. B.. B..
D.. Di. Bq2 Bq2 Bq2 B..
person G Ginger m
person D Dasher m
person N Noel m
person T Tinsel m
person P Pebble f
silent ? Present m
barred animals D A E off q i o
clue G is beside p
clue D is col 4
clue N is beside o
clue T is in A
clue P is beside u
clue P is row 3
extra G is col 6
extra T is col 1
solution G=1:2:6 D=1:5:4 N=1:1:3 T=1:4:1 P=1:3:2 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 63,
    id: 'book-christmas-07-62',
    tier: 'easy',
    size: '6x6',
    sha256: '09ca7d89cfaab8c6180f165a37561bda8034251b143464d4ee6d6668b85bf891',
    text: '''
case book-christmas-07-62
title The Little Star in the Pine Forest
setting ski
lost star
area A Pine Forest
area B Slope
area C Ski Lift
area D Chalet
area E Summit
kind j block pine tree
kind s sit sledge
kind m block ski lift
kind r sit rug
kind e block table
kind n block snow pile
grid Ski_Slope 6 6
Cm. C.. E.. E.. E.. E..
C.. C.. E.. E.. E.. En.
D.. D.. D.. B.. A.. En.
D.. D.. D.. Bs. A.. A..
D.. D.. D.. B.. A.. A..
Dr. De. D.. B.. Aj. Aj.
person N Noel m
person G Ginger m
person V Vixen f
person D Dasher m
person P Pebble f
silent ? Star m
barred animals VD D off s
clue N is in E
clue G is on r
clue V is col 5
clue V is beside n
clue D is beside j
clue P is on s
extra N is row 1
solution N=1:1:3 G=1:6:1 V=1:2:5 D=1:5:6 P=1:4:4 ?=1:3:2
''',
  ),
  FrozenBookCase(
    number: 64,
    id: 'book-christmas-07-64',
    tier: 'easy',
    size: '6x6',
    sha256: 'e4c3bd35a6c9ab2183a34119eab21f7cc40fbd9aecdb8a9f41b93f127f0396a1',
    text: '''
case book-christmas-07-64
title The Little Mitten in the Slope
setting ski
lost mitten
area A Pine Forest
area B Summit
area C Slope
area D Chalet
area E Rental Hut
kind j block pine tree
kind 0 block rock
kind s sit sledge
kind f block fireplace
kind p block ski rack
kind c block crate
grid Ski_Slope 6 6
B0. B.. D.. D.. Df. E..
B.. B.. D.. E.. E.. E..
Aj. B0. D.. E.. E.. E..
A.. Cs. E.. E.. E.. Ec.
A.. C.. E.. E.. Ep1 E..
Cs. C.. C.. E.. Ep1 Ec.
person D Dasher m
person J Juniper f
person M Mrs_Claus f
person N Noel m
person B Blitzen m
silent ? Mitten m
barred animals DB D E off s
clue D is row 6
clue J is row 3
clue J is in D
clue M is beside c
clue N is beside f
clue B is row 5
extra M is beside p
solution D=1:6:2 J=1:3:3 M=1:4:5 N=1:1:4 B=1:5:1 ?=1:2:6
''',
  ),
  FrozenBookCase(
    number: 65,
    id: 'book-christmas-07-65',
    tier: 'normal',
    size: '6x6',
    sha256: 'aea3bcaee43d5c4c1edc8e7f07eb4f3750ab22ff19e9d0e6f035c82b17527bf1',
    text: '''
case book-christmas-07-65
title The Little Candy Cane in the Sun Terrace
setting ski
lost candy_cane
area A Summit
area B Sun Terrace
area C Chalet
area D Ski Lift
area E Rental Hut
kind 1 block big rock
kind y sit corner bench
kind f block fireplace
kind m block ski lift
kind p block ski rack
kind c block crate
grid Ski_Slope 6 6
E.. E.. Cf. C.. C.. A..
E.. Ep3 A.. A.. A11 A11
E.. Ep3 A.. A.. A.. D..
E.. E.. By2 By2 B.. D..
E.. E.. B.. By2 B.. Dm.
E.. Ec. B.. B.. B.. D..
open Ski_Slope 2 5 N door
open Ski_Slope 3 3 W door
person F Frosty m
person D Dasher m
person P Pebble f
person B Blitzen m
person N Noel m
silent ? Candy_cane m
barred animals DB C E off y
barred outdoors F C E
clue F dir D 1 1
clue D is row 5
clue P is line row 1
clue B is front door
clue N only beside f
extra F is areacorner
extra F is row 6
solution F=1:6:6 D=1:5:5 P=1:2:1 B=1:3:3 N=1:1:4 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 66,
    id: 'book-christmas-07-66',
    tier: 'normal',
    size: '6x6',
    sha256: 'a611ded6bfc509059855f122d586e4b873af3e8e999959308b2e85fdfc1a60c5',
    text: '''
case book-christmas-07-66
title The Little Snow Globe in the Chalet
setting ski
lost snow_globe
area A Chalet
area B Slope
area C Sun Terrace
area D Pine Forest
area E Ski Lift
kind u block long table
kind n block snow pile
kind e block table
kind i sit chair
kind j block pine tree
kind g sit log
kind m block ski lift
grid Ski_Slope 6 6
B.. Bn. A.. Au1 Au1 A..
B.. B.. A.. A.. D.. Dg.
B.. Bn. B.. Dj. D.. D..
E.. E.. Em. D.. Dg. D..
E.. E.. E.. Ci. D.. Dj.
E.. E.. E.. Ce. D.. D..
person T Tinsel m
person M Mrs_Claus f
person B Blitzen m
person F Frosty m
person J Juniper f
silent ? Snow_globe m
barred animals B A off i
barred outdoors F A
clue T dir B -1 1
clue T with B
clue M dir F -1 0
clue B is beside g
clue F is line row i
clue F is border
clue J is line col i
extra T is on g
extra M is line row u
extra M only beside u
extra B is line row n
solution T=1:2:6 M=1:1:3 B=1:3:5 F=1:5:1 J=1:4:4 ?=1:6:2
''',
  ),
  FrozenBookCase(
    number: 67,
    id: 'book-christmas-07-67',
    tier: 'normal',
    size: '7x7',
    sha256: 'e0b64a555a84334460ea1685c53e6a3aded0f9682c74fc6737ee74cfebed808e',
    text: '''
case book-christmas-07-67
title The Little Stocking in the Summit
setting ski
lost stocking
area A Summit
area B Sun Terrace
area C Chalet
area D Ski Lift
area E Slope
area F Pine Forest
kind 1 block big rock
kind l block lantern
kind e block table
kind i sit chair
kind u block long table
kind r sit rug
kind m block ski lift
kind j block pine tree
kind k sit fallen tree
grid Ski_Slope 7 7
B.. B.. Bi. Be. Cu2 Cu2 C..
F.. Fj. B.. C.. Cr. C.. C..
F.. F.. Fj. E.. C.. C.. A..
F.. F.. F.. E.. D.. A.. A..
F.. F.. E.. E.. Dm. A11 A11
E.. E.. Ej. E.. D.. Al. A..
E.. Ek3 Ek3 Ek3 E.. A.. A..
person F Frosty m
person C Comet m
person V Vixen f
person G Ginger m
person D Dasher m
person N Noel m
silent ? Stocking m
barred animals CVD C off i
barred outdoors F C
clue F is in F
clue C only beside l
clue V dir N -1 1
clue V is beside j
clue G is line row r
clue D is not in B
clue N is row 6
clue N is areacorner
extra F is row 3
extra V is line col k
extra G only beside r
extra D is line col r
solution F=1:3:2 C=1:7:6 V=1:5:3 G=1:2:4 D=1:4:5 N=1:6:1 ?=1:1:7
''',
  ),
  FrozenBookCase(
    number: 68,
    id: 'book-christmas-07-68',
    tier: 'normal',
    size: '7x7',
    sha256: '19fd3e6149060887914d13746e900c9fdde7b7c34c647ac2041622ab6e3c94e2',
    text: '''
case book-christmas-07-68
title The Little Wreath in the Summit
setting ski
lost wreath
area A Summit
area B Pine Forest
area C Ski Lift
area D Rental Hut
area E Chalet
area F Slope
kind b sit bench
kind j block pine tree
kind m block ski lift
kind p block ski rack
kind w block service counter
kind o sit stool
kind u block long table
grid Ski_Slope 7 7
D.. Do. D.. B.. Bj. B.. Bj.
D.. D.. D.. D.. B.. B.. B..
D.. D.. Dp1 D.. D.. C.. Cm.
E.. D.. Dp1 Dw2 Dw2 C.. C..
E.. E.. E.. Eu3 D.. D.. C..
A.. A.. E.. Eu3 F.. D.. C..
A.. Ab. E.. F.. F.. Fj. C..
person M Mrs_Claus f
person J Juniper f
person P Pebble f
person D Dasher m
person T Tinsel m
person C Comet m
silent ? Wreath m
barred animals DC D E off b o
clue M is beside p
clue J is line col m
clue P with C
clue D is row 2
clue T only beside u
clue C is line col u
extra M is line col o
extra J is in C
extra P is line col j
extra P is in F
extra D is not border
solution M=1:3:2 J=1:4:7 P=1:6:5 D=1:2:6 T=1:5:3 C=1:7:4 ?=1:1:1
''',
  ),
  FrozenBookCase(
    number: 69,
    id: 'book-christmas-07-69',
    tier: 'hard',
    size: '7x7',
    sha256: '135f2a25332c1f1d47c5ff18de04a408c5555927ae240c2fc48bc79daa9b6d10',
    text: '''
case book-christmas-07-69
title The Little Toy Train in the Chalet
setting ski
lost toy_train
area A Summit
area B Slope
area C Chalet
area D Rental Hut
area E Pine Forest
area F Ski Lift
kind b sit bench
kind s sit sledge
kind f block fireplace
kind p block ski rack
kind j block pine tree
kind m block ski lift
kind n block snow pile
grid Ski_Slope 7 7
B.. B.. B.. Ab. A.. A.. A..
B.. B.. B.. Bs. Ab. A.. E..
D.. B.. Bs. B.. Ej. E.. E..
D.. Dp1 D.. E.. E.. E.. Fn.
D.. Dp1 D.. E.. Ej. F.. F..
C.. C.. C.. C.. F.. F.. F..
C.. Cf. C.. F.. Fm. F.. Fn.
person F Frosty m glasses,scarf
person N Noel m hat,glasses,scarf
person G Ginger m scarf
person B Blitzen m
person D Dasher m hat
person C Comet m scarf
silent ? Toy_train m
barred animals BDC C D off b s
barred outdoors F C D
clue F dir B 0 1
clue F is border
clue N is row 3
clue G only beside n
clue B others m 0
clue D is row 7
clue C is in B|C
extra F is in A|F
extra N is line row s
extra N is in B|D
extra G is line col n
extra B is in E
extra B is line col b
extra C is line col f
solution F=1:1:6 N=1:3:1 G=1:6:7 B=1:4:5 D=1:7:4 C=1:2:2 ?=1:5:3
''',
  ),
  FrozenBookCase(
    number: 70,
    id: 'book-christmas-07-70',
    tier: 'hard',
    size: '8x8',
    sha256: '89e5619b147ae268bf9d62c419f6815f800f32e8376ea8ba2c4521dca6a47d1e',
    text: '''
case book-christmas-07-70
title The Little Toy Drum in the Slope
setting ski
lost toy_drum
area A Slope
area B Chalet
area C Rental Hut
area D Ski Lift
area E Pine Forest
area F Sun Terrace
area G Summit
kind j block pine tree
kind v sit long rug
kind p block ski rack
kind c block crate
kind x block clothes rack
kind m block ski lift
kind n block snow pile
kind i sit chair
kind l block lantern
grid Ski_Slope 8 8
D.. D.. D.. D.. Dn. G.. E.. E..
Dm. Dp4 Dp4 D.. D.. G.. E.. E..
D.. A.. D.. D.. D.. Gl. E.. E..
A.. A.. C.. C.. Cc. G.. E.. Ej.
F.. Aj. C.. Cp2 Cp2 C.. E.. E..
Fi. Cx3 C.. C.. C.. C.. C.. Ej.
Fi. Cx3 C.. C.. Bv1 Bv1 Bv1 B..
F.. F.. F.. B.. B.. B.. B.. B..
person G Ginger m
person M Mrs_Claus f hat
person N Noel m
person J Juniper f
person T Tinsel m glasses,scarf
person S Santa m scarf
person V Vixen f hat,scarf
silent ? Toy_drum m
barred animals V B C off i
clue G is line col m
clue M dir J 1 1
clue M is in E
clue N alonewith J
clue N is line row j
clue J only beside p
clue T alone
clue S is not in D
clue V dir G -1 1
clue V is line row m
clue V is border
extra G is line row x
extra M is line row p
extra N is line row i
extra J is in A|C
extra J is line col p
extra T is in B|D
extra T is in D|E
extra S is in C|G
extra S is in F|G
solution G=1:7:1 M=1:5:7 N=1:6:3 J=1:4:4 T=1:3:5 S=1:1:6 V=1:2:8 ?=1:8:2
''',
  ),
  FrozenBookCase(
    number: 71,
    id: 'book-christmas-08-71',
    tier: 'easy',
    size: '6x6',
    sha256: '39c0ea1e6cdbe8e1b479911318122c9a1a557f39b3f590ed94fd07571469ed87',
    text: '''
case book-christmas-08-71
title The Tiny Present in the Island
setting frozenlake
lost present
area A Shore
area B Warming Hut
area C Island
area D Jetty
area E Open Ice
kind e sit sleigh
kind g sit log
kind f block fireplace
kind 2 block rock
kind c block crate
kind i block ice hole
grid Frozen_Lake 6 6
C2. D.. Dc. D.. E.. E..
C.. D.. Dc. D.. Ei. E..
C.. D.. D.. E.. E.. Ei.
C2. A.. Ae1 Ag. B.. B..
C.. A.. Ae1 A.. B.. B..
A.. A.. A.. A.. Bf. B..
person N Noel m
person P Pebble f
person S Santa m
person V Vixen f
person J Juniper f
silent ? Present m
barred animals V B off e
clue N is on g
clue P is in B
clue S is beside 2
clue V is col 3
clue J is col 6
clue J is beside f
extra P is row 5
solution N=1:4:4 P=1:5:5 S=1:2:1 V=1:3:3 J=1:6:6 ?=1:1:2
''',
  ),
  FrozenBookCase(
    number: 72,
    id: 'book-christmas-08-73',
    tier: 'easy',
    size: '6x6',
    sha256: '294a02c2bec65e3fcce23a745ea54d0bc1e19890b55a90c3ff1117273fa7e052',
    text: '''
case book-christmas-08-73
title The Tiny Sleigh Bell in the Jetty
setting frozenlake
lost bell
area A Warming Hut
area B Jetty
area C Open Ice
area D Fishing Hut
area E Island
kind f block fireplace
kind 6 block long table
kind a block table
kind b sit bench
kind i block ice hole
kind t sit stool
kind 3 block big rock
grid Frozen_Lake 6 6
C.. C.. D.. D.. Dt. E32
Ci. C.. D.. Dt. D.. E32
B.. B.. B.. Aa. E.. E..
B.. B.. A.. A.. A.. A61
B.. B.. A.. A.. A.. A61
Bb. Bb. Af. A.. A.. A..
person D Dasher m
person V Vixen f
person T Tinsel m
person N Noel m
person F Frosty m
silent ? Bell m
barred animals DV A D off b t
barred outdoors F A D
clue D is row 4
clue V is in E
clue T is row 2
clue T is beside t
clue N is row 5
clue N is beside f
clue F is in C
clue F is col 2
solution D=1:4:1 V=1:3:6 T=1:2:5 N=1:5:3 F=1:1:2 ?=1:6:4
''',
  ),
  FrozenBookCase(
    number: 73,
    id: 'book-christmas-08-74',
    tier: 'normal',
    size: '6x6',
    sha256: 'c74be1c2f475007ed391185f4e8c7b5d0aceb935febecc3ee3e31e3bc11629a5',
    text: '''
case book-christmas-08-74
title The Tiny Mitten in the Boat House
setting frozenlake
lost mitten
area A Warming Hut
area B Open Ice
area C Shore
area D Fishing Hut
area E Boat House
kind f block fireplace
kind 6 block long table
kind m sit armchair
kind i block ice hole
kind e sit sleigh
kind a block table
kind t sit stool
kind 0 sit canoe
kind c block crate
grid Frozen_Lake 6 6
A.. A.. A.. Am. A.. A..
A.. Af. A.. A61 Da. Dt.
Bi. E.. E.. A61 A.. D..
B.. E.. E.. C.. C.. C..
B.. E03 E03 E.. Ec. Ce2
E.. E.. E.. E.. C.. Ce2
person F Frosty m
person G Ginger m
person V Vixen f
person D Dasher m
person P Pebble f
silent ? Mitten m
barred animals VD A D off m e t 0
barred outdoors F A D E off e 0
clue F is beside i
clue G offset P * -3
clue V alone
clue D is not beside c
clue P is in C
extra G is in A
extra G is col 3
extra V is col 2
extra D only beside e
extra P is on e
solution F=1:4:1 G=1:2:3 V=1:3:2 D=1:6:5 P=1:5:6 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 74,
    id: 'book-christmas-08-75',
    tier: 'normal',
    size: '7x7',
    sha256: '2e219a5326d93f9a9645d42a2324ac7b07c15980e6d00113d8e7d835e7762926',
    text: '''
case book-christmas-08-75
title The Tiny Candy Cane in the Shore
setting frozenlake
lost candy_cane
area A Fishing Hut
area B Shore
area C Warming Hut
area D Open Ice
area E Island
area F Boat House
kind t sit stool
kind c block crate
kind e sit sleigh
kind f block fireplace
kind i block ice hole
kind 3 block big rock
kind 0 sit canoe
grid Frozen_Lake 7 7
C.. A.. A.. A.. A.. A.. Di.
C.. Cf. A.. A.. A.. At. D..
B.. A.. A.. A.. A.. A.. D..
B.. B.. A.. Ac. A.. D.. Di.
B.. B.. E.. Ac. At. D.. D..
Be1 Be1 E32 E32 F.. F03 F..
B.. E.. E.. E.. F.. F03 F..
person B Blitzen m
person P Pebble f
person N Noel m
person V Vixen f
person G Ginger m
person F Frosty m
silent ? Candy_cane m
barred animals BV A C off t e 0
barred outdoors F A C F off e 0
clue B is row 2
clue P offset B -1 *
clue P is line col t
clue N is in B
clue V is beside e
clue V is border
clue G is on 0
clue F is col 4
extra P is row 1
extra N is line row i
solution B=1:2:7 P=1:1:5 N=1:4:2 V=1:5:1 G=1:6:6 F=1:7:4 ?=1:3:3
''',
  ),
  FrozenBookCase(
    number: 75,
    id: 'book-christmas-08-76',
    tier: 'normal',
    size: '7x7',
    sha256: '2e10ddae2aa5361ac20ce4d0400ab1d39667b916a66427f8c3628f56021756d7',
    text: '''
case book-christmas-08-76
title The Tiny Snow Globe in the Warming Hut
setting frozenlake
lost snow_globe
area A Shore
area B Island
area C Warming Hut
area D Open Ice
area E Boat House
area F Fishing Hut
kind e sit sleigh
kind g sit log
kind 3 block big rock
kind f block fireplace
kind i block ice hole
kind z sit boat
kind v sit corner bench
kind a block table
kind t sit stool
grid Frozen_Lake 7 7
B32 B32 B.. A.. A.. A.. A..
B.. D.. B.. F.. F.. Ae1 Ae1
D.. D.. F.. F.. Fv4 A.. A..
Di. E.. Cf. Fv4 Fv4 A.. A..
Ez3 E.. C.. F.. A.. A.. A..
Ez3 E.. F.. Fa. Ag. A.. Ag.
E.. E.. E.. Ft. A.. A.. A..
person P Pebble f
person C Comet m
person T Tinsel m
person F Frosty m
person M Mrs_Claus f
person S Santa m
silent ? Snow_globe m
barred animals C C F off e z v t
barred outdoors F C E F off e z
clue P only on t
clue C alone
clue T is beside g
clue F offset P -1 *
clue M is line row e
clue S is on v
clue S is row 3
extra C is not border
extra C is line row i
extra T is line row z
extra T is line col g
extra F is line row g
extra M is in B
solution P=1:7:4 C=1:4:2 T=1:5:7 F=1:6:6 M=1:2:1 S=1:3:5 ?=1:1:3
''',
  ),
  FrozenBookCase(
    number: 76,
    id: 'book-christmas-08-77',
    tier: 'normal',
    size: '7x7',
    sha256: '7d23b7de01ada36fa6df6f47fac5c80f24d4abed476ba7af58c9835ed00b6096',
    text: '''
case book-christmas-08-77
title The Tiny Stocking in the Warming Hut
setting frozenlake
lost stocking
area A Jetty
area B Island
area C Fishing Hut
area D Warming Hut
area E Shore
area F Open Ice
kind c block crate
kind b sit bench
kind w block fence
kind 3 block big rock
kind o block stove
kind f block fireplace
kind d block pine tree
kind i block ice hole
grid Frozen_Lake 7 7
A.. C.. Co. C.. B.. B.. B..
A.. A.. B32 B32 B.. Ac. A..
A.. A.. A.. A.. A.. Ac. A..
F.. A.. A.. Ab. Aw1 Aw1 Aw1
F.. D.. Df. D.. Ed. E.. E..
F.. D.. Fi. E.. E.. E.. E..
F.. Fi. F.. E.. Ed. E.. E..
open Frozen_Lake 4 4 S door
open Frozen_Lake 6 2 W door
person B Blitzen m
person T Tinsel m
person D Dasher m
person F Frosty m
person J Juniper f
person V Vixen f
silent ? Stocking m
barred animals BDV C D off b
barred outdoors F C D
clue B is front door
clue T is not beside i
clue D is in E
clue F is on b
clue J is in A
clue J is border
clue V is beside w
extra T is beside o
extra D is beside d
extra D is line col w
extra J is beside c
solution B=1:6:1 T=1:1:2 D=1:5:6 F=1:4:4 J=1:2:7 V=1:3:5 ?=1:7:3
''',
  ),
  FrozenBookCase(
    number: 77,
    id: 'book-christmas-08-78',
    tier: 'hard',
    size: '7x7',
    sha256: '5b4f53bb92e9484421e4a534efd75852ffb6bfedd6a963857e1f030458da9488',
    text: '''
case book-christmas-08-78
title The Tiny Wreath in the Island
setting frozenlake
lost wreath
area A Open Ice
area B Boat House
area C Warming Hut
area D Jetty
area E Island
area F Fishing Hut
kind i block ice hole
kind 0 sit canoe
kind c block crate
kind y block barrel
kind f block fireplace
kind v sit corner bench
kind 2 block rock
kind a block table
kind t sit stool
grid Frozen_Lake 7 7
D.. D.. D.. Dv2 Dv2 D.. Ft.
Ai. A.. D.. Dv2 D.. F.. Fa.
A.. A.. Bc. B.. F.. F.. F..
Ai. By. B.. B.. B.. B.. B..
A.. B.. B.. B.. B.. B.. B..
B.. Bc. B.. B.. B.. E2. Cf.
B.. B.. B01 B01 E.. E.. C..
person C Comet m glasses
person P Pebble f
person D Dasher m hat,scarf
person G Ginger m hat,glasses,scarf
person S Santa m hat,glasses
person N Noel m glasses,scarf
silent ? Wreath m
barred animals CD C F off 0 v t
clue C is line col y
clue P is line col v
clue D is row 5
clue G only beside 0
clue S alonewith P G
clue N is in A|C
extra C is border
extra P is line col 0
extra P is line row c
extra D is areacorner
extra G is line row 2
extra S is in B|E
extra S is in A|B
solution C=1:1:2 P=1:3:4 D=1:5:1 G=1:6:3 S=1:4:6 N=1:7:7 ?=1:2:5
''',
  ),
  FrozenBookCase(
    number: 78,
    id: 'book-christmas-08-79',
    tier: 'hard',
    size: '7x7',
    sha256: '97a20989d854e80fdb32d368540dd7b8969a9474afe813782329923dfa0c409b',
    text: '''
case book-christmas-08-79
title The Tiny Toy Train in the Shore
setting frozenlake
lost toy_train
area A Fishing Hut
area B Jetty
area C Open Ice
area D Shore
area E Warming Hut
area F Island
kind t sit stool
kind b sit bench
kind c block crate
kind i block ice hole
kind h block reeds
kind g sit log
kind f block fireplace
kind n block snow pile
grid Frozen_Lake 7 7
C.. Ci. C.. C.. E.. E.. Ef.
C.. C.. C.. C.. F.. E.. E..
C.. C.. Ci. Ch1 F.. At. At.
C.. C.. Ch1 Ch1 Fn. A.. A..
C.. C.. B.. B.. B.. A.. A..
Bc. Bb. B.. B.. B.. D.. D..
B.. Bb. B.. B.. D.. Dg. D..
open Frozen_Lake 4 6 W door
open Frozen_Lake 5 6 S door
person F Frosty m
person V Vixen f hat
person D Dasher m glasses,scarf
person S Santa m glasses,scarf
person B Blitzen m scarf
person T Tinsel m
silent ? Toy_train m
barred animals VDB A E off t b
barred outdoors F A E
clue F is row 4
clue V is line col b
clue D is beside b
clue D is line row c
clue S alone
clue B others scarf 1
clue T is front door
extra V is beside i
extra S is in B|E
extra S is in D|E
extra B is in B
extra T is in A
solution F=1:4:1 V=1:2:2 D=1:6:3 S=1:1:5 B=1:7:4 T=1:5:6 ?=1:3:7
''',
  ),
  FrozenBookCase(
    number: 79,
    id: 'book-christmas-08-80',
    tier: 'hard',
    size: '8x8',
    sha256: '9902e99ce0b647f177a8a772fc4307076bda9e354d4363ad4015f0684456cf18',
    text: '''
case book-christmas-08-80
title The Tiny Toy Drum in the Jetty
setting frozenlake
lost toy_drum
area A Boat House
area B Shore
area C Open Ice
area D Fishing Hut
area E Warming Hut
area F Island
area G Jetty
kind 0 sit canoe
kind d block pine tree
kind i block ice hole
kind p block snow bank
kind s sit sledge
kind t sit stool
kind f block fireplace
kind g sit log
kind l block lantern
grid Frozen_Lake 8 8
D.. D.. E.. E.. E.. B.. B.. Bd.
D.. D.. Ef. E.. E.. B.. Bd. B..
D.. D.. D.. Dt. C.. B.. A.. A..
D.. D.. C.. Ci. C.. C.. A.. A01
D.. Dt. C.. F.. F.. C.. C.. A01
C.. Cp2 Ci. F.. Fg. C.. C.. A..
C.. Cp2 C.. F.. Fg. C.. Cs. Gl.
C.. C.. Gl. G.. G.. G.. G.. G..
open Frozen_Lake 3 1 W window
open Frozen_Lake 1 4 N window
open Frozen_Lake 3 8 E window
person D Dasher m
person S Santa m scarf
person M Mrs_Claus f scarf
person T Tinsel m hat,glasses,scarf
person V Vixen f hat,glasses,scarf
person N Noel m
person P Pebble f
silent ? Toy_drum m
barred animals DV D E off 0 s t
clue D only beside s
clue S others any 1
clue S is front window
clue M is col 4
clue T is corner
clue V dir M 1 1
clue N is beside t
clue P is line row t
clue P is in A|F
extra S is in A|D
extra M is in B|E
extra T is in D|G
extra V is in B|G
extra V is in A|B
extra N is not border
extra P is in C|F
solution D=1:6:7 S=1:3:1 M=1:1:4 T=1:8:8 V=1:2:6 N=1:4:2 P=1:5:5 ?=1:7:3
''',
  ),
  FrozenBookCase(
    number: 80,
    id: 'book-christmas-08-72',
    tier: 'easy',
    size: '6x6',
    sha256: '83476cbfb3f5735d7d74743868d46a94fe660163647ac978469564a295949116',
    text: '''
case book-christmas-08-72
title The Tiny Star in the Warming Hut
setting frozenlake
lost star
area A Island
area B Open Ice
area C Jetty
area D Shore
area E Warming Hut
kind n block snow pile
kind i block ice hole
kind v sit corner bench
kind e sit sleigh
kind f block fireplace
grid Frozen_Lake 6 6
D.. D.. De2 B.. B.. B..
D.. D.. De2 B.. Bn. B..
D.. Ef. D.. Bi. B.. B..
A.. E.. E.. Bi. C.. C..
An. A.. Cv1 C.. C.. C..
A.. A.. Cv1 Cv1 C.. C..
person J Juniper f
person B Blitzen m
person S Santa m
person C Comet m
person N Noel m
silent ? Star m
barred animals BC E off v e
clue J is on v
clue B is row 3
clue S is beside f
clue C is beside v
clue C is row 6
clue N is in D
clue N is corner
extra J is col 3
extra B is in B
solution J=1:5:3 B=1:3:6 S=1:4:2 C=1:6:5 N=1:1:1 ?=1:2:4
''',
  ),
  FrozenBookCase(
    number: 81,
    id: 'book-christmas-09-81',
    tier: 'easy',
    size: '6x6',
    sha256: '01ad886de91994de2c7429f57c319040239da7838896290272268877175dd14a',
    text: '''
case book-christmas-09-81
title The Curious Present in the Garage
setting grandma
lost present
area A Garage
area B Living Room
area C Hall
area D Bathroom
area E Bedroom
kind a sit car
kind d sit sofa
kind e sit armchair
kind t block table
kind w block wardrobe
kind z sit bathtub
kind b sit bed
kind c sit chair
grid Grandma's_House 6 6
A.. Aa1 D.. D.. D.. Dz4
A.. Aa1 B.. C.. C.. Dz4
B.. A.. Bd2 Cw3 E.. E..
B.. Be. Bd2 Cw3 Ec. E..
Bt. B.. B.. B.. Eb5 Eb5
B.. B.. E.. E.. E.. E..
person N Noel m
person B Blitzen m
person T Tinsel m
person G Ginger m
person P Pebble f
silent ? Present m
barred animals B B C D E off a d e z b c
clue N is row 1
clue N is on a
clue B is in A
clue T is beside e
clue G is in B
clue P is beside b
clue P is col 6
extra B is col 1
extra T is row 4
extra G is row 5
solution N=1:1:2 B=1:2:1 T=1:4:3 G=1:5:4 P=1:6:6 ?=1:3:5
''',
  ),
  FrozenBookCase(
    number: 82,
    id: 'book-christmas-09-82',
    tier: 'easy',
    size: '6x6',
    sha256: '2274f4b0f10f210e335fb72c3d994b5a092a29a4df61ef7eadb6380bf54ca7d3',
    text: '''
case book-christmas-09-82
title The Curious Star in the Garage
setting grandma
lost star
area A Snowy Garden
area B Bedroom
area C Hall
area D Garage
area E Bathroom
kind 3 block pine tree
kind b sit bed
kind r sit rug
kind q block bookshelf
kind a sit car
kind z sit bathtub
grid Grandma's_House 6 6
E.. E.. B.. Bb1 Bb1 B..
E.. E.. B.. B.. B.. B..
Ez3 Ez3 E.. Br. D.. B..
A.. A.. A3. Da2 Da2 D..
A.. A3. C.. C.. D.. D..
A.. A.. A.. Cq. C.. C..
person D Dasher m
person N Noel m
person M Mrs_Claus f
person V Vixen f
person J Juniper f
silent ? Star m
barred animals DV B C E off b a z
clue D is in D
clue N is beside r
clue M is in E
clue V is col 6
clue J is col 1
clue J is beside 3
extra D is col 5
extra M is row 1
solution D=1:3:5 N=1:2:4 M=1:1:2 V=1:4:6 J=1:5:1 ?=1:6:3
''',
  ),
  FrozenBookCase(
    number: 83,
    id: 'book-christmas-09-84',
    tier: 'normal',
    size: '6x6',
    sha256: '37f2a859782d2e87afe59cde1baac7e21dd4661968ee50484fc56113087c5677',
    text: '''
case book-christmas-09-84
title The Curious Mitten in the Garage
setting grandma
lost mitten
area A Kitchen
area B Garage
area C Living Room
area D Hall
area E Snowy Garden
kind n block corner counter
kind c sit chair
kind a sit car
kind g sit long sofa
kind r sit rug
kind p block plant
kind 3 block pine tree
grid Grandma's_House 6 6
Cg3 Cr. A.. Ac. D.. Dp.
Cg3 Cr. An1 An1 B.. Ba2
Cg3 C.. A.. An1 B.. Ba2
C.. C.. A.. A.. A.. A..
C.. C.. C.. E.. E3. A..
C.. C.. C.. E3. E.. E..
person S Santa m
person B Blitzen m
person P Pebble f
person M Mrs_Claus f
person T Tinsel m
silent ? Mitten m
barred animals B A C D off c a g
clue S is row 5
clue B dir S 1 -1
clue P is line row c
clue M is not on r
clue M is beside g
clue T is in A
extra S is border
extra B only beside 3
extra P is line row g
extra P is line row r
extra T is row 4
extra T is not border
solution S=1:5:6 B=1:6:5 P=1:1:3 M=1:3:2 T=1:4:4 ?=1:2:1
''',
  ),
  FrozenBookCase(
    number: 84,
    id: 'book-christmas-09-85',
    tier: 'normal',
    size: '7x7',
    sha256: '0cf1ffb96e25bc43e1124a69e475345ef2e677c96be41d1809bb4b1abbd79e30',
    text: '''
case book-christmas-09-85
title The Curious Candy Cane in the Kitchen
setting grandma
lost candy_cane
area A Snowy Garden
area B Kitchen
area C Bedroom
area D Garage
area E Bathroom
area F Living Room
kind c sit chair
kind n block corner counter
kind b sit bed
kind a sit car
kind 5 block crate
kind z sit bathtub
kind g sit long sofa
kind r sit rug
kind 2 block fir tree
grid Grandma's_House 7 7
F.. F.. F.. F.. B.. B.. B..
Fr. Fg5 Fg5 Fg5 Bn1 Bn1 B..
F.. F2. F.. F.. B.. Bn1 D..
F.. C.. Cb2 C.. C.. C.. Da3
F.. A.. Cb2 D.. D.. D.. Da3
F.. A.. A.. E.. Ez4 D.. D5.
A.. Ac. A.. E.. Ez4 E.. D..
person T Tinsel m
person D Dasher m
person C Comet m
person B Blitzen m
person M Mrs_Claus f
person V Vixen f
silent ? Candy_cane m
barred animals DCBV B C E F off c b a z g
clue T only beside b
clue D is not on r
clue C is line row b
clue B offset D * -1
clue M is beside 2
clue V is corner
extra D is beside a
extra C is line col n
extra B is line row z
extra B is areacorner
extra M is not border
solution T=1:4:4 D=1:3:7 C=1:5:5 B=1:6:6 M=1:2:2 V=1:7:1 ?=1:1:3
''',
  ),
  FrozenBookCase(
    number: 85,
    id: 'book-christmas-09-86',
    tier: 'normal',
    size: '7x7',
    sha256: 'cf3aafd7ba82c17ec1fecb0c5c180da393c00cc968b48873556f036ea7fbb28d',
    text: '''
case book-christmas-09-86
title The Curious Snow Globe in the Snowy Garden
setting grandma
lost snow_globe
area A Bedroom
area B Kitchen
area C Living Room
area D Snowy Garden
area E Hall
area F Garage
kind b sit bed
kind n block corner counter
kind g sit long sofa
kind e sit armchair
kind 4 block snow pile
kind q block bookshelf
kind a sit car
grid Grandma's_House 7 7
Fa4 F.. F.. F.. Eq. Eq. D..
Fa4 F.. F.. F.. E.. E.. D..
B.. B.. C.. C.. E.. E.. D..
B.. B.. B.. C.. Ce. C.. D4.
Bn2 B.. B.. C.. Cg3 Cg3 Cg3
Bn2 Bn2 Ab1 C.. A.. A.. C..
A.. A.. Ab1 A.. A.. A.. C..
person D Dasher m
person V Vixen f
person G Ginger m
person J Juniper f
person B Blitzen m
person S Santa m
silent ? Snow_globe m
barred animals DVB A B C E off b g e a
clue D is not on b
clue V is in F
clue G is on g
clue G is col 6
clue J is border
clue B is line col b
clue S is beside e
clue S offset V 3 *
extra D is row 3
extra V is line row q
extra V is line col n
extra J is line row b
extra J is areacorner
extra S is line row 4
solution D=1:3:7 V=1:1:2 G=1:5:6 J=1:7:1 B=1:2:3 S=1:4:4 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 86,
    id: 'book-christmas-09-87',
    tier: 'normal',
    size: '7x7',
    sha256: '404846b168bb9f4b19a3d58d06649343d5f9912a6aa11c56fffe88bc1073caea',
    text: '''
case book-christmas-09-87
title The Curious Stocking in the Bedroom
setting grandma
lost stocking
area A Hall
area B Garage
area C Bedroom
area D Snowy Garden
area E Kitchen
area F Bathroom
kind p block plant
kind a sit car
kind b sit bed
kind c sit chair
kind 8 sit sledge
kind k block kitchen worktop
kind t block table
kind z sit bathtub
grid Grandma's_House 7 7
D.. C.. C.. C.. F.. F.. F..
D.. Cb2 Cb2 B.. B.. Fz4 Fz4
Dc. D.. B.. B.. B.. A.. Ap.
D.. D.. B.. B.. B.. Ek3 A..
D.. D.. Ba1 E.. E.. Ek3 E..
D8. Dc. Ba1 E.. E.. E.. E..
D8. D.. E.. E.. E.. Ec. Et.
open Grandma's_House 2 4 N door
open Grandma's_House 2 5 E door
open Grandma's_House 4 7 S door
open Grandma's_House 7 2 E door
person D Dasher m
person P Pebble f
person C Comet m
person V Vixen f
person J Juniper f
person T Tinsel m
silent ? Stocking m
barred animals DCV A C E F off a b c 8 z
clue D offset C 2 *
clue D is col 5
clue P is in C
clue P is front door
clue C is not beside t
clue V is line row a
clue J is line col p
clue T alone
extra C is border
extra V is not border
extra J is in E
extra T is row 3
extra T is line row c
solution D=1:4:5 P=1:1:4 C=1:2:1 V=1:5:2 J=1:6:7 T=1:3:6 ?=1:7:3
''',
  ),
  FrozenBookCase(
    number: 87,
    id: 'book-christmas-09-88',
    tier: 'hard',
    size: '7x7',
    sha256: 'bb7e3b5ce7b5283c4e5ea99efe448f6c1cae5225574316141356997ba69d4e92',
    text: '''
case book-christmas-09-88
title The Curious Wreath in the Bedroom
setting grandma
lost wreath
area A Kitchen
area B Garage
area C Bathroom
area D Hall
area E Living Room
area F Bedroom
kind k block kitchen worktop
kind a sit car
kind z sit bathtub
kind q block bookshelf
kind g sit long sofa
kind e sit armchair
kind 2 block fir tree
kind b sit bed
grid Grandma's_House 7 7
D.. D.. D.. Dq. F.. E.. E..
A.. A.. A.. F.. F.. E.. E2.
Ak1 A.. A.. Fb5 Fb5 E.. E..
Ak1 A.. F.. F.. F.. E.. Eg4
C.. C.. Ba2 B.. E.. E.. Eg4
C.. Cz3 Ba2 B.. B.. E.. Eg4
C.. Cz3 B.. B.. B.. E.. Ee.
person G Ginger m hat,glasses
person M Mrs_Claus f hat,scarf
person P Pebble f hat
person S Santa m hat
person V Vixen f hat
person T Tinsel m hat,scarf
silent ? Wreath m
barred animals V A C D E F off a z g e b
clue G is in C|D
clue M is line col q
clue P is row 6
clue S is line col k
clue S is in C|F
clue V others hat 1
clue V is line col b
clue T is on g
clue * count 1 on b
extra G is in D|E
extra M is line row k
extra P is in B|E
extra P is line row g
extra S is line row a
solution G=1:1:2 M=1:3:4 P=1:6:3 S=1:5:1 V=1:7:5 T=1:4:7 ?=1:2:6
''',
  ),
  FrozenBookCase(
    number: 88,
    id: 'book-christmas-09-89',
    tier: 'hard',
    size: '8x8',
    sha256: 'd1321e680aaf5657ed74a580cb517ee6f7c9bdde0e86c30407ecd3dbe6cb3ea2',
    text: '''
case book-christmas-09-89
title The Curious Toy Train in the Bedroom
setting grandma
lost toy_train
area A Bedroom
area B Hall
area C Garage
area D Kitchen
area E Living Room
area F Bathroom
area G Snowy Garden
kind b sit bed
kind c sit chair
kind r sit rug
kind a sit car
kind 8 sit sledge
kind k block kitchen worktop
kind g sit long sofa
kind e sit armchair
kind z sit bathtub
kind 4 block snow pile
grid Grandma's_House 8 8
A.. A.. A.. A.. Ac. Eg4 F.. Fz5
A.. A.. Ab1 Ab1 A.. Eg4 Ee. Fz5
C.. C.. C.. C.. E.. Eg4 F.. F..
Ca2 Ca2 C.. C.. E.. G.. G.. G..
C.. C.. C8. E.. E.. G.. G4. G..
Dk3 D.. D.. E.. G4. G.. B.. B..
Dk3 D.. D.. E.. E.. E.. Br. B..
D.. D.. D.. E.. E.. E.. B.. Br.
person G Ginger m
person F Frosty m glasses,scarf
person V Vixen f scarf
person B Blitzen m hat
person J Juniper f hat
person S Santa m
person M Mrs_Claus f hat
silent ? Toy_train m
barred animals VB A B D E F off b c a 8 g e z
barred outdoors F A B C D E F off a
clue G dir F 1 -1
clue F is line col e
clue V dir J 1 -1
clue V is col 2
clue B is areacorner
clue B alonewith F
clue J is in A|D
clue S is beside c
clue S is row 1
clue M is line row 4
extra G is col 6
extra G is in B|E
extra B is in E|G
extra J is line row e
extra J is beside b
extra M is in D|F
solution G=1:7:6 F=1:4:7 V=1:3:2 B=1:5:8 J=1:2:5 S=1:1:4 M=1:6:3 ?=1:8:1
''',
  ),
  FrozenBookCase(
    number: 89,
    id: 'book-christmas-09-90',
    tier: 'hard',
    size: '8x8',
    sha256: '11dd4dbca14a8232b6bc9608a655bd834b8093340397ed70c6513d4994e08787',
    text: '''
case book-christmas-09-90
title The Curious Toy Drum in the Garage
setting grandma
lost toy_drum
area A Bathroom
area B Snowy Garden
area C Kitchen
area D Hall
area E Living Room
area F Bedroom
area G Garage
kind z sit bathtub
kind 8 sit sledge
kind k block kitchen worktop
kind s block shelf
kind p block plant
kind g sit long sofa
kind e sit armchair
kind b sit bed
kind a sit car
grid Grandma's_House 8 8
E.. E.. Az1 Az1 A.. G.. G.. G..
E.. E.. E.. A.. A.. A.. D.. G..
Ee. E.. E.. A.. Dp. D.. Dp. Ga5
Eg3 Eg3 Eg3 D.. D.. D.. Cs. Ga5
E.. E.. E.. F.. C.. C.. C.. G..
E.. E.. F.. F.. C.. C.. C.. C..
E.. E.. F.. Fb4 Fb4 Ck2 Ck2 Cs.
B.. B.. B8. B.. F.. F.. C.. C..
person N Noel m
person B Blitzen m hat
person P Pebble f hat,scarf
person C Comet m hat,glasses,scarf
person S Santa m scarf
person T Tinsel m
person G Ginger m
silent ? Toy_drum m
barred animals BC A C D E F off z 8 g e b a
clue N only beside b
clue B is line col k
clue P is col 7
clue C offset N * 1
clue S is not border
clue S others m 1
clue T is on e
clue T notwith S
clue G offset N -1 *
extra N is line col z
extra P is areacorner
extra C is beside 8
extra S is in C|G
extra G is beside s
solution N=1:7:3 B=1:1:6 P=1:2:7 C=1:8:4 S=1:5:5 T=1:3:1 G=1:6:8 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 90,
    id: 'book-christmas-09-83',
    tier: 'easy',
    size: '6x6',
    sha256: '2ccc16b9eb3f0f3e4fa58426ab870c39f0601079deb8c18b583681f86b07998b',
    text: '''
case book-christmas-09-83
title The Curious Sleigh Bell in the Snowy Garden
setting grandma
lost bell
area A Bathroom
area B Snowy Garden
area C Garage
area D Kitchen
area E Hall
kind z sit bathtub
kind c sit chair
kind a sit car
kind k block kitchen worktop
kind r sit rug
grid Grandma's_House 6 6
A.. Az1 B.. Bc. B.. B..
A.. Az1 C.. C.. C.. C..
A.. C.. Ca2 Ca2 C.. C..
A.. Dk3 D.. D.. D.. D..
D.. Dk3 Dc. D.. D.. D..
D.. D.. D.. Er. E.. D..
person G Ginger m
person S Santa m
person B Blitzen m
person P Pebble f
person N Noel m
silent ? Bell m
barred animals B A D E off z c a
clue G is on c
clue S is in A
clue S is row 2
clue B is col 2
clue P is beside r
clue N is corner
extra N is col 6
solution G=1:5:3 S=1:2:1 B=1:3:2 P=1:6:5 N=1:1:6 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 91,
    id: 'book-christmas-10-91',
    tier: 'easy',
    size: '6x6',
    sha256: 'a9d448de9964fbb175a6a6765105895a7830456c173027d7f09c70ee9aaf8671',
    text: '''
case book-christmas-10-91
title The Mysterious Present in the Dining Car
setting snowtrain
lost present
area A Second Class
area B Dining Car
area C Luggage Car
area D Engine
area E First Class
kind c sit seat
kind r block dining table
kind v block sack
kind a block trunk stack
kind i block control desk
kind y sit seat pair table
kind t block table
grid Snow_Train 6 6
Ca1 C.. C.. Ey3 D.. Di.
Ca1 C.. C.. Ey3 E.. D..
C.. C.. Cv. Et. Br. B..
E.. Ey2 E.. E.. B.. B..
E.. Ey2 E.. E.. A.. A..
E.. E.. E.. A.. Ac. A..
person S Santa m
person J Juniper f
person G Ginger m
person P Pebble f
person M Mrs_Claus f
silent ? Present m
clue S is beside v
clue J is in C
clue G is in A
clue P is row 6
clue P is beside y
clue M is beside r
extra J is beside a
extra G is col 6
solution S=1:2:3 J=1:3:1 G=1:5:6 P=1:6:2 M=1:4:5 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 92,
    id: 'book-christmas-10-93',
    tier: 'normal',
    size: '7x7',
    sha256: '116df30a1ffc7d3ee6e0f545cb7cdfe08211fcf404f093cd8bc57d34fbb14ed7',
    text: '''
case book-christmas-10-93
title The Mysterious Sleigh Bell in the Second Class
setting snowtrain
lost bell
area A Dining Car
area B Second Class
area C Luggage Car
area D First Class
area E Engine
area F Sleeper
kind g block long table
kind f block serving trolley
kind y sit seat pair table
kind z block luggage rack
kind l block suitcase
kind c sit seat
kind h block clothes rack
kind i block control desk
kind x sit bunk berth
grid Snow_Train 7 7
D.. Dc. Dh3 Dh3 D.. D.. D..
D.. D.. D.. B.. Bz. B.. D..
D.. B.. B.. B.. By2 By2 B..
C.. Cl. A.. Af. A.. A.. F..
Cl. A.. A.. A.. Fx4 Fx4 F..
C.. A.. A.. A.. A.. E.. E..
C.. A.. A.. Ag1 Ag1 Ei. E..
open Snow_Train 2 4 W door
open Snow_Train 7 2 W door
open Snow_Train 5 4 E door
open Snow_Train 7 5 E door
person N Noel m
person G Ginger m
person J Juniper f
person M Mrs_Claus f
person P Pebble f
person S Santa m
silent ? Bell m
clue N is not beside g
clue G offset N 2 *
clue G is not beside y
clue J is beside c
clue M is line col z
clue P offset G 3 *
clue P is line col y
clue S is not in A
clue S is front door
extra N is col 7
extra N is in D
extra G is line row y
extra M is in A
extra P is row 6
solution N=1:1:7 G=1:3:3 J=1:2:2 M=1:4:5 P=1:6:6 S=1:7:1 ?=1:5:4
''',
  ),
  FrozenBookCase(
    number: 93,
    id: 'book-christmas-10-94',
    tier: 'normal',
    size: '7x7',
    sha256: 'f13862003da20b1d30f66b846352d549ea06a207dc26d3f7280f1e8efd904b5c',
    text: '''
case book-christmas-10-94
title The Mysterious Mitten in the Luggage Car
setting snowtrain
lost mitten
area A Dining Car
area B First Class
area C Luggage Car
area D Second Class
area E Engine
area F Sleeper
kind g block long table
kind s block fir tree
kind c sit seat
kind z block luggage rack
kind y sit seat pair table
kind l block suitcase
kind i block control desk
kind q block control console
kind x sit bunk berth
grid Snow_Train 7 7
F.. Fx4 Fx4 E.. C.. C.. C..
F.. F.. F.. E.. Ei. C.. Cz.
F.. F.. Fl. E.. E.. E.. E..
A.. B.. Bc. B.. D.. E.. E..
As. Ag1 D.. D.. D.. Eq3 Eq3
A.. Ag1 Dy2 Dy2 Dl. D.. D..
A.. A.. A.. D.. Dc. Dc. D..
open Snow_Train 1 5 S door
open Snow_Train 4 1 E door
open Snow_Train 4 3 N door
open Snow_Train 4 4 E door
open Snow_Train 4 5 N door
open Snow_Train 5 2 E door
person M Mrs_Claus f
person S Santa m
person P Pebble f
person G Ginger m
person N Noel m
person J Juniper f
silent ? Mitten m
clue M is line col g
clue S is on c
clue P is line col x
clue G is in A
clue N is beside q
clue N alone
clue J is front door
extra M is in F
extra M is not border
extra S is row 7
extra P is beside l
extra G is beside g
extra J is line col i
solution M=1:3:2 S=1:7:6 P=1:2:3 G=1:6:1 N=1:4:7 J=1:1:5 ?=1:5:4
''',
  ),
  FrozenBookCase(
    number: 94,
    id: 'book-christmas-10-95',
    tier: 'normal',
    size: '7x7',
    sha256: '4e4c86bed71f9d5f873e5e8d63e9f73f9bd17905f1f204b6d657cc4ba6c9cd18',
    text: '''
case book-christmas-10-95
title The Mysterious Candy Cane in the First Class
setting snowtrain
lost candy_cane
area A Luggage Car
area B Second Class
area C Dining Car
area D Engine
area E First Class
area F Sleeper
kind l block suitcase
kind c sit seat
kind t block table
kind y sit seat pair table
kind i block control desk
kind q block control console
kind s block fir tree
kind x sit bunk berth
grid Snow_Train 7 7
Bc. B.. F.. F.. F.. F.. Fx4
B.. B.. B.. F.. F.. F.. Fx4
Al. A.. Di. Dq2 Fl. F.. F..
A.. A.. D.. Dq2 D.. Ey3 E..
Ct. A.. D.. D.. E.. Ey3 E..
C.. C.. Cy1 D.. E.. E.. Es.
C.. C.. Cy1 C.. C.. C.. C..
person J Juniper f
person T Tinsel m
person G Ginger m
person P Pebble f
person S Santa m
person N Noel m
silent ? Candy_cane m
clue J is beside l
clue J offset P * -3
clue T alone
clue G is line col c
clue P is beside y
clue S only beside i
clue N is beside x
extra J is in A
extra T is col 7
extra T is line row y
extra G is areacorner
extra P is row 5
extra N is border
solution J=1:3:2 T=1:7:7 G=1:2:1 P=1:5:5 S=1:4:3 N=1:1:6 ?=1:6:4
''',
  ),
  FrozenBookCase(
    number: 95,
    id: 'book-christmas-10-96',
    tier: 'normal',
    size: '7x7',
    sha256: '6c1121bfc2b7dcd34e599e84b1dc794a6d9d5b74e259b69a716e9c8e017d92c9',
    text: '''
case book-christmas-10-96
title The Precious Snow Globe in the Second Class
setting snowtrain
lost snow_globe
area A First Class
area B Dining Car
area C Luggage Car
area D Sleeper
area E Engine
area F Second Class
kind c sit seat
kind r block dining table
kind z block luggage rack
kind n sit mail sacks
kind x sit bunk berth
kind l block suitcase
kind i block control desk
kind q block control console
grid Snow_Train 7 7
Eq3 E.. E.. Dl. D.. D.. D..
Eq3 E.. F.. Fc. D.. D.. Dx2
E.. E.. Eq4 Ac. A.. D.. Dx2
E.. E.. Eq4 E.. A.. Cz. C..
E.. E.. E.. E.. C.. Cn1 Cz.
E.. E.. E.. B.. C.. Cn1 C..
Ei. Ec. Ei. Br. C.. C.. C..
person P Pebble f
person J Juniper f
person T Tinsel m
person M Mrs_Claus f
person G Ginger m
person S Santa m
silent ? Snow_globe m
clue P is in C
clue J alone
clue T is beside x
clue T is line col n
clue M is line col c
clue G dir J 0 -1
clue G is in B
clue S is not in E
extra P is line col z
extra P is border
extra J is in A
extra J is col 5
extra M is line row q
extra S is in F
solution P=1:7:7 J=1:4:5 T=1:3:6 M=1:1:2 G=1:6:4 S=1:2:3 ?=1:5:1
''',
  ),
  FrozenBookCase(
    number: 96,
    id: 'book-christmas-10-97',
    tier: 'normal',
    size: '7x7',
    sha256: 'c6c1fd968bb55f0f7b7d71b91cb3565dcdebf5e0f9a02a7c085d0d823cebe3b9',
    text: '''
case book-christmas-10-97
title The Mysterious Stocking in the Luggage Car
setting snowtrain
lost stocking
area A Dining Car
area B Luggage Car
area C Sleeper
area D Second Class
area E First Class
area F Engine
kind t block table
kind b block bar counter
kind z block luggage rack
kind n sit mail sacks
kind x sit bunk berth
kind y sit seat pair table
kind i block control desk
grid Snow_Train 7 7
D.. D.. Dy4 D.. D.. F.. F..
Bn2 Bn2 Dy4 D.. F.. F.. F..
B.. B.. B.. B.. B.. Fi. F..
C.. C.. B.. B.. Bz. B.. B..
Cx3 Cx3 C.. B.. B.. E.. E..
A.. Ab1 Ab1 A.. Bz. E.. E..
A.. A.. A.. At. E.. Ey5 Ey5
person P Pebble f
person J Juniper f
person N Noel m
person S Santa m
person G Ginger m
person M Mrs_Claus f
silent ? Stocking m
clue P is beside z
clue P is line col t
clue J is in B
clue N is not beside i
clue N is line row n
clue S only beside t
clue G is beside b
clue M is row 3
extra J is row 5
extra N is in F
extra G is line col x
extra M is line col b
solution P=1:4:4 J=1:5:5 N=1:2:7 S=1:7:3 G=1:6:1 M=1:3:2 ?=1:1:6
''',
  ),
  FrozenBookCase(
    number: 97,
    id: 'book-christmas-10-98',
    tier: 'hard',
    size: '7x7',
    sha256: '69d93e5f9ba1bf50760aa851b8730fca593781e2921fd42dcec486120d30571a',
    text: '''
case book-christmas-10-98
title The Mysterious Wreath in the Engine
setting snowtrain
lost wreath
area A Sleeper
area B Engine
area C Second Class
area D Luggage Car
area E Dining Car
area F First Class
kind x sit bunk berth
kind l block suitcase
kind i block control desk
kind y sit seat pair table
kind z block luggage rack
kind n sit mail sacks
kind g block long table
grid Snow_Train 7 7
Ax1 A.. A.. C.. C.. C.. C..
Ax1 A.. A.. C.. C.. Cz. Cy2
A.. Al. A.. C.. C.. Cl. Cy2
B.. B.. A.. Fy5 F.. F.. F..
B.. B.. Bi. Fy5 D.. Dn3 Dl.
Bi. E.. E.. E.. D.. Dn3 D..
B.. E.. Eg4 Eg4 D.. D.. D..
person T Tinsel m glasses
person M Mrs_Claus f hat
person S Santa m
person J Juniper f
person N Noel m glasses,scarf
person P Pebble f hat
silent ? Wreath m
clue T is line row y
clue T is beside x
clue M is not beside z
clue S is in B
clue J only beside g
clue N is row 2
clue N offset M * -2
clue P is in C|D
clue P is col 4
extra M is areacorner
extra M is in D
extra S is row 4
extra J is row 6
extra N is in C
extra P is line row x
solution T=1:3:1 M=1:7:7 S=1:4:2 J=1:6:3 N=1:2:5 P=1:1:4 ?=1:5:6
''',
  ),
  FrozenBookCase(
    number: 98,
    id: 'book-christmas-10-99',
    tier: 'hard',
    size: '8x8',
    sha256: '7f8a570a5a00c8f4ef9827015a93303c104285b7c23b3fb6486b352089a8d655',
    text: '''
case book-christmas-10-99
title The Mysterious Toy Train in the Second Class
setting snowtrain
lost toy_train
area A Engine
area B First Class
area C Sleeper
area D Luggage Car
area E Dining Car
area F Second Class
kind i block control desk
kind p sit driver seat
kind q block control console
kind y sit seat pair table
kind x sit bunk berth
kind l block suitcase
kind n sit mail sacks
kind r block dining table
kind b block bar counter
grid Snow_Train 8 8
A.. Ap. Ai. A.. A.. A.. A.. A..
A.. Aq1 A.. A.. A.. Ap. A.. Ai.
B.. Aq1 A.. A.. A.. A.. A.. E..
B.. B.. B.. B.. By2 By2 B.. E..
Dn4 D.. D.. D.. F.. F.. Eb5 Er.
Dn4 D.. Dl. D.. F.. F.. Eb5 E..
C.. Cx3 C.. D.. F.. F.. E.. E..
C.. Cx3 C.. D.. Fy6 Fy6 E.. E..
person N Noel m
person P Pebble f
person G Ginger m hat
person J Juniper f hat
person T Tinsel m glasses
person M Mrs_Claus f hat,glasses
person S Santa m hat
silent ? Toy_train m
clue N others m 0
clue P offset N 2 *
clue G alone
clue G only on n
clue J is line col y
clue T is beside r
clue M offset N -1 *
clue M is not beside q
clue S is not on y
clue S is col 6
extra N is line row p
extra N is not border
extra P is in A|B
extra P is col 2
extra J is row 3
extra M is col 4
extra S is in B|F
solution N=1:2:3 P=1:4:2 G=1:5:1 J=1:3:5 T=1:6:8 M=1:1:4 S=1:7:6 ?=1:8:7
''',
  ),
  FrozenBookCase(
    number: 99,
    id: 'book-christmas-10-100',
    tier: 'hard',
    size: '8x8',
    sha256: 'ee704afc71ecad4a1c25450b0ac2bc637f9eccd2163df2e591d5ec86c30eb8c6',
    text: '''
case book-christmas-10-100
title The Mysterious Toy Drum in the Sleeper
setting snowtrain
lost toy_drum
area A Sleeper
area B First Class
area C Luggage Car
area D Dining Car
area E Engine
area F Second Class
kind x sit bunk berth
kind l block suitcase
kind w block wardrobe
kind c sit seat
kind z block luggage rack
kind a block trunk stack
kind t block table
kind i block control desk
kind q block control console
kind y sit seat pair table
grid Snow_Train 8 8
A.. A.. A.. Aw2 A.. A.. E.. E..
Al. A.. A.. Aw2 E.. E.. E.. E..
Ax1 Ax1 C.. A.. A.. Ei. Eq4 Eq4
A.. F.. C.. Ca3 Ca3 C.. C.. E..
F.. F.. C.. C.. Cz. C.. Cz. C..
F.. Fz. F.. C.. B.. Bc. B.. B..
Fy5 C.. Cl. C.. D.. B.. B.. Bc.
Fy5 F.. F.. D.. Dt. D.. D.. Dt.
person T Tinsel m
person G Ginger m glasses,scarf
person N Noel m hat
person P Pebble f hat,scarf
person S Santa m glasses
person M Mrs_Claus f
person J Juniper f hat,glasses,scarf
silent ? Toy_drum m
clue T offset N * 3
clue G others f 0
clue N is on y
clue P is beside i
clue S is col 7
clue S alone
clue M is corner
clue J is line row l
clue * count 1 on x
extra T is in B|C
extra T is in C|E
extra G is in A
extra G is line col z
extra S is in B|F
extra M is in E|F
extra J is in D|E
extra J is areacorner
solution T=1:5:4 G=1:3:2 N=1:8:1 P=1:2:6 S=1:6:7 M=1:1:8 J=1:7:5 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 100,
    id: 'book-christmas-10-92',
    tier: 'easy',
    size: '6x6',
    sha256: '51595179558bb0bd2af583665a5ae3fbf19725bb73fc7bfa217707e1298ff85c',
    text: '''
case book-christmas-10-92
title The Mysterious Star in the Luggage Car
setting snowtrain
lost star
area A Second Class
area B Engine
area C First Class
area D Sleeper
area E Luggage Car
kind c sit seat
kind i block control desk
kind y sit seat pair table
kind x sit bunk berth
kind l block suitcase
kind z block luggage rack
grid Snow_Train 6 6
C.. C.. Dx2 Dx2 D.. D..
C.. C.. C.. D.. D.. D..
C.. Cy1 Cc. D.. D.. D..
C.. Cy1 C.. B.. Dz. Dl.
Ac. Bi. B.. B.. E.. Ez.
A.. Bi. B.. B.. E.. E..
person M Mrs_Claus f
person T Tinsel m
person S Santa m
person N Noel m
person P Pebble f
silent ? Star m
clue M is in D
clue M is row 2
clue T is in B
clue T is row 6
clue S is corner
clue N is in A
clue P is beside y
clue P is beside c
extra S is row 1
solution M=1:2:5 T=1:6:4 S=1:1:6 N=1:5:1 P=1:4:3 ?=1:3:2
''',
  ),
  FrozenBookCase(
    number: 101,
    id: 'book-christmas-11-101',
    tier: 'easy',
    size: '6x6',
    sha256: '6448d9c08780993600daa1f5f1d7e68c740ed11b3c84566ed39ab6505b582410',
    text: '''
case book-christmas-11-101
title The Peculiar Present in the Playground
setting winterpark
lost present
area A Frozen Pond
area B Cafe
area C Sledge Hill
area D Playground
area E Snowy Path
kind e block ice hole
kind f sit sledge
kind t block table
kind c sit chair
kind w sit swing
kind h block hedge
grid Winter_Park 6 6
D.. D.. Dw. C.. C.. Cf.
A.. A.. Ae. A.. C.. C..
Af. A.. A.. A.. A.. C..
B.. B.. B.. B.. Ae. A..
Bc. E.. B.. B.. E.. A..
Bt. E.. Eh1 Eh1 E.. E..
person S Santa m
person P Pebble f
person C Comet m
person T Tinsel m
person N Noel m
silent ? Present m
barred animals C B off f c w
clue S is beside e
clue S is row 3
clue P is in C
clue C is beside h
clue T is on w
clue N is on c
extra P is col 6
solution S=1:3:5 P=1:2:6 C=1:6:2 T=1:1:3 N=1:5:1 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 102,
    id: 'book-christmas-11-102',
    tier: 'easy',
    size: '6x6',
    sha256: 'e69287f65158243fe492afef457ebd0ea9b4d78d3d628ca5dafd83ad3af3dcd2',
    text: '''
case book-christmas-11-102
title The Peculiar Star in the Sledge Hill
setting winterpark
lost star
area A Frozen Pond
area B Snowy Path
area C Snowy Lawn
area D Sledge Hill
area E Playground
kind e block ice hole
kind h block hedge
kind n sit bench
kind f sit sledge
kind s sit slide
grid Winter_Park 6 6
E.. E.. B.. Bn. B.. D..
E.. E.. Bh1 Bh1 B.. D..
Es2 B.. B.. Bh1 B.. D..
Es2 B.. B.. B.. Ae. Df.
B.. B.. B.. A.. A.. A..
B.. B.. C.. C.. Cn. C..
person C Comet m
person N Noel m
person P Pebble f
person S Santa m
person G Ginger m
silent ? Star m
barred animals C off n f s
clue C is col 5
clue C is beside n
clue N is in C
clue P is beside s
clue S is on f
clue G is in A
solution C=1:1:5 N=1:6:3 P=1:2:1 S=1:4:6 G=1:5:4 ?=1:3:2
''',
  ),
  FrozenBookCase(
    number: 103,
    id: 'book-christmas-11-103',
    tier: 'normal',
    size: '7x7',
    sha256: 'e550db2fafa3c1c71bc39978fd86fd94813a8f6496ad6d4b5344abe7b103629c',
    text: '''
case book-christmas-11-103
title The Peculiar Sleigh Bell in the Sledge Hill
setting winterpark
lost bell
area A Cafe
area B Snowy Lawn
area C Playground
area D Snowy Path
area E Frozen Pond
area F Sledge Hill
kind t block table
kind c sit chair
kind d block snow pile
kind g sit seesaw
kind a block fence
kind p block lantern
kind e block ice hole
kind f sit sledge
kind u sit toboggan
grid Winter_Park 7 7
C.. B.. B.. B.. Dp. D.. D..
C.. Cg1 Bd. B.. Bd. E.. E..
C.. Cg1 C.. C.. C.. Ee. E..
C.. C.. Ca2 Ca2 Ca2 F.. F..
A.. C.. C.. A.. C.. Fu3 Fu3
A.. A.. Ac. A.. F.. F.. Ff.
A.. A.. At. At. Ac. A.. F..
person P Pebble f
person F Frosty m
person T Tinsel m
person C Comet m
person N Noel m
person V Vixen f
silent ? Bell m
barred animals CV A off c g f u
barred outdoors F A off u
clue P only beside d
clue F is in C
clue F is line col c
clue T is col 4
clue C is in E
clue C is line row d
clue N only on g
clue V is col 6
extra F is row 5
extra T is in A
extra V is beside u
solution P=1:1:3 F=1:5:5 T=1:6:4 C=1:2:7 N=1:3:2 V=1:4:6 ?=1:7:1
''',
  ),
  FrozenBookCase(
    number: 104,
    id: 'book-christmas-11-104',
    tier: 'normal',
    size: '7x7',
    sha256: '18a03d56c013cb5f82a942aafc5dcbff0127f75c8639d2ba117192016f261e30',
    text: '''
case book-christmas-11-104
title The Peculiar Mitten in the Snowy Lawn
setting winterpark
lost mitten
area A Playground
area B Frozen Pond
area C Snowy Path
area D Sledge Hill
area E Cafe
area F Snowy Lawn
kind s sit slide
kind n sit bench
kind e block ice hole
kind h block hedge
kind f sit sledge
kind t block table
kind c sit chair
kind l sit long bench
grid Winter_Park 7 7
E.. E.. E.. E.. E.. A.. As1
Ec. E.. E.. E.. E.. A.. As1
Et. E.. Et. Ec. D.. A.. A..
F.. Fl3 Fl3 Fl3 Df. A.. A..
F.. C.. F.. F.. A.. An. An.
C.. C.. C.. F.. B.. B.. B..
Ch2 Ch2 C.. Be. B.. B.. Be.
open Winter_Park 2 6 W door
person D Dasher m
person V Vixen f
person S Santa m
person B Blitzen m
person P Pebble f
person G Ginger m
silent ? Mitten m
barred animals DVB E off s n f c l
clue D is line row e
clue V is line col s
clue S is in A
clue S is row 4
clue B is col 1
clue P is front door
clue G is beside h
extra B is in F
extra G is line col h
solution D=1:7:3 V=1:3:7 S=1:4:6 B=1:5:1 P=1:2:5 G=1:6:2 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 105,
    id: 'book-christmas-11-105',
    tier: 'normal',
    size: '7x7',
    sha256: 'a708562298d764b54ba493481c7e9cc4278e7da24a7a0d6405deca5eb44792a8',
    text: '''
case book-christmas-11-105
title The Peculiar Candy Cane in the Snowy Path
setting winterpark
lost candy_cane
area A Snowy Lawn
area B Snowy Path
area C Cafe
area D Frozen Pond
area E Playground
area F Sledge Hill
kind l sit long bench
kind n sit bench
kind d block snow pile
kind p block lantern
kind o block long table
kind c sit chair
kind e block ice hole
kind g sit seesaw
kind f sit sledge
grid Winter_Park 7 7
A.. E.. Eg4 E.. E.. E.. E..
An. E.. Eg4 Cc. Co3 Co3 C..
A.. A.. A.. C.. B.. B.. D..
Al2 Al2 Al2 A.. Bp. D.. De.
A.. A.. A.. Al1 B.. F.. D..
A.. A.. A.. Al1 A.. F.. F..
Ad. A.. A.. Al1 A.. Ff. F..
person M Mrs_Claus f
person T Tinsel m
person S Santa m
person F Frosty m
person B Blitzen m
person P Pebble f
silent ? Candy_cane m
barred animals B C off l n c g f
barred outdoors F C
clue M with S
clue T is corner
clue S offset M -3 *
clue S is col 3
clue F only beside d
clue B is row 3
clue P is in B
extra M is in A
extra M is line row f
extra T is row 1
extra S is line col g
extra B is line col o
extra P is beside p
solution M=1:7:4 T=1:1:7 S=1:4:3 F=1:6:1 B=1:3:6 P=1:5:5 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 106,
    id: 'book-christmas-11-106',
    tier: 'normal',
    size: '7x7',
    sha256: '2747378cc24968a89747aadeeebd854be3cbc3a59c4295c190542a5895990c0d',
    text: '''
case book-christmas-11-106
title The Peculiar Snow Globe in the Sledge Hill
setting winterpark
lost snow_globe
area A Frozen Pond
area B Snowy Lawn
area C Cafe
area D Sledge Hill
area E Snowy Path
area F Playground
kind e block ice hole
kind d block snow pile
kind b block pine tree
kind t block table
kind c sit chair
kind o block long table
kind f sit sledge
kind n sit bench
kind w sit swing
grid Winter_Park 7 7
A.. Ae. Fw. E.. E.. E.. B..
A.. A.. F.. En. E.. B.. B..
A.. B.. B.. B.. Bb. B.. B..
D.. B.. Bd. B.. C.. C.. Cc.
Df. B.. Bd. C.. C.. Co1 Ct.
D.. C.. C.. C.. C.. Co1 C..
C.. C.. C.. C.. C.. Cc. C..
open Winter_Park 4 4 S door
person J Juniper f
person C Comet m
person M Mrs_Claus f
person S Santa m
person B Blitzen m
person V Vixen f
silent ? Snow_globe m
barred animals CBV C off c f n w
clue J is not border
clue C dir S -1 0
clue C is col 1
clue M is beside w
clue S is in B
clue B is front door
clue V is in E
extra J is col 5
extra J is beside o
extra C is in A
extra S is line row d
extra S is areacorner
extra V is line row e
solution J=1:6:5 C=1:3:1 M=1:2:3 S=1:5:2 B=1:4:4 V=1:1:6 ?=1:7:7
''',
  ),
  FrozenBookCase(
    number: 107,
    id: 'book-christmas-11-107',
    tier: 'hard',
    size: '7x7',
    sha256: '8308a76589b3cf4879ca36c4feea6137dc8d31725fb275874b4636dc2e8ea55e',
    text: '''
case book-christmas-11-107
title The Peculiar Stocking in the Snowy Lawn
setting winterpark
lost stocking
area A Sledge Hill
area B Frozen Pond
area C Cafe
area D Playground
area E Snowy Lawn
area F Snowy Path
kind f sit sledge
kind e block ice hole
kind y block corner cafe counter
kind s sit slide
kind n sit bench
kind a block fence
kind h block hedge
grid Winter_Park 7 7
Be. B.. E.. Af. A.. A.. F..
C.. E.. En. A.. A.. A.. F..
C.. En. E.. F.. Af. F.. F..
C.. Cy1 F.. F.. F.. F.. F..
Cy1 Cy1 C.. F.. F.. F.. F..
C.. Ds2 D.. D.. Fa3 Fa3 Fa3
D.. Ds2 D.. D.. Fh4 Fh4 Fn.
person M Mrs_Claus f hat
person C Comet m glasses
person G Ginger m hat
person J Juniper f glasses
person T Tinsel m scarf
person S Santa m scarf
silent ? Stocking m
barred animals C C off f s n
clue M dir G 1 -1
clue C is beside f
clue C is row 1
clue G others scarf 1
clue G is line col f
clue J alonewith S
clue T is on n
clue S is line row y
clue * group f not border
extra M is in A|D
extra M is line row a
extra G is in C|F
extra J is beside y
extra J is areacorner
extra S is border
extra S is row 4
solution M=1:6:2 C=1:1:5 G=1:3:4 J=1:5:3 T=1:7:7 S=1:4:1 ?=1:2:6
''',
  ),
  FrozenBookCase(
    number: 108,
    id: 'book-christmas-11-108',
    tier: 'hard',
    size: '7x7',
    sha256: '5d43b8605e57b3d0818aa429de720f71955ab2839049974c3b754a8e303365f6',
    text: '''
case book-christmas-11-108
title The Peculiar Wreath in the Snowy Lawn
setting winterpark
lost wreath
area A Playground
area B Snowy Path
area C Sledge Hill
area D Snowy Lawn
area E Frozen Pond
area F Cafe
kind g sit seesaw
kind h block hedge
kind f sit sledge
kind i sit footbridge
kind d block snow pile
kind t block table
kind c sit chair
grid Winter_Park 7 7
A.. A.. A.. Ag1 A.. B.. B..
A.. A.. A.. Ag1 D.. B.. B..
Ft. Fc. A.. A.. D.. D.. Bh2
E.. E.. E.. Ei4 D.. D.. Bh2
Ed. E.. E.. Ei4 Dh3 Dh3 B..
E.. E.. E.. Ei4 Dh3 D.. D..
E.. Ed. E.. C.. Cf. C.. C..
person G Ginger m hat
person V Vixen f hat
person N Noel m glasses,scarf
person F Frosty m
person C Comet m
person J Juniper f hat,glasses
silent ? Wreath m
barred animals VC F off g f c
barred outdoors F F
clue G offset C * 3
clue V is beside h
clue N is in B
clue N is line row i
clue F is in D|F
clue C is in C|E
clue J is col 2
clue J is beside d
clue * count 0 on g
extra G is in A|B
extra G is line row c
extra V is row 4
extra F is col 5
extra C is col 1
extra C is areacorner
solution G=1:3:4 V=1:4:6 N=1:5:7 F=1:2:5 C=1:7:1 J=1:6:2 ?=1:1:3
''',
  ),
  FrozenBookCase(
    number: 109,
    id: 'book-christmas-11-109',
    tier: 'hard',
    size: '8x8',
    sha256: 'dd19e344af2ed5d21802fbce26b8f5110796d1f5a010674c4091af7c501ca31c',
    text: '''
case book-christmas-11-109
title The Peculiar Toy Train in the Snowy Path
setting winterpark
lost toy_train
area A Frozen Pond
area B Playground
area C Snowy Lawn
area D Cafe
area E Snowy Path
area F Sledge Hill
kind e block ice hole
kind g sit seesaw
kind b block pine tree
kind y block corner cafe counter
kind t block table
kind c sit chair
kind a block fence
kind h block hedge
kind f sit sledge
kind x block log pile
grid Winter_Park 8 8
Ae. F.. F.. F.. E.. E.. E.. E..
A.. F.. Fx5 E.. E.. Eh4 Eh4 E..
F.. Ff. Fx5 E.. Ea3 Ea3 Ea3 E..
F.. F.. Fx5 D.. D.. D.. D.. D..
Bg1 B.. C.. C.. Dt. Dc. D.. D..
Bg1 B.. Cb. C.. C.. Dy2 Dy2 D..
B.. B.. B.. C.. C.. Dy2 D.. D..
B.. B.. B.. C.. Cb. D.. D.. D..
person M Mrs_Claus f
person C Comet m hat
person D Dasher m glasses
person S Santa m hat,scarf
person B Blitzen m glasses
person J Juniper f hat
person G Ginger m hat,glasses
silent ? Toy_train m
barred animals CDB D off g c f
clue M notwith J
clue C is beside a
clue D is beside g
clue D others f 1
clue S is line col c
clue S is not border
clue B offset M -2 *
clue B alonewith C
clue J is not beside g
clue G dir J 1 -1
clue G is line row y
extra M is col 1
extra M is in B
extra D is line col f
extra B is row 3
extra J is in D|F
extra J is in E|F
extra G is in B|D
solution M=1:5:1 C=1:2:5 D=1:6:2 S=1:4:6 B=1:3:8 J=1:1:4 G=1:7:3 ?=1:8:7
''',
  ),
  FrozenBookCase(
    number: 110,
    id: 'book-christmas-11-110',
    tier: 'hard',
    size: '8x8',
    sha256: '5e87a970832a80b3552d1f1fbaacee275b69d24004b7494ccdfe6fe68b6a510a',
    text: '''
case book-christmas-11-110
title The Peculiar Toy Drum in the Cafe
setting winterpark
lost toy_drum
area A Sledge Hill
area B Playground
area C Frozen Pond
area D Cafe
area E Snowy Lawn
area F Snowy Path
kind f sit sledge
kind g sit seesaw
kind w sit swing
kind h block hedge
kind e block ice hole
kind m block snow bank
kind t block table
kind c sit chair
kind l sit long bench
kind p block lantern
grid Winter_Park 8 8
B.. Bh2 Bh2 B.. B.. E.. E.. Eh4
B.. B.. Bw. B.. E.. E.. Eh4 Eh4
Bw. B.. Bg1 Bg1 B.. E.. Dc. Dt.
B.. B.. B.. B.. B.. B.. Ce. C..
B.. B.. F.. F.. Fl5 C.. C.. C..
B.. F.. F.. F.. Fl5 Ce. C.. C..
F.. F.. F.. Fp. Fl5 A.. C.. C..
F.. F.. F.. F.. F.. Af. Cm3 Cm3
person N Noel m hat
person F Frosty m hat,scarf
person M Mrs_Claus f
person J Juniper f hat,scarf
person T Tinsel m hat
person G Ginger m
person V Vixen f
silent ? Toy_drum m
barred animals V D off f g w c l
barred outdoors F D
clue N is in D|F
clue F offset V * -3
clue F is row 6
clue M is row 7
clue M is not in F
clue J is line col t
clue T is line col h
clue G is on g
clue V is in B|C
clue * group hat border
clue * count 1 on l
extra N is line row f
extra F is line col w
extra M is not border
extra J is line row e
extra T is in E|F
extra T is border
extra V is beside w
extra V is line row w
solution N=1:8:2 F=1:6:1 M=1:7:6 J=1:4:8 T=1:1:7 G=1:3:3 V=1:2:4 ?=1:5:5
''',
  ),
  FrozenBookCase(
    number: 111,
    id: 'book-christmas-12-111',
    tier: 'easy',
    size: '6x6',
    sha256: '304e69fa395a02b033068d4a753b19c31236576989fc5bcfbb26ed344e7a8dba',
    text: '''
case book-christmas-12-111
title The Precious Present in the Hall
setting school_xmas
lost present
area A Classroom
area B Gym
area C Hall
area D Canteen
area E Library
kind d block desk
kind c sit chair
kind m sit mat
kind u block serving counter
kind q block bookshelf
grid School 6 6
E.. E.. A.. D.. D.. D..
B.. Eq. A.. Du1 Du1 D..
B.. A.. A.. A.. C.. C..
B.. B.. B.. A.. C.. Cc.
B.. B.. Bm. A.. Ac. A..
B.. Bm. B.. B.. Ad. A..
person M Mrs_Claus f
person T Tinsel m
person J Juniper f
person N Noel m
person S Santa m
silent ? Present m
clue M is in D
clue T is col 6
clue T is beside u
clue J is in A
clue N is on m
clue S is on c
extra M is row 1
extra J is col 3
solution M=1:1:4 T=1:2:6 J=1:3:3 N=1:6:2 S=1:5:5 ?=1:4:1
''',
  ),
  FrozenBookCase(
    number: 112,
    id: 'book-christmas-12-113',
    tier: 'normal',
    size: '7x7',
    sha256: '9e74feea1b27df44d6be9b50153733ab21c4fc49530d195c76711230b6769aa4',
    text: '''
case book-christmas-12-113
title The Precious Sleigh Bell in the Snowy Yard
setting school_xmas
lost bell
area A Hall
area B Library
area C Snowy Yard
area D Classroom
area E Gym
area F Canteen
kind c sit chair
kind q block bookshelf
kind h block hedge
kind y block snow pile
kind d block desk
kind m sit mat
kind u block serving counter
grid School 7 7
Dc. D.. D.. B.. B.. E.. Em.
Dd. D.. F.. Bq. B.. E.. Em.
D.. F.. F.. F.. Fu2 E.. E..
C.. Fc. Cy. F.. Fu2 F.. Ac.
C.. Ch1 Ch1 F.. F.. A.. A..
C.. C.. Ch1 A.. A.. A.. A..
C.. C.. C.. C.. A.. Ac. A..
person D Dasher m
person M Mrs_Claus f
person P Pebble f
person G Ginger m
person T Tinsel m
person B Blitzen m
silent ? Bell m
barred animals DB A B D E F off c m
clue D is line row u
clue M is in F
clue M is line col c
clue P dir G 0 -1
clue P is beside c
clue G is not on m
clue T is not border
clue B is beside h
extra P is line row h
extra G is border
extra G is in A
extra T is line row m
extra B is line col h
solution D=1:4:1 M=1:3:2 P=1:6:6 G=1:5:7 T=1:2:5 B=1:7:3 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 113,
    id: 'book-christmas-12-114',
    tier: 'normal',
    size: '7x7',
    sha256: '88473d8008edaa9f74c5bbaac7c81336cf0a6e62f9912c7698837c86e6f5df81',
    text: '''
case book-christmas-12-114
title The Precious Mitten in the Canteen
setting school_xmas
lost mitten
area A Canteen
area B Classroom
area C Snowy Yard
area D Hall
area E Library
area F Gym
kind l block long table
kind c sit chair
kind k block blackboard
kind f block fence
kind a block clothes rack
kind e block fir tree
kind q block bookshelf
kind m sit mat
grid School 7 7
D.. De. D.. D.. D.. D.. D..
Da4 Da4 D.. D.. D.. D.. D..
F.. A.. A.. A.. Ac. Al1 C..
Fm. B.. A.. A.. A.. Al1 C..
Bk2 B.. A.. A.. Cf3 Cf3 Cf3
Bk2 A.. A.. C.. C.. C.. C..
A.. A.. A.. C.. C.. E.. Eq.
open School 2 1 S door
open School 3 2 W door
open School 7 3 E door
open School 3 7 N door
open School 5 1 N door
person V Vixen f
person D Dasher m
person T Tinsel m
person P Pebble f
person B Blitzen m
person J Juniper f
silent ? Mitten m
barred animals VDB A B D E F off c m
clue V is beside f
clue D is line col f
clue T is beside k
clue P offset B 1 *
clue P is not on m
clue B is front door
clue J is not beside a
extra V is not border
extra D is col 5
extra D is border
extra P is in A
extra J is line row a
solution V=1:6:6 D=1:7:5 T=1:5:2 P=1:4:3 B=1:3:7 J=1:2:4 ?=1:1:1
''',
  ),
  FrozenBookCase(
    number: 114,
    id: 'book-christmas-12-115',
    tier: 'normal',
    size: '7x7',
    sha256: '6b920e0186c0e8ebf2d9ae297ac0f298d5d2eb58eb1401be5cb215af557f31db',
    text: '''
case book-christmas-12-115
title The Precious Candy Cane in the Gym
setting school_xmas
lost candy_cane
area A Hall
area B Canteen
area C Library
area D Classroom
area E Gym
area F Snowy Yard
kind r sit long rug
kind u block serving counter
kind t block table
kind c sit chair
kind q block bookshelf
kind k block blackboard
kind d block desk
kind m sit mat
kind i block bin
grid School 7 7
C.. C.. Cq. C.. Bc. B.. B..
E.. E.. F.. F.. Bt. B.. B..
E.. Em. F.. F.. Bu2 D.. B..
F.. F.. F.. B.. Bu2 D.. D..
A.. A.. F.. Fi. F.. D.. D..
A.. A.. A.. Fi. F.. Dk3 Dc.
Ar1 Ar1 Ar1 F.. F.. Dk3 Dd.
person J Juniper f
person C Comet m
person S Santa m
person T Tinsel m
person B Blitzen m
person N Noel m
silent ? Candy_cane m
barred animals CB A B C D E off c m
clue J is beside u
clue C is line row m
clue S is line row c
clue T only beside k
clue B is not on r
clue N is beside q
extra S only beside r
extra B is line row r
solution J=1:4:4 C=1:3:3 S=1:6:1 T=1:5:6 B=1:7:5 N=1:1:2 ?=1:2:7
''',
  ),
  FrozenBookCase(
    number: 115,
    id: 'book-christmas-12-116',
    tier: 'normal',
    size: '7x7',
    sha256: '8d7517450e030d1d454595349d07c35ef0b43380b224484828b3ec59c606ba00',
    text: '''
case book-christmas-12-116
title The Precious Snow Globe in the Hall
setting school_xmas
lost snow_globe
area A Snowy Yard
area B Library
area C Hall
area D Canteen
area E Gym
area F Classroom
kind b sit long bench
kind q block bookshelf
kind t block table
kind c sit chair
kind m sit mat
kind d block desk
kind o block bookcase
grid School 7 7
F.. F.. Fo2 F.. F.. B.. B..
F.. F.. Fo2 F.. F.. F.. B..
Fc. Fd. Fd. Fc. F.. B.. B..
F.. A.. A.. Ab1 A.. B.. B..
A.. A.. A.. Ab1 A.. Bq. Bq.
C.. Dt. A.. Ab1 A.. B.. E..
Cq. Dc. D.. E.. E.. E.. Em.
person S Santa m
person C Comet m
person D Dasher m
person P Pebble f
person N Noel m
person T Tinsel m
silent ? Snow_globe m
barred animals CD B C D E F off b c m
clue S dir D 1 0
clue S is in B
clue C is line row q
clue D is col 5
clue P is corner
clue N is line col m
clue N is line row d
clue T is on c
extra S is beside q
extra C is col 3
extra P is line row o
extra T is border
solution S=1:6:6 C=1:5:3 D=1:4:5 P=1:1:1 N=1:3:7 T=1:7:2 ?=1:2:4
''',
  ),
  FrozenBookCase(
    number: 116,
    id: 'book-christmas-12-117',
    tier: 'hard',
    size: '7x7',
    sha256: '85c64976c7e085ba97a56d613b9479ba2baea01561f5b42effdcc59fdd0206c9',
    text: '''
case book-christmas-12-117
title The Precious Stocking in the Library
setting school_xmas
lost stocking
area A Snowy Yard
area B Classroom
area C Library
area D Gym
area E Hall
area F Canteen
kind f block fence
kind x block pine tree
kind d block desk
kind c sit chair
kind o block bookcase
kind t block table
kind v block volleyball net
kind q block bookshelf
kind l block long table
grid School 7 7
Ct. C.. A.. Af1 Af1 Af1 Ax.
Cc. C.. C.. C.. A.. A.. A..
E.. B.. Co2 Co2 A.. A.. A..
Eq. Bd. Bc. A.. A.. A.. A..
D.. Dv3 D.. F.. F.. F.. A..
D.. Dv3 D.. Fl4 Fl4 Fc. F..
D.. Dv3 D.. D.. F.. F.. F..
person D Dasher m hat
person G Ginger m hat,glasses
person P Pebble f scarf
person C Comet m hat
person J Juniper f
person T Tinsel m hat,scarf
silent ? Stocking m
barred animals DC B C D E F off c
clue D dir T 1 1
clue G offset T * 1
clue G is row 7
clue P is areacorner
clue C is line row c
clue C is line col x
clue J others scarf 1
clue J is line col l
clue T is not in D
extra G is in A|D
extra P is beside c
extra J is in C|D
extra T is col 2
extra T is in C|F
solution D=1:3:5 G=1:7:3 P=1:5:6 C=1:4:7 J=1:2:4 T=1:1:2 ?=1:6:1
''',
  ),
  FrozenBookCase(
    number: 117,
    id: 'book-christmas-12-118',
    tier: 'hard',
    size: '8x8',
    sha256: 'a85c22a76a790518eb52427f0c60a9998d7b890b95beb441343c8104571e9605',
    text: '''
case book-christmas-12-118
title The Precious Wreath in the Snowy Yard
setting school_xmas
lost wreath
area A Gym
area B Snowy Yard
area C Hall
area D Canteen
area E Classroom
area F Library
kind m sit mat
kind h block hedge
kind x block pine tree
kind c sit chair
kind l block long table
kind d block desk
kind o block bookcase
kind q block bookshelf
grid School 8 8
D.. D.. D.. Fq. F.. A.. A.. A..
D.. Dc. Cc. F.. F.. Am. A.. A..
Dl2 Dl2 C.. B.. B.. B.. B.. B..
B.. Bh1 B.. B.. Bx. E.. B.. B..
B.. Bh1 B.. B.. E.. E.. Ec. Ed.
E.. E.. Eo3 Eo3 E.. E.. E.. Eo4
Ed. Ec. E.. E.. E.. E.. E.. Eo4
E.. E.. E.. E.. E.. E.. Eq. Eq.
person M Mrs_Claus f
person T Tinsel m hat,scarf
person J Juniper f hat,glasses,scarf
person C Comet m glasses
person F Frosty m glasses,scarf
person S Santa m hat
person D Dasher m scarf
silent ? Wreath m
barred animals CD A C D E F off m c
barred outdoors F A C D E F
clue M is in E
clue T is beside o
clue J offset C 2 *
clue C diag M
clue C is row 4
clue C is line col d
clue F offset C -1 *
clue S is on m
clue D is border
extra M is line col q
extra M is line col o
extra T is beside c
extra J is line row o
extra J is line col c
extra F is beside x
extra D is beside h
solution M=1:8:4 T=1:7:3 J=1:6:2 C=1:4:8 F=1:3:5 S=1:2:6 D=1:5:1 ?=1:1:7
''',
  ),
  FrozenBookCase(
    number: 118,
    id: 'book-christmas-12-119',
    tier: 'hard',
    size: '8x8',
    sha256: '0be552f9226c4b7e53e40b2d8a1152b11f3764b124e1ac127d105f4152682cd5',
    text: '''
case book-christmas-12-119
title The Precious Toy Train in the Canteen
setting school_xmas
lost toy_train
area A Classroom
area B Library
area C Gym
area D Hall
area E Snowy Yard
area F Canteen
kind d block desk
kind c sit chair
kind q block bookshelf
kind v block volleyball net
kind a block clothes rack
kind h block hedge
kind l block long table
grid School 8 8
B.. C.. C.. Cv1 C.. C.. A.. A..
B.. Bq. C.. Cv1 C.. C.. Ac. A..
E.. B.. B.. Cv1 C.. A.. Ad. A..
E.. B.. Bq. B.. C.. A.. Ad. Ac.
E.. Da2 Da2 B.. D.. D.. A.. A..
Eh3 E.. D.. D.. D.. D.. A.. A..
Eh3 F.. D.. D.. D.. D.. A.. A..
Fc. Fl4 Fl4 F.. D.. Dc. D.. D..
person M Mrs_Claus f
person P Pebble f hat,glasses,scarf
person N Noel m
person G Ginger m glasses
person J Juniper f
person S Santa m scarf
person D Dasher m hat,glasses
silent ? Toy_train m
barred animals D A B C D F off c
clue M is in B
clue M offset J -2 *
clue P is col 5
clue P only beside c
clue N is in B|E
clue G is not border
clue J is not in D
clue S only beside h
clue D notwith G
extra M is line col v
extra N only beside q
extra N is line row v
extra G is in C
extra G is row 2
extra J is line col d
solution M=1:5:4 P=1:8:5 N=1:3:3 G=1:2:6 J=1:7:7 S=1:6:2 D=1:4:1 ?=1:1:8
''',
  ),
  FrozenBookCase(
    number: 119,
    id: 'book-christmas-12-120',
    tier: 'hard',
    size: '8x8',
    sha256: 'b7d98747ef3742c71462001775eb55a884757df2acf1708ebac8f7546ec6edf3',
    text: '''
case book-christmas-12-120
title The Precious Toy Drum in the Classroom
setting school_xmas
lost toy_drum
area A Canteen
area B Snowy Yard
area C Hall
area D Gym
area E Classroom
area F Library
kind l block long table
kind c sit chair
kind t block table
kind u block serving counter
kind h block hedge
kind y block snow pile
kind e block fir tree
kind m sit mat
kind k block blackboard
kind o block bookcase
grid School 8 8
Fo5 F.. F.. F.. F.. E.. Ek4 Ek4
Fo5 F.. F.. A.. C.. Ce. C.. E..
A.. Fc. F.. A.. A.. A.. A.. Ac.
A.. A.. A.. A.. A.. Au2 A.. Al1
A.. A.. A.. A.. A.. Au2 A.. Al1
A.. Ac. At. Dm. Dm. B.. By. B..
A.. D.. D.. D.. D.. B.. Bh3 Bh3
D.. D.. D.. D.. D.. B.. B.. B..
person M Mrs_Claus f
person S Santa m hat
person G Ginger m scarf
person P Pebble f
person J Juniper f
person V Vixen f hat
person D Dasher m glasses
silent ? Toy_drum m
barred animals VD A C D E F off c m
clue M is beside u
clue M is row 4
clue S is in A|C
clue G only beside o
clue P is line col e
clue P notwith M
clue J alone
clue V is in B|C
clue D dir V 1 -1
extra S is line row u
extra P is in A|E
extra J is beside m
extra J is line row h
extra V is row 6
extra D is line col k
solution M=1:4:5 S=1:5:1 G=1:2:2 P=1:1:6 J=1:7:4 V=1:6:8 D=1:8:7 ?=1:3:3
''',
  ),
  FrozenBookCase(
    number: 120,
    id: 'book-christmas-12-112',
    tier: 'easy',
    size: '6x6',
    sha256: '412fe38f07478065db9d7cf6d9eac6dede45e1608179ade41e4e33c4e726d51a',
    text: '''
case book-christmas-12-112
title The Precious Star in the Snowy Yard
setting school_xmas
lost star
area A Library
area B Hall
area C Classroom
area D Canteen
area E Snowy Yard
kind q block bookshelf
kind o block bookcase
kind t block table
kind c sit chair
kind j block corner desk
kind u block serving counter
kind y block snow pile
grid School 6 6
C.. C.. D.. D.. Du3 D..
C.. C.. Cc. Cj2 Du3 D..
A.. Aq. Cj2 Cj2 E.. Ey.
A.. A.. Aq. A.. E.. E..
A.. Ao1 Ao1 A.. E.. Ey.
Bt. Bc. A.. A.. E.. E..
person S Santa m
person C Comet m
person T Tinsel m
person J Juniper f
person B Blitzen m
silent ? Star m
barred animals CB A B C D off c
clue S is corner
clue C is row 3
clue T is in A
clue J is col 3
clue J is beside o
clue B is in E
extra S is row 1
extra T is col 4
extra B is col 6
solution S=1:1:1 C=1:3:5 T=1:5:4 J=1:6:3 B=1:4:6 ?=1:2:2
''',
  ),
];
