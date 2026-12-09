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
    sha256: '117f47f8718417e6a61485ea6e2defb67f357130ab9093d405969e2d89360a95',
    text: '''
case book-christmas-01-01
title The Missing Present in the Pantry
setting cabin
lost present
area A Pantry
area B Hall
area C Parlour
kind k block barrel
kind r sit rug
kind x block fir tree
grid Cabin 4 4
C.. C.. C.. C..
C.. B.. Ak. A..
C.. Br. A.. Ak.
Cx. B.. B.. A..
person N Noel m
person T Tinsel m
person M Mrs_Claus f
silent ? Present m
clue N is beside x
clue T is in B
clue M is beside k
clue M is row 4
extra T is beside r
solution N=1:3:1 T=1:2:2 M=1:4:4 ?=1:1:3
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
    sha256: 'bd67cb0e54a4c753109903d3860377f2aee615a739462a99b67b19820414f939',
    text: '''
case book-christmas-01-04
title The Missing Mitten in the Bedroom
setting cabin
lost mitten
area A Kitchen
area B Pantry
area C Bedroom
kind w block corner counter
kind e block crate
kind b sit bed
grid Cabin 4 4
A.. A.. Aw1 Aw1
A.. A.. A.. Aw1
C.. Cb2 B.. B..
C.. Cb2 C.. Be.
person P Pebble f
person S Santa m
person J Juniper f
silent ? Mitten m
clue P is beside e
clue S is row 1
clue J is on b
solution P=1:3:4 S=1:1:1 J=1:4:2 ?=1:2:3
''',
  ),
  FrozenBookCase(
    number: 5,
    id: 'book-christmas-01-05',
    tier: 'easy',
    size: '5x5',
    sha256: 'cda3f6f5736b55288d91ad0fc9c29801a5f79c2370467c83ff446a4a1a96eecc',
    text: '''
case book-christmas-01-05
title The Missing Candy Cane in the Snowy Yard
setting cabin
lost candy_cane
area A Porch
area B Snowy Yard
area C Parlour
area D Kitchen
kind n block snow pile
kind r sit rug
kind j block kitchen worktop
kind t block table
kind c sit chair
grid Cabin 5 5
Cr. C.. Bn. A.. A..
D.. B.. B.. A.. A..
D.. Dj1 D.. A.. A..
Dc. Dj1 A.. A.. An.
Dt. D.. A.. An. A..
person T Tinsel m
person D Dasher m
person P Pebble f
person N Noel m
silent ? Candy_cane m
barred animals D C D off c
clue T is beside c
clue D is in B
clue P is beside r
clue N is col 5
extra N is beside n
solution T=1:3:1 D=1:2:3 P=1:1:2 N=1:5:5 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 6,
    id: 'book-christmas-02-06',
    tier: 'tutorial',
    size: '4x4',
    sha256: '99ce2b05109d70d5b3c0e3a29835d010ac0de329c5cfb403d3d83587cd5eb41d',
    text: '''
case book-christmas-02-06
title The Lost Snow Globe in the Store Room
setting workshop
lost snow_globe
area A Mail Room
area B Store Room
area C Break Room
kind 2 block postbox
kind h block bookcase
kind q block crate
kind z block pool table
grid Workshop 4 4
A.. A2. B.. Bh1
C.. C.. Bq. Bh1
C.. C.. B.. B..
Cz2 Cz2 B.. B..
person T Tinsel m
person G Ginger m
person S Santa m
silent ? Snow_globe m
clue T is beside z
clue T is col 1
clue G is in B
clue S is beside q
extra G is row 4
solution T=1:3:1 G=1:4:4 S=1:1:3 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 7,
    id: 'book-christmas-02-07',
    tier: 'tutorial',
    size: '4x4',
    sha256: '6aa6d5cae21b5862589ba1e3f478aa26fa6515db219e6dbdb27f98ee4a2ebce6',
    text: '''
case book-christmas-02-07
title The Missing Stocking in the Store Room
setting workshop
lost stocking
area A Break Room
area B Store Room
area C Mail Room
kind l block long table
kind c sit chair
kind s block shelf
kind 2 block postbox
kind 5 sit mail sacks
grid Workshop 4 4
C.. C.. C.. C2.
B.. B.. C52 C52
Bs. A.. Ac. C..
A.. Al1 Al1 C..
person S Santa m
person J Juniper f
person G Ginger m
silent ? Stocking m
clue S is row 4
clue J is in C
clue J is row 3
clue G is in B
solution S=1:4:1 J=1:3:4 G=1:2:2 ?=1:1:3
''',
  ),
  FrozenBookCase(
    number: 8,
    id: 'book-christmas-02-08',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'd152166174e7d4a778acf8df0566fa86172e08de1abee643ad0103f670e08bcb',
    text: '''
case book-christmas-02-08
title The Missing Wreath in the Paint Room
setting workshop
lost wreath
area A Paint Room
area B Store Room
area C Loading Bay
kind j block paint pot
kind h block bookcase
kind q block crate
grid Workshop 4 4
C.. Cq. A.. A..
B.. C.. Aj. Aj.
B.. B.. A.. A..
Bh1 Bh1 A.. A..
person N Noel m
person F Frosty m
person S Santa m
silent ? Wreath m
barred outdoors F A B
clue N is col 3
clue N is beside j
clue F is col 1
clue S is in A
extra S is col 4
solution N=1:3:3 F=1:1:1 S=1:4:4 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 9,
    id: 'book-christmas-02-09',
    tier: 'tutorial',
    size: '4x4',
    sha256: '1934371fad590eecd6977c67859f65f644a201963c3cc6585df9ccb8207b6584',
    text: '''
case book-christmas-02-09
title The Missing Toy Train in the Toy Bench
setting workshop
lost toy_train
area A Wrapping Room
area B Toy Bench
area C Store Room
kind 6 block wrapping table
kind w block workbench
kind s block shelf
grid Workshop 4 4
B.. B.. B.. B..
C.. B.. B.. Bw.
Cs. A61 A.. A..
A.. A61 A.. A..
person G Ginger m
person M Mrs_Claus f
person T Tinsel m
silent ? Toy_train m
clue G is col 2
clue M is in C
clue T is beside 6
clue T is row 3
solution G=1:1:2 M=1:2:1 T=1:3:3 ?=1:4:4
''',
  ),
  FrozenBookCase(
    number: 10,
    id: 'book-christmas-02-10',
    tier: 'easy',
    size: '5x5',
    sha256: '63ce5851ce844b3af1604e4d2359e218f48fee342259e341088f9f6f2665008a',
    text: '''
case book-christmas-02-10
title The Missing Toy Drum in the Store Room
setting workshop
lost toy_drum
area A Mail Room
area B Paint Room
area C Store Room
area D Toy Bench
kind 2 block postbox
kind j block paint pot
kind k block sack
kind w block workbench
kind u sit stool
grid Workshop 5 5
A.. A2. D.. D.. D..
A.. A.. D.. Du. Bj.
C.. D.. Dw. D.. B..
C.. C.. Du. D.. B..
C.. C.. Ck. D.. B..
person P Pebble f
person J Juniper f
person M Mrs_Claus f
person S Santa m
silent ? Toy_drum m
clue P is in C
clue P is corner
clue J is beside 2
clue M is beside w
clue S is beside j
extra M is col 3
solution P=1:5:1 J=1:2:2 M=1:4:3 S=1:3:5 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 11,
    id: 'book-christmas-03-11',
    tier: 'easy',
    size: '5x5',
    sha256: 'ffde992b7f3f32e4ae02c6f74ff6678f9f90d0dafc8ff8157b042f215a4af95e',
    text: '''
case book-christmas-03-11
title The Lost Present in the Sleigh Shed
setting stable
lost present
area A Stalls
area B Frozen Pond
area C Paddock
area D Sleigh Shed
kind h sit hay bale
kind z block feed bin
kind i block ice hole
kind t block trough
kind g sit sleigh
grid Stable 5 5
B.. B.. Az1 Ah. A..
Bi. B.. Az1 A.. A..
C.. A.. A.. A.. D..
Ct2 C.. Dg3 Dg3 D..
Ct2 C.. D.. D.. D..
person J Juniper f
person F Frosty m
person T Tinsel m
person V Vixen f
silent ? Present m
barred animals V off g
barred outdoors F A D off g
clue J is on g
clue F is col 1
clue T is on h
clue V is in A
extra V is col 5
solution J=1:4:3 F=1:3:1 T=1:1:4 V=1:2:5 ?=1:5:2
''',
  ),
  FrozenBookCase(
    number: 12,
    id: 'book-christmas-03-12',
    tier: 'easy',
    size: '5x5',
    sha256: '58378000493108f350082358c91226267af3cf5eb44ef465899b5839faee536c',
    text: '''
case book-christmas-03-12
title The Lost Star in the Stalls
setting stable
lost star
area A Sleigh Shed
area B Tack Room
area C Hay Loft
area D Stalls
kind g sit sleigh
kind q block crate
kind 0 block saddle rack
kind h sit hay bale
kind z block feed bin
grid Stable 5 5
C.. Ch. C.. C.. C..
C.. C.. C.. A.. D..
C.. Ch. A.. A.. Dh.
Cz2 B0. B.. A.. Ag1
Cz2 A.. A.. Aq. Ag1
person S Santa m
person J Juniper f
person T Tinsel m
person C Comet m
silent ? Star m
barred animals C off g
clue S is in C
clue J is on h
clue T is beside z
clue C is beside g
extra S is row 2
extra J is col 2
solution S=1:2:3 J=1:1:2 T=1:3:1 C=1:4:4 ?=1:5:5
''',
  ),
  FrozenBookCase(
    number: 13,
    id: 'book-christmas-03-13',
    tier: 'easy',
    size: '6x6',
    sha256: 'f48f1735fb7ad51764beebe012e8f934a91a00cb59caa20151323b5b12fc0314',
    text: '''
case book-christmas-03-13
title The Lost Sleigh Bell in the Tack Room
setting stable
lost bell
area A Stalls
area B Pine Wood
area C Tack Room
area D Frozen Pond
area E Paddock
kind t block trough
kind q block crate
kind e block pine tree
kind 0 block saddle rack
kind i block ice hole
grid Stable 6 6
C0. C0. C.. Be. Be. B..
C.. C.. B.. B.. B.. B..
A.. A.. A.. B.. B.. B..
A.. A.. A.. E.. E.. Et2
A.. A.. Aq. E.. E.. Et2
At1 At1 Di. D.. E.. E..
person B Blitzen m
person N Noel m
person G Ginger m
person P Pebble f
person C Comet m
silent ? Bell m
clue B is in A
clue N is in D
clue G is row 1
clue P is beside q
clue C is beside t
clue C is col 1
extra B is col 2
solution B=1:3:2 N=1:6:4 G=1:1:6 P=1:4:3 C=1:5:1 ?=1:2:5
''',
  ),
  FrozenBookCase(
    number: 14,
    id: 'book-christmas-03-14',
    tier: 'easy',
    size: '6x6',
    sha256: '4cf9cc5e4a8c1c8886be5119698333f104f98a597cea8b818ce0d80fbccc2b2d',
    text: '''
case book-christmas-03-14
title The Lost Mitten in the Hay Loft
setting stable
lost mitten
area A Sleigh Shed
area B Pine Wood
area C Hay Loft
area D Tack Room
area E Frozen Pond
kind g sit sleigh
kind u sit stool
kind e block pine tree
kind o sit log
kind h sit hay bale
kind 0 block saddle rack
kind i block ice hole
grid Stable 6 6
A.. D.. D0. Ei. E.. E..
A.. D.. D.. C.. C.. Ch.
Au. A.. A.. Bo. Be. C..
A.. Ag1 B.. B.. B.. Be.
A.. Ag1 B.. Bg2 B.. B..
A.. A.. B.. Bg2 B.. B..
person G Ginger m
person B Blitzen m
person V Vixen f
person T Tinsel m
person D Dasher m
silent ? Mitten m
barred animals BVD off g u
clue G is on g
clue G is row 4
clue B is in D
clue V is on o
clue T is beside i
clue D is beside g
extra B is beside 0
extra D is in A
extra D is col 1
solution G=1:4:2 B=1:2:3 V=1:3:4 T=1:1:5 D=1:5:1 ?=1:6:6
''',
  ),
  FrozenBookCase(
    number: 15,
    id: 'book-christmas-03-15',
    tier: 'normal',
    size: '6x6',
    sha256: 'e2c3491364358d054eb49fe09a455b4f92d37bc9e763430442af0305b3c1eb59',
    text: '''
case book-christmas-03-15
title The Lost Candy Cane in the Paddock
setting stable
lost candy_cane
area A Sleigh Shed
area B Stalls
area C Tack Room
area D Paddock
area E Pine Wood
kind g sit sleigh
kind k block sack
kind t block trough
kind 0 block saddle rack
kind f block fence
kind e block pine tree
grid Stable 6 6
A.. Ag1 Ag1 A.. A.. A..
D.. B.. B.. A.. Ak. A..
D.. D.. B.. Bt2 Bt2 Ee.
D.. D.. C.. C0. C.. E..
D.. D.. D.. E.. Ee. E..
Df3 Df3 Df3 E.. E.. E..
person B Blitzen m
person C Comet m
person S Santa m
person T Tinsel m
person N Noel m
silent ? Candy_cane m
barred animals BC off g
clue B dir N -1 -1
clue C is line col 0
clue S offset C * -2
clue S with C
clue T is beside t
clue N is row 5
extra B is line col f
extra B is line row 0
extra C is areacorner
extra C is not border
extra S is in A
extra N is border
solution B=1:4:1 C=1:2:4 S=1:1:2 T=1:3:3 N=1:5:6 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 16,
    id: 'book-christmas-04-16',
    tier: 'easy',
    size: '5x5',
    sha256: '395a361217312054b57208105b317efc1b3a8661ffc19ab7e4361b7281be2a1c',
    text: '''
case book-christmas-04-16
title The Lost Snow Globe in the Post Office
setting village
lost snow_globe
area A Post Office
area B Bakery
area C Market
area D Square
kind e block postbox
kind z block pastry case
kind y block stall
kind w sit long bench
grid Village 5 5
D.. D.. A.. Ae. A..
D.. D.. A.. A.. C..
Dw2 D.. B.. B.. C..
Dw2 D.. B.. C.. Cy.
Dw2 D.. B.. Bz1 Bz1
person J Juniper f
person D Dasher m
person V Vixen f
person C Comet m
silent ? Snow_globe m
barred animals DVC A B off w
clue J is in B
clue D is corner
clue V is col 4
clue C is beside y
extra J is col 3
extra D is in D
solution J=1:5:3 D=1:1:1 V=1:4:4 C=1:3:5 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 17,
    id: 'book-christmas-04-17',
    tier: 'easy',
    size: '5x5',
    sha256: '9bfeef211b14e936e8160c1d63859e09d7b2db93cbbe1e4955648d5b6212dea0',
    text: '''
case book-christmas-04-17
title The Lost Stocking in the Ice Rink
setting village
lost stocking
area A Post Office
area B Market
area C Square
area D Ice Rink
kind e block postbox
kind 3 sit mail sacks
kind y block stall
kind l block lantern
kind j sit sledge
grid Village 5 5
A.. A.. D.. Dj. D..
Ae. D.. D.. Dj. B..
A31 A31 C.. C.. B..
A.. A.. A.. Cl. B..
A.. By. B.. By. B..
person B Blitzen m
person N Noel m
person V Vixen f
person C Comet m
silent ? Stocking m
barred animals BVC A off 3 j
clue B is corner
clue N is beside e
clue V is col 4
clue C is col 2
extra B is row 5
solution B=1:5:5 N=1:1:1 V=1:3:4 C=1:2:2 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 18,
    id: 'book-christmas-04-18',
    tier: 'easy',
    size: '6x6',
    sha256: '89c1c81aa08b755117e32cd08ce2f84db69caa42558e8282321d1673f044e601',
    text: '''
case book-christmas-04-18
title The Lost Wreath in the Square
setting village
lost wreath
area A Square
area B Post Office
area C Ice Rink
area D Inn
area E Snowy Lane
kind m sit bench
kind e block postbox
kind 8 block snow bank
kind 2 sit toboggan
kind f block fireplace
kind g sit sleigh
grid Village 6 6
C.. C.. E.. E.. E.. E..
C.. C.. C.. E.. E.. E..
C22 C22 C.. C.. C81 Eg3
A.. B.. C.. C.. C81 Eg3
Am. B.. C.. Df. D.. D..
A.. Be. B.. D.. D.. D..
person S Santa m
person G Ginger m
person P Pebble f
person B Blitzen m
person N Noel m
silent ? Wreath m
barred animals B B D off m 2 g
clue S is in B
clue S is row 5
clue G is col 5
clue P is on g
clue P is row 4
clue B is in E
clue B is col 4
clue N is beside 2
clue N is row 2
extra G is in D
solution S=1:5:2 G=1:6:5 P=1:4:6 B=1:1:4 N=1:2:1 ?=1:3:3
''',
  ),
  FrozenBookCase(
    number: 19,
    id: 'book-christmas-04-19',
    tier: 'easy',
    size: '6x6',
    sha256: '22ba1901e63d50603c998c7476e267309f0354fba61cc7f45a138be8aa1224f3',
    text: '''
case book-christmas-04-19
title The Lost Toy Train in the Market
setting village
lost toy_train
area A Snowy Lane
area B Post Office
area C Square
area D Inn
area E Market
kind i block hedge
kind e block postbox
kind f block fireplace
kind y block stall
kind 4 sit wagon
kind m sit bench
grid Village 6 6
Ai1 B.. B.. Be. E.. E..
Ai1 A.. B.. B.. Ey. E..
A.. E.. E.. E43 E43 E..
C.. E.. E.. Em. D.. D..
C.. C.. E.. E.. D.. Df.
Ci2 Ci2 E.. E.. D.. D..
person D Dasher m
person G Ginger m
person S Santa m
person V Vixen f
person T Tinsel m
silent ? Toy_train m
barred animals DV B D off 4 m
clue D is in C
clue G is col 5
clue G is beside f
clue S is in B
clue V is col 2
clue T is beside e
clue T is col 4
extra D is col 1
extra S is row 1
extra V is in E
solution D=1:4:1 G=1:5:5 S=1:1:3 V=1:3:2 T=1:2:4 ?=1:6:6
''',
  ),
  FrozenBookCase(
    number: 20,
    id: 'book-christmas-04-20',
    tier: 'normal',
    size: '6x6',
    sha256: '614ea05a055f4ab0186b43cea52a9628f35b8d861cf35a4b77980a4220768f1f',
    text: '''
case book-christmas-04-20
title The Lost Toy Drum in the Ice Rink
setting village
lost toy_drum
area A Ice Rink
area B Bakery
area C Post Office
area D Market
area E Square
kind 9 block ice sculpture
kind o block bread oven
kind e block postbox
kind 3 sit mail sacks
kind y block stall
kind q block crate
kind x block fir tree
grid Village 6 6
C33 Dy. A91 A91 A.. A..
C33 D.. D.. E.. E.. Ex.
C.. C.. D.. Dq. D.. Dy.
C.. C32 C32 Dq. Bo. D..
C.. C.. Ce. C.. B.. D..
C.. C.. C.. C.. C.. D..
person T Tinsel m
person P Pebble f
person V Vixen f
person N Noel m
person F Frosty m
silent ? Toy_drum m
barred animals V B C off 3
barred outdoors F B C
clue T dir V 0 -1
clue P is beside e
clue V is in A
clue N only on 3
clue N is row 2
clue F offset P * 1
extra T is row 6
extra T is line col 9
extra P is line row e
extra F is line row q
extra F is not border
solution T=1:6:4 P=1:5:2 V=1:1:5 N=1:2:1 F=1:3:3 ?=1:4:6
''',
  ),
  FrozenBookCase(
    number: 21,
    id: 'book-christmas-05-21',
    tier: 'easy',
    size: '5x5',
    sha256: '5c0980b3ac73ecf87da36c5e8cce0dfa2c1a014ad752d0760231e7348758e1fb',
    text: '''
case book-christmas-05-21
title The Hidden Present in the Town Hall
setting wintertown
lost present
area A Snowy Park
area B Christmas Market
area C Chocolate Shop
area D Town Hall
kind i sit sledge
kind s block stall
kind d sit wagon
kind z block praline counter
kind t block table
kind h sit chair
kind f block fir tree
grid Winter_Town 5 5
C.. C.. C.. C.. Ct.
C.. Cz2 C.. C.. Ch.
C.. Cz2 B.. Ai. Df.
B.. B.. B.. A.. D..
B.. Bd1 Bd1 Bs. D..
person C Comet m
person P Pebble f
person B Blitzen m
person M Mrs_Claus f
silent ? Present m
barred animals CB C D off i d h
clue C is row 3
clue P is on h
clue B is beside i
clue M is beside z
solution C=1:3:3 P=1:2:5 B=1:4:4 M=1:1:2 ?=1:5:1
''',
  ),
  FrozenBookCase(
    number: 22,
    id: 'book-christmas-05-22',
    tier: 'easy',
    size: '5x5',
    sha256: '74d3c9bada34889024814771acb3eb1321877cbe6e6ee30def2d07b7ae73caf3',
    text: '''
case book-christmas-05-22
title The Hidden Star in the Clock Square
setting wintertown
lost star
area A Snowy Park
area B Christmas Market
area C Town Hall
area D Clock Square
kind j block pine tree
kind s block stall
kind r sit rug
kind u block clock
grid Winter_Town 5 5
Aj. C.. Cr. C.. C..
A.. A.. C.. C.. C..
A.. D.. C.. C.. C..
D.. D.. Cr. Bs. B..
Du. B.. B.. B.. Bs.
person V Vixen f
person P Pebble f
person M Mrs_Claus f
person D Dasher m
silent ? Star m
barred animals VD C
clue V is col 5
clue P is beside j
clue M is on r
clue D is in D
extra D is col 2
solution V=1:4:5 P=1:2:1 M=1:1:3 D=1:3:2 ?=1:5:4
''',
  ),
  FrozenBookCase(
    number: 23,
    id: 'book-christmas-05-23',
    tier: 'easy',
    size: '6x6',
    sha256: '488a69857a0f3a30a11d89e7b10659c5fd57c77657ad19214b828e149abc71c9',
    text: '''
case book-christmas-05-23
title The Hidden Sleigh Bell in the Snowy Park
setting wintertown
lost bell
area A Christmas Market
area B Snowy Park
area C Clock Square
area D Toy Shop
area E Town Hall
kind s block stall
kind b sit bench
kind u block clock
kind x sit sleigh
kind v block toy counter
kind 3 block reception desk
kind h sit chair
grid Winter_Town 6 6
C.. C.. E33 E.. E.. E..
C.. C.. E33 E.. E.. E..
Cx1 Cu. C.. Eh. E.. E..
Cx1 C.. C.. Eh. A.. As.
B.. B.. B.. D.. D.. D..
Bb. B.. B.. D.. Dv2 Dv2
person J Juniper f
person B Blitzen m
person F Frosty m
person G Ginger m
person T Tinsel m
silent ? Bell m
barred animals B D E off b x h
barred outdoors F D E off x
clue J is beside x
clue B is col 3
clue F is in A
clue G is on h
clue T is beside v
extra B is in B
extra T is row 5
solution J=1:2:1 B=1:6:3 F=1:4:5 G=1:3:4 T=1:5:6 ?=1:1:2
''',
  ),
  FrozenBookCase(
    number: 24,
    id: 'book-christmas-05-24',
    tier: 'easy',
    size: '6x6',
    sha256: '5a133d82e5b20ba93e3073552a04303a64f46297e6e961ebd193e7a60a2681b3',
    text: '''
case book-christmas-05-24
title The Hidden Mitten in the Town Hall
setting wintertown
lost mitten
area A Carol Hall
area B Clock Square
area C Toy Shop
area D Town Hall
area E Snowy Park
kind k sit long bench
kind f block fir tree
kind r sit rug
kind u block clock
kind v block toy counter
kind h sit chair
kind w block hedge
grid Winter_Town 6 6
Bu. A.. D.. D.. D.. Dh.
B.. A.. A.. A.. A.. Ak1
B.. Cv2 A.. Af. A.. Ak1
B.. Cv2 A.. E.. A.. Ak1
B.. C.. A.. E.. E.. A..
B.. C.. A.. Ew3 Ew3 Ar.
person N Noel m
person B Blitzen m
person M Mrs_Claus f
person P Pebble f
person F Frosty m
silent ? Mitten m
barred animals B A C D off k h
barred outdoors F A C D
clue N is on k
clue N is row 3
clue B is beside w
clue M is beside h
clue P is in C
clue F is beside u
solution N=1:3:6 B=1:5:4 M=1:1:5 P=1:6:2 F=1:2:1 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 25,
    id: 'book-christmas-05-25',
    tier: 'normal',
    size: '6x6',
    sha256: '1fc41d328796ae5283345919470499e8fe2b5168056506a662237e96f852c46c',
    text: '''
case book-christmas-05-25
title The Hidden Candy Cane in the Town Hall
setting wintertown
lost candy_cane
area A Chocolate Shop
area B Town Hall
area C Toy Shop
area D Clock Square
area E Christmas Market
kind z block praline counter
kind h sit chair
kind v block toy counter
kind u block clock
kind s block stall
grid Winter_Town 6 6
A.. A.. Az1 A.. C.. Cv2
D.. D.. Az1 A.. A.. Cv2
Bh. D.. A.. A.. A.. C..
B.. D.. E.. E.. Es. C..
B.. D.. Es. E.. E.. C..
D.. Du. E.. E.. E.. C..
person S Santa m
person V Vixen f
person D Dasher m
person B Blitzen m
person C Comet m
silent ? Candy_cane m
barred animals VDBC A B C off h
clue S is beside v
clue V is line row h
clue D offset B -2 *
clue B is col 4
clue C is beside s
extra V is not border
extra D is line row v
extra D is areacorner
extra B is line row s
extra C is line col s
extra C is line col z
solution S=1:1:5 V=1:3:2 D=1:2:1 B=1:4:4 C=1:6:3 ?=1:5:6
''',
  ),
  FrozenBookCase(
    number: 26,
    id: 'book-christmas-06-26',
    tier: 'normal',
    size: '6x6',
    sha256: 'd55694394572158c4765bb830b75b104392439c416f05426bcef7c4144027dcc',
    text: '''
case book-christmas-06-26
title The Secret Snow Globe in the Coffee House
setting wintercity
lost snow_globe
area A Department Store
area B Rooftop Garden
area C Skating Rink
area D Coffee House
area E Station Hall
kind h block service counter
kind a sit armchair
kind g block pine tree
kind n block snow pile
kind d block table
kind i sit chair
kind 2 block suitcase
grid Winter_City 6 6
A.. A.. A.. D.. D.. Dd.
C.. A.. A.. Aa. D.. Di.
Cn. A.. Ah1 E2. E.. E2.
A.. A.. Ah1 E.. E.. E..
A.. A.. A.. Bg. Bg. E..
A.. B.. B.. B.. B.. B..
open Winter_City 2 4 N door
open Winter_City 2 6 S door
open Winter_City 5 5 N door
person D Dasher m
person N Noel m
person J Juniper f
person V Vixen f
person P Pebble f
silent ? Snow_globe m
barred animals DV A D E off a i
clue D offset J * -1
clue N is in A
clue J is line row d
clue V offset N -1 *
clue P is front door
extra D is in B
extra N is line row h
extra N only beside h
extra J is in D
extra V is border
extra V is col 1
extra P is line col g
extra P is not border
solution D=1:6:3 N=1:3:2 J=1:1:4 V=1:2:1 P=1:4:5 ?=1:5:6
''',
  ),
  FrozenBookCase(
    number: 27,
    id: 'book-christmas-06-27',
    tier: 'normal',
    size: '6x6',
    sha256: 'ecd4640b5e3c1cd9a768cad592efff678495f922ff5ef3dbba55daed356fa452',
    text: '''
case book-christmas-06-27
title The Hidden Stocking in the Coffee House
setting wintercity
lost stocking
area A Avenue
area B Skating Rink
area C Rooftop Garden
area D Bus Stop
area E Coffee House
kind y block hedge
kind g block pine tree
kind e sit sleigh
kind n block snow pile
kind p sit bus
kind d block table
kind i sit chair
grid Winter_City 6 6
E.. Ei. Ed. E.. Dp3 D..
B.. E.. E.. D.. Dp3 D..
B.. Bn. A.. D.. Dp3 D..
A.. A.. A.. Ag. Ag. A..
A.. A.. Ay1 Ay1 A.. C..
A.. Ae2 Ae2 A.. A.. Cg.
person N Noel m
person J Juniper f
person V Vixen f
person B Blitzen m
person P Pebble f
silent ? Stocking m
barred animals VB E off e p i
clue N with P
clue N only beside i
clue J is on p
clue V is areacorner
clue V is beside e
clue B is in C
clue P dir N 0 1
extra J is not border
extra P is col 4
extra P is line row p
solution N=1:2:2 J=1:3:5 V=1:6:1 B=1:5:6 P=1:1:4 ?=1:4:3
''',
  ),
  FrozenBookCase(
    number: 28,
    id: 'book-christmas-06-28',
    tier: 'normal',
    size: '7x7',
    sha256: '70d1db6436994c123008329cadb4c456ca587c50cd767d2e69dd2b765f2e64e8',
    text: '''
case book-christmas-06-28
title The Hidden Wreath in the Avenue
setting wintercity
lost wreath
area A Skating Rink
area B Avenue
area C Department Store
area D Bus Stop
area E Station Hall
area F Coffee House
kind k block snow bank
kind g block pine tree
kind h block service counter
kind a sit armchair
kind p sit bus
kind r block crate
kind d block table
kind i sit chair
grid Winter_City 7 7
Ch2 C.. C.. C.. Ca. D.. D..
Ch2 C.. Ca. C.. C.. D.. D..
C.. C.. B.. A.. A.. Dp3 D..
F.. B.. B.. A.. Ak1 Dp3 D..
F.. Fi. Bg. A.. Ak1 Dp3 D..
F.. Fd. Fd. F.. E.. Er. E..
F.. F.. Fi. E.. E.. E.. Er.
open Winter_City 3 3 N door
open Winter_City 4 2 S door
open Winter_City 5 5 S door
open Winter_City 5 6 S door
open Winter_City 6 5 W door
person V Vixen f
person B Blitzen m
person J Juniper f
person D Dasher m
person G Ginger m
person P Pebble f
silent ? Wreath m
barred animals VBD C E F off a p i
clue V is front door
clue B offset G -1 *
clue J is col 6
clue D is not on p
clue G is on a
clue P alone
clue P is line row g
extra V is line col i
extra V is in B
extra B is line col r
extra B is border
extra J is line row i
extra D is col 4
extra D is in A
extra P is in F
solution V=1:4:2 B=1:1:7 J=1:7:6 D=1:3:4 G=1:2:3 P=1:5:1 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 29,
    id: 'book-christmas-06-29',
    tier: 'normal',
    size: '7x7',
    sha256: '48cd4f78217037240be18c48f0abe55abd04477b7cdb8f702476a39fd1c49024',
    text: '''
case book-christmas-06-29
title The Hidden Toy Train in the Bus Stop
setting wintercity
lost toy_train
area A Rooftop Garden
area B Avenue
area C Station Hall
area D Bus Stop
area E Skating Rink
area F Coffee House
kind g block pine tree
kind l block lantern
kind 2 block suitcase
kind h block service counter
kind p sit bus
kind n block snow pile
kind w block coffee bar
grid Winter_City 7 7
C.. C.. E.. E.. E.. F.. Fw3
C.. C2. E.. E.. E.. F.. Fw3
C.. C.. E.. En. En. F.. F..
C.. Ch1 C.. C2. B.. Bl. B..
C.. Ch1 C.. C.. D.. Dp2 D..
C.. A.. A.. A.. D.. Dp2 D..
Ag. A.. A.. Ag. D.. Dp2 D..
person P Pebble f
person G Ginger m
person J Juniper f
person M Mrs_Claus f
person D Dasher m
person S Santa m
silent ? Toy_train m
barred animals D C F off p
clue P is line row l
clue G offset M * -3
clue G with P
clue J dir P 1 0
clue M is row 6
clue M is on p
clue D is col 4
clue D is not beside n
clue S is in F
extra P is beside h
extra G is line row h
extra J is line row g
extra J is line row p
extra S only beside w
extra S is areacorner
solution P=1:4:1 G=1:5:3 J=1:7:2 M=1:6:6 D=1:1:4 S=1:3:7 ?=1:2:5
''',
  ),
  FrozenBookCase(
    number: 30,
    id: 'book-christmas-06-30',
    tier: 'hard',
    size: '7x7',
    sha256: 'bb9567aeefda6e975f5cac1f24d6750ac058e8ed2d225717b8305d91727bcf4f',
    text: '''
case book-christmas-06-30
title The Hidden Toy Drum in the Rooftop Garden
setting wintercity
lost toy_drum
area A Rooftop Garden
area B Station Hall
area C Coffee House
area D Bus Stop
area E Department Store
area F Skating Rink
kind y block hedge
kind r block crate
kind d block table
kind i sit chair
kind o sit stool
kind p sit bus
kind h block service counter
kind s sit sledge
grid Winter_City 7 7
D.. D.. C.. C.. C.. Co. C..
D.. Dp2 C.. C.. C.. Cd. C..
D.. Dp2 Ci. C.. C.. C.. C..
D.. Dp2 Cd. E.. E.. F.. Fs.
A.. A.. A.. A.. E.. Eh3 Eh3
A.. Ay1 Ay1 A.. E.. E.. E..
Br. B.. B.. B.. B.. E.. E..
open Winter_City 1 7 E window
open Winter_City 7 3 S window
person M Mrs_Claus f glasses
person G Ginger m scarf
person J Juniper f hat,glasses
person D Dasher m
person P Pebble f
person F Frosty m hat,glasses,scarf
silent ? Toy_drum m
barred animals D B C E off i o p s
barred outdoors F B C E off p
clue M is row 2
clue G is line col d
clue J is in B|E
clue D dir P 1 0
clue P is front window
clue F is in A
clue F others m 0
clue F is not beside y
clue * group scarf border
extra M is in D|F
extra G is in A|B
extra J is line row y
extra J is not border
extra D is in B|F
extra D is in F
solution M=1:2:2 G=1:7:3 J=1:6:5 D=1:4:6 P=1:1:7 F=1:5:1 ?=1:3:4
''',
  ),
  FrozenBookCase(
    number: 31,
    id: 'book-christmas-07-31',
    tier: 'normal',
    size: '6x6',
    sha256: '802aa376a175a9613c74d80facb837e84371576583da8e67cc56eccabaaa2593',
    text: '''
case book-christmas-07-31
title The Secret Present in the Ski Lift
setting ski
lost present
area A Chalet
area B Ski Lift
area C Pine Forest
area D Sun Terrace
area E Rental Hut
kind e block table
kind m block ski lift
kind p block ski rack
kind j block pine tree
kind l block lantern
grid Ski_Slope 6 6
C.. C.. C.. C.. Ep3 B..
Cj. C.. Cj. E.. Ep3 B..
A.. Ae. C.. E.. Bm. B..
D.. D.. D.. Bp1 Bp1 B..
D.. D.. Dl. B.. B.. B..
Dp2 Dp2 D.. D.. B.. B..
person D Dasher m
person T Tinsel m
person J Juniper f
person S Santa m
person G Ginger m
silent ? Present m
barred animals D A E
clue D is line row e
clue T with J
clue J is not border
clue S offset G -3 *
clue S is beside j
clue G is row 5
extra D is border
extra T is line row p
extra T is areacorner
extra J is line col l
extra S is line col p
extra G is beside p
extra G is in B
solution D=1:3:6 T=1:6:4 J=1:4:3 S=1:2:2 G=1:5:5 ?=1:1:1
''',
  ),
  FrozenBookCase(
    number: 32,
    id: 'book-christmas-07-32',
    tier: 'normal',
    size: '6x6',
    sha256: '561a20ba87e64242e12e50a225a1dfd0b24096732790e9c26f1efa3e81fbb4af',
    text: '''
case book-christmas-07-32
title The Secret Star in the Sun Terrace
setting ski
lost star
area A Rental Hut
area B Sun Terrace
area C Pine Forest
area D Ski Lift
area E Chalet
kind p block ski rack
kind o sit stool
kind j block pine tree
kind n block snow pile
kind m block ski lift
kind a sit armchair
grid Ski_Slope 6 6
Ap1 A.. C.. Cj. C.. C..
Ap1 A.. A.. C.. C.. C..
A.. Ao. B.. C.. Cj. Cn.
A.. B.. Bp2 Bp2 C.. Cn.
A.. A.. B.. D.. E.. Ea.
A.. A.. Dm. D.. D.. E..
person M Mrs_Claus f
person B Blitzen m
person V Vixen f
person J Juniper f
person T Tinsel m
silent ? Star m
barred animals BV A E off o a
clue M dir T -1 -1
clue M only on o
clue B only beside n
clue V offset B 3 *
clue J is line col j
clue T is not beside j
extra V is not border
extra V is beside p
extra J is line row j
extra T is line row m
extra T is in D
solution M=1:3:2 B=1:2:6 V=1:5:3 J=1:1:5 T=1:6:4 ?=1:4:1
''',
  ),
  FrozenBookCase(
    number: 33,
    id: 'book-christmas-07-33',
    tier: 'normal',
    size: '7x7',
    sha256: '1bc5fad6e88120d6e00b6ec5e9c76ddcde2a9b9fab387229d23a94e71d12c574',
    text: '''
case book-christmas-07-33
title The Secret Sleigh Bell in the Pine Forest
setting ski
lost bell
area A Slope
area B Pine Forest
area C Sun Terrace
area D Chalet
area E Ski Lift
area F Rental Hut
kind s sit sledge
kind j block pine tree
kind p block ski rack
kind u block long table
kind m block ski lift
kind w block service counter
kind o sit stool
grid Ski_Slope 7 7
F.. F.. F.. F.. F.. A.. A..
F.. F.. F.. Fo. Fw4 E.. A..
F.. Fp3 D.. F.. Fw4 Em. As.
F.. Fp3 D.. Du2 Du2 D.. D..
B.. B.. D.. B.. D.. D.. D..
B.. B.. Bj. B.. Cp1 Cp1 D..
B.. B.. Bj. B.. C.. C.. C..
person J Juniper f
person V Vixen f
person F Frosty m
person P Pebble f
person D Dasher m
person C Comet m
silent ? Bell m
barred animals VDC D F off s o
barred outdoors F D F
clue J is beside p
clue V is beside m
clue F dir V 1 0
clue P is row 5
clue P is not in B
clue D is line col p
clue C is col 5
extra J is col 1
extra F is in A
extra F is line row w
extra P is not border
extra D is beside j
extra C is border
solution J=1:4:1 V=1:2:6 F=1:3:7 P=1:5:3 D=1:6:2 C=1:7:5 ?=1:1:4
''',
  ),
  FrozenBookCase(
    number: 34,
    id: 'book-christmas-07-34',
    tier: 'normal',
    size: '7x7',
    sha256: '7f4fba7fc9e6a37726d38c8853611347a877514863acd41dbc60ffb74504fccb',
    text: '''
case book-christmas-07-34
title The Secret Mitten in the Slope
setting ski
lost mitten
area A Slope
area B Pine Forest
area C Rental Hut
area D Sun Terrace
area E Summit
area F Chalet
kind n block snow pile
kind j block pine tree
kind z block log pile
kind p block ski rack
kind e block table
kind i sit chair
kind q sit long bench
kind l block lantern
kind a sit armchair
grid Ski_Slope 7 7
A.. An. E.. E.. El. E.. E..
A.. A.. Eq3 Eq3 Eq3 E.. E..
Di. De. E.. E.. E.. E.. E..
D.. D.. C.. Bj. E.. E.. E..
Cp2 Cp2 C.. B.. B.. F.. F..
Bz1 Bz1 Bz1 B.. B.. F.. F..
B.. B.. B.. F.. F.. Fa. Fa.
person S Santa m
person F Frosty m
person C Comet m
person J Juniper f
person M Mrs_Claus f
person B Blitzen m
silent ? Mitten m
barred animals CB C F off i q a
barred outdoors F C F
clue S is on i
clue F is in E
clue C is line col l
clue J offset M -3 *
clue J only beside n
clue M is col 6
clue B is line col z
clue B only beside q
extra F is line col a
extra F is row 4
extra C is in B
extra M is in F
extra M is not border
solution S=1:3:1 F=1:4:7 C=1:6:5 J=1:2:2 M=1:5:6 B=1:1:3 ?=1:7:4
''',
  ),
  FrozenBookCase(
    number: 35,
    id: 'book-christmas-07-35',
    tier: 'hard',
    size: '7x7',
    sha256: '718df44d1ce208e5e7c9fd602b70cc60e834659bc81b36056d4993e1d750b29f',
    text: '''
case book-christmas-07-35
title The Secret Candy Cane in the Summit
setting ski
lost candy_cane
area A Summit
area B Ski Lift
area C Sun Terrace
area D Slope
area E Rental Hut
area F Chalet
kind l block lantern
kind m block ski lift
kind h block barrier
kind i sit chair
kind s sit sledge
kind p block ski rack
kind u block long table
grid Ski_Slope 7 7
B.. Bh1 B.. A.. Al. A.. C..
B.. Bh1 B.. A.. A.. C.. C..
B.. Bh1 Bm. A.. A.. C.. C..
B.. B.. B.. A.. Al. Ci. F..
B.. D.. B.. E.. E.. E.. Fu3
B.. Ds. E.. E.. E.. Ep2 Fu3
D.. Ds. D.. D.. D.. Ep2 F..
open Ski_Slope 4 6 E door
open Ski_Slope 5 3 E door
person T Tinsel m hat
person F Frosty m scarf
person N Noel m glasses,scarf
person D Dasher m hat
person G Ginger m
person J Juniper f hat,scarf
silent ? Candy_cane m
barred animals D E F off i s
barred outdoors F E F
clue T only beside i
clue F is on s
clue F others any 1
clue N is line row s
clue D is not beside l
clue G is in C
clue J is in B|C
clue J is front door
extra N is in B|D
extra N is in D|E
extra D is row 2
extra D is in A|B
extra G is col 7
extra G is areacorner
solution T=1:3:6 F=1:6:2 N=1:7:5 D=1:2:4 G=1:1:7 J=1:5:3 ?=1:4:1
''',
  ),
  FrozenBookCase(
    number: 36,
    id: 'book-christmas-08-36',
    tier: 'normal',
    size: '6x6',
    sha256: '57b2b1e67ca8d82356121a810907dce8a8c44acc3d7eb7b31d3cacf2e5a680d1',
    text: '''
case book-christmas-08-36
title The Secret Snow Globe in the Fishing Hut
setting frozenlake
lost snow_globe
area A Open Ice
area B Boat House
area C Fishing Hut
area D Jetty
area E Warming Hut
kind i block ice hole
kind 0 sit canoe
kind y block barrel
kind a block table
kind t sit stool
kind b sit bench
kind f block fireplace
grid Frozen_Lake 6 6
E.. A.. A.. Ai. A.. Ai.
E.. E.. D.. A.. A.. A..
C.. Ef. Db. A.. A.. A..
C.. Ct. B01 B.. B.. A..
C.. Ca. B01 By. B.. B..
B.. B.. B.. B.. B.. B..
open Frozen_Lake 6 4 S window
person M Mrs_Claus f
person P Pebble f
person D Dasher m
person N Noel m
person B Blitzen m
silent ? Snow_globe m
barred animals DB C E off 0 t b
clue M is row 2
clue P is line col a
clue D alone
clue N only on b
clue B is front window
extra M is in E
extra P is areacorner
extra P is not border
extra D is in A
extra D is beside i
solution M=1:2:1 P=1:4:2 D=1:1:5 N=1:3:3 B=1:6:4 ?=1:5:6
''',
  ),
  FrozenBookCase(
    number: 37,
    id: 'book-christmas-08-37',
    tier: 'normal',
    size: '6x6',
    sha256: 'e9e379700ad4bd37b502897b0005dde0455321d425659ec1a9e077aba891ecd6',
    text: '''
case book-christmas-08-37
title The Secret Stocking in the Jetty
setting frozenlake
lost stocking
area A Fishing Hut
area B Island
area C Jetty
area D Warming Hut
area E Open Ice
kind c block crate
kind g sit log
kind d block pine tree
kind b sit bench
kind f block fireplace
kind 4 sit corner sofa
kind u sit rug
kind i block ice hole
grid Frozen_Lake 6 6
B.. B.. D.. D.. Du. D41
B.. B.. D.. D.. D41 D41
B.. B.. Df. D.. D.. D..
B.. Bg. D.. E.. E.. Ei.
Bd. B.. A.. A.. C.. Cb.
B.. Ac. A.. A.. C.. C..
person D Dasher m
person T Tinsel m
person J Juniper f
person S Santa m
person N Noel m
silent ? Stocking m
barred animals D A D off b 4
clue D is corner
clue T is beside f
clue J offset D * 2
clue J is line row d
clue S is in D
clue N is beside b
extra D is row 1
extra J is line row b
extra S is beside u
extra S is on 4
solution D=1:1:1 T=1:3:4 J=1:5:3 S=1:2:5 N=1:6:6 ?=1:4:2
''',
  ),
  FrozenBookCase(
    number: 38,
    id: 'book-christmas-08-38',
    tier: 'normal',
    size: '7x7',
    sha256: 'eeab246bba725b5ffd9ba9bef92732717664549d7ba6a98aa46f2e7769ae03f1',
    text: '''
case book-christmas-08-38
title The Secret Wreath in the Island
setting frozenlake
lost wreath
area A Open Ice
area B Fishing Hut
area C Warming Hut
area D Island
area E Boat House
area F Shore
kind i block ice hole
kind c block crate
kind f block fireplace
kind a block table
kind x sit fallen tree
kind z sit boat
kind r block log pile
grid Frozen_Lake 7 7
D.. Dx1 A.. A.. Ai. E.. Ez2
D.. Dx1 A.. Ai. E.. E.. Ez2
D.. Dx1 D.. D.. Ec. E.. E..
C.. C.. B.. D.. D.. E.. F..
C.. Ca. Bc. B.. F.. F.. F..
C.. C.. C.. B.. Fr3 Fr3 Fr3
Ca. Cf. C.. B.. F.. F.. F..
person C Comet m
person T Tinsel m
person N Noel m
person V Vixen f
person D Dasher m
person F Frosty m
silent ? Wreath m
barred animals CVD B C off z
barred outdoors F B C E off z
clue C is beside c
clue T only beside f
clue N is row 4
clue N is in B
clue V offset F -3 *
clue V with C
clue D is not in B
clue F is not on x
extra C is line row c
extra V is line row x
extra D only beside x
extra D is col 1
extra F is beside r
extra F is col 7
solution C=1:3:6 T=1:6:2 N=1:4:3 V=1:2:5 D=1:1:1 F=1:5:7 ?=1:7:4
''',
  ),
  FrozenBookCase(
    number: 39,
    id: 'book-christmas-08-39',
    tier: 'normal',
    size: '7x7',
    sha256: 'd3ec6e630ec71785426ee534127c824f16159ad93254ea8cb3ac18420854d84d',
    text: '''
case book-christmas-08-39
title The Secret Toy Train in the Shore
setting frozenlake
lost toy_train
area A Warming Hut
area B Shore
area C Jetty
area D Island
area E Open Ice
area F Fishing Hut
kind f block fireplace
kind d block pine tree
kind r block log pile
kind q sit long bench
kind b sit bench
kind i block ice hole
kind p block snow bank
kind a block table
kind t sit stool
grid Frozen_Lake 7 7
E.. A.. Af. Dr3 Dr3 Dr3 D..
E.. A.. A.. D.. D.. D.. Bd.
E.. Ep4 E.. D.. B.. Br1 B..
E.. Ep4 E.. C.. C.. Br1 B..
F.. Ei. Cq2 Cq2 Cq2 Br1 B..
Ft. E.. C.. C.. C.. B.. B..
Fa. C.. C.. Cb. C.. B.. B..
person B Blitzen m
person N Noel m
person V Vixen f
person S Santa m
person M Mrs_Claus f
person T Tinsel m
silent ? Toy_train m
barred animals BV A F off q b t
clue B only beside p
clue N dir T -1 -1
clue N is line col f
clue V dir M 1 0
clue V is beside r
clue S is row 1
clue M only beside q
clue M is col 4
clue T is not in C
clue T is line col r
extra B is line col a
extra N is not border
extra V is border
extra T is in B
solution B=1:3:1 N=1:2:3 V=1:5:7 S=1:1:2 M=1:4:4 T=1:6:6 ?=1:7:5
''',
  ),
  FrozenBookCase(
    number: 40,
    id: 'book-christmas-08-40',
    tier: 'hard',
    size: '7x7',
    sha256: 'f8ebed23db222a6746692648251d8be5c2930fcb9a6824363517f18b7e5e7eae',
    text: '''
case book-christmas-08-40
title The Secret Toy Drum in the Warming Hut
setting frozenlake
lost toy_drum
area A Shore
area B Island
area C Warming Hut
area D Boat House
area E Open Ice
area F Fishing Hut
kind g sit log
kind 2 block rock
kind f block fireplace
kind z sit boat
kind i block ice hole
kind p block snow bank
kind t sit stool
grid Frozen_Lake 7 7
D.. Dz1 Dz1 D.. E.. Ag. A..
D.. Ft. F.. E.. E.. A.. A..
D.. E.. E.. Ei. E.. A.. A..
E.. E.. E.. E.. E.. Ag. A..
Ep2 Ep2 C.. C.. C.. C.. A..
C.. C.. C.. C.. B.. B.. B..
C.. C.. Cf. C.. B.. B.. B2.
person G Ginger m hat
person C Comet m glasses,scarf
person J Juniper f hat,glasses
person V Vixen f hat,scarf
person M Mrs_Claus f hat
person S Santa m hat
silent ? Toy_drum m
barred animals CV C F off z t
clue G is not on t
clue C is line row g
clue J alonewith G M
clue J is line col p
clue V is row 3
clue V is in C|E
clue M is corner
clue S is in E
clue S is line row z
extra G is in B|C
extra G is in A|C
extra C is col 7
extra J is in C|D
extra V is beside i
extra M is col 1
solution G=1:5:4 C=1:4:7 J=1:6:2 V=1:3:3 M=1:7:1 S=1:1:5 ?=1:2:6
''',
  ),
  FrozenBookCase(
    number: 41,
    id: 'book-christmas-09-41',
    tier: 'hard',
    size: '7x7',
    sha256: '2e1b1f52a16bd47dd8270bf3c5e7449de4400af7bbea3925d7a80f9277b82ff3',
    text: '''
case book-christmas-09-41
title The Forgotten Present in the Bathroom
setting grandma
lost present
area A Bedroom
area B Kitchen
area C Hall
area D Garage
area E Bathroom
area F Snowy Garden
kind b sit bed
kind k block kitchen worktop
kind q block bookshelf
kind a sit car
kind z sit bathtub
kind 3 block pine tree
grid Grandma's_House 7 7
B.. B.. F.. F.. C.. C.. Cq.
Bk2 B.. F.. F.. F.. C.. C..
Bk2 F.. F.. F.. F3. C.. C..
D.. D.. F.. F.. F.. F.. E..
D.. D.. F.. F.. F3. E.. Ez4
D.. D.. A.. A.. A.. Ab1 Ez4
Da3 Da3 D.. A.. A.. Ab1 E..
person J Juniper f scarf
person B Blitzen m hat,glasses,scarf
person M Mrs_Claus f hat
person P Pebble f hat,glasses
person T Tinsel m hat,scarf
person D Dasher m scarf
silent ? Present m
barred animals BD A B C E off b a z
clue J only beside b
clue B is row 5
clue M is in A|B
clue M is not beside k
clue P offset J * 1
clue P is row 2
clue T is on a
clue D is col 4
extra B is in D|F
extra B is in A|F
extra M is border
extra P is in C|F
extra D is in F
extra D is not border
solution J=1:6:5 B=1:5:3 M=1:1:2 P=1:2:6 T=1:7:1 D=1:4:4 ?=1:3:7
''',
  ),
  FrozenBookCase(
    number: 42,
    id: 'book-christmas-09-42',
    tier: 'hard',
    size: '7x7',
    sha256: 'ec57d01124e74e8eaff62ad3048fa4d639aff4bd94260883305f2c5401c6f737',
    text: '''
case book-christmas-09-42
title The Forgotten Star in the Garage
setting grandma
lost star
area A Bathroom
area B Snowy Garden
area C Kitchen
area D Garage
area E Hall
area F Living Room
kind z sit bathtub
kind c sit chair
kind n block corner counter
kind s block shelf
kind a sit car
kind 8 sit sledge
kind r sit rug
kind d sit sofa
kind e sit armchair
grid Grandma's_House 7 7
D.. D.. B.. B.. B.. A.. A..
D.. Da3 Da3 Bc. B.. Az1 Az1
D8. D.. Fd4 Fd4 Fe. F.. A..
D.. D.. D.. Er. E.. F.. A..
D8. C.. C.. C.. C.. C.. C..
D.. C.. C.. C.. C.. C.. Cn2
C.. C.. C.. C.. Cs. Cn2 Cn2
person C Comet m glasses
person V Vixen f glasses,scarf
person M Mrs_Claus f hat,scarf
person S Santa m
person F Frosty m scarf
person N Noel m hat
silent ? Star m
barred animals CV A C E F off z c a 8 d e
barred outdoors F A C D E F off a
clue C is beside 8
clue V dir S -1 -1
clue M is col 6
clue S dir F 0 -1
clue F alone
clue F is line row c
clue N is line col 8
extra C is beside a
extra V is in D|F
extra V is in A|D
extra M is in A|F
extra M is in A|B
extra S is in A|C
extra S is in C|E
extra F is in B|D
extra N is areacorner
extra N is in D
solution C=1:3:2 V=1:4:3 M=1:1:6 S=1:7:4 F=1:2:5 N=1:6:1 ?=1:5:7
''',
  ),
  FrozenBookCase(
    number: 43,
    id: 'book-christmas-09-43',
    tier: 'hard',
    size: '8x8',
    sha256: '2904345cc8f4bf7fa58daa9d1a2cb08cadad812453f1f88feb485ffed4e4e072',
    text: '''
case book-christmas-09-43
title The Forgotten Sleigh Bell in the Snowy Garden
setting grandma
lost bell
area A Hall
area B Living Room
area C Garage
area D Bathroom
area E Bedroom
area F Kitchen
area G Snowy Garden
kind i sit long bench
kind p block plant
kind d sit sofa
kind r sit rug
kind e sit armchair
kind a sit car
kind z sit bathtub
kind b sit bed
kind c sit chair
kind k block kitchen worktop
kind 8 sit sledge
grid Grandma's_House 8 8
Dz4 D.. Br. B.. Ca3 Ca3 C.. C..
Dz4 D.. Bd2 Bd2 C.. C.. G.. C..
B.. B.. B.. B.. C.. C.. G.. G8.
B.. B.. B.. A.. G.. G.. G8. G..
Be. A.. A.. Ai1 F.. F.. Ec. E..
A.. A.. A.. Ai1 F.. E.. E.. E..
A.. A.. A.. Ai1 Fk6 E.. E.. E..
Ap. A.. A.. A.. Fk6 Eb5 Eb5 Ec.
person M Mrs_Claus f hat,glasses,scarf
person G Ginger m
person V Vixen f
person T Tinsel m hat,glasses,scarf
person P Pebble f hat,glasses
person D Dasher m
person F Frosty m scarf
silent ? Bell m
barred animals VD A B D E F off i d e a z b c 8
barred outdoors F A B C D E F off a
clue M is line row c
clue G is not beside k
clue V dir F 0 1
clue T is on i
clue T is row 6
clue P offset F -3 *
clue P is beside z
clue D with V
clue D is not border
clue F dir M -1 -1
clue F is line col k
extra M is in B|E
extra M is in E
extra G is line row i
extra G is col 1
extra V is line row z
extra V is border
extra D is line col a
extra F is in C|G
solution M=1:8:7 G=1:5:1 V=1:2:8 T=1:6:4 P=1:1:2 D=1:3:6 F=1:4:5 ?=1:7:3
''',
  ),
  FrozenBookCase(
    number: 44,
    id: 'book-christmas-09-44',
    tier: 'hard',
    size: '8x8',
    sha256: 'c25897fca90d7e6b9dda0f1758ebf8341371f0bc1f7345700c08bf2811191d74',
    text: '''
case book-christmas-09-44
title The Forgotten Mitten in the Bathroom
setting grandma
lost mitten
area A Hall
area B Bedroom
area C Bathroom
area D Garage
area E Living Room
area F Kitchen
area G Snowy Garden
kind p block plant
kind b sit bed
kind z sit bathtub
kind a sit car
kind 8 sit sledge
kind 5 block crate
kind f sit corner sofa
kind r sit rug
kind k block kitchen worktop
grid Grandma's_House 8 8
D.. D.. D.. D.. D.. E.. E.. G..
D.. D5. D8. D.. D.. E.. E.. G..
D.. Da4 Da4 D.. D.. E.. E.. G..
F.. D.. D8. A.. Ap. Ef5 Ef5 G8.
F.. B.. B.. E.. Er. Ef5 E.. E..
F.. B.. B.. B.. B.. C.. Cz3 Cz3
F.. F.. B.. B.. Bb1 Bb1 B.. C..
Fk6 Fk6 Bb2 Bb2 B.. B.. B.. B..
person M Mrs_Claus f
person D Dasher m glasses,scarf
person P Pebble f glasses
person J Juniper f glasses
person F Frosty m
person V Vixen f scarf
person B Blitzen m hat
silent ? Mitten m
barred animals DVB A B C E F off b z a 8 f
barred outdoors F A B C D E F off a
clue M is on b
clue M is line col f
clue D dir P 0 1
clue P dir F 1 0
clue J is in E
clue F is areacorner
clue V is beside 8
clue B is not beside 8
clue B is col 4
extra D is line col p
extra D is in D
extra P is in E|F
extra P is in C|F
extra J is line col z
extra J only beside f
extra F is line col 8
extra F is in C|G
extra V is in A|D
extra V is line row 8
extra B is in C|D
solution M=1:7:6 D=1:2:5 P=1:6:1 J=1:5:7 F=1:1:8 V=1:4:2 B=1:3:4 ?=1:8:3
''',
  ),
  FrozenBookCase(
    number: 45,
    id: 'book-christmas-09-45',
    tier: 'expert',
    size: '8x8',
    sha256: 'f3b5d66c069d3b1e1d297d8e81e9d47b73a99ceb5db33d83b5b16746e949da6b',
    text: '''
case book-christmas-09-45
title The Forgotten Candy Cane in the Bedroom
setting grandma
lost candy_cane
area A Living Room
area B Snowy Garden
area C Bedroom
area D Garage
area E Kitchen
area F Bathroom
area G Hall
kind d sit sofa
kind r sit rug
kind 3 block pine tree
kind b sit bed
kind a sit car
kind n block corner counter
kind z sit bathtub
kind p block plant
kind o block bookcase
grid Grandma's_House 8 8
Fr. F.. F.. F.. F.. B.. B3. B..
F.. Fp. F.. F.. F.. B.. B3. B..
Fz5 Fz5 F.. F.. C.. Cb2 B.. B..
D.. F.. F.. Fp. C.. Cb2 Ar. A..
D.. Da3 Da3 Fr. C.. Ad1 Ad1 G..
D.. D.. D.. Go6 Go6 G.. G.. G..
E.. E.. En4 En4 E.. G.. G.. G..
E.. E.. E.. En4 E.. G.. G.. Gp.
open Grandma's_House 1 6 W door
open Grandma's_House 4 7 N door
open Grandma's_House 5 4 S door
open Grandma's_House 5 5 S door
open Grandma's_House 1 4 N window
open Grandma's_House 4 8 E window
open Grandma's_House 5 8 E window
person J Juniper f hat
person F Frosty m
person T Tinsel m hat,scarf
person N Noel m glasses,scarf
person D Dasher m scarf
person V Vixen f hat,glasses,scarf
person G Ginger m hat
silent ? Candy_cane m
barred animals DV A C E F G off d b a z
barred outdoors F A C D E F G off a
clue J is border
clue J is in A|D
clue F is line row b
clue T is front door
clue N is in D|F
clue D is line col p
clue V is not sees z
clue G is row 7
clue * count 2 on r
extra J is line row p
extra F is sees r
extra F is in A|B
extra T is in B|F
extra T is in F
extra N is in A|F
extra N is areacorner
extra D is in D|G
extra D is not sees o
extra V is beside 3
extra V is line col b
extra G is in D|E
extra G is beside n
solution J=1:4:8 F=1:3:7 T=1:5:4 N=1:1:1 D=1:6:2 V=1:2:6 G=1:7:5 ?=1:8:3
''',
  ),
  FrozenBookCase(
    number: 46,
    id: 'book-christmas-10-46',
    tier: 'hard',
    size: '7x7',
    sha256: 'db844d84692392e36c7571619847ff0e1b788ee374b48e909e7c588e11a7b573',
    text: '''
case book-christmas-10-46
title The Old Snow Globe in the First Class
setting snowtrain
lost snow_globe
area A Luggage Car
area B Engine
area C Sleeper
area D Dining Car
area E First Class
area F Second Class
kind l block suitcase
kind n sit mail sacks
kind i block control desk
kind x sit bunk berth
kind r block dining table
kind y sit seat pair table
kind c sit seat
grid Snow_Train 7 7
C.. C.. D.. Dy3 D.. F.. Fc.
C.. C.. C.. Dy3 D.. F.. F..
C.. Cx2 Cx2 Dr. D.. D.. Dr.
C.. A.. An1 A.. D.. D.. D..
Al. A.. An1 B.. E.. Ey4 E..
A.. A.. A.. B.. B.. Ey4 E..
Al. A.. A.. Bi. E.. E.. E..
person N Noel m hat,scarf
person P Pebble f
person M Mrs_Claus f scarf
person G Ginger m scarf
person J Juniper f glasses
person S Santa m hat
silent ? Snow_globe m
clue N is in D|F
clue P is col 6
clue P is in C|E
clue M is on n
clue G is line row r
clue J is col 5
clue J others m 0
clue S is beside y
clue * group m border
extra N is line row c
extra N is in D|E
extra P is line row l
extra G is in C|F
extra J is in B|D
extra S is in E|F
extra S is line col c
solution N=1:1:4 P=1:7:6 M=1:4:3 G=1:3:1 J=1:6:5 S=1:5:7 ?=1:2:2
''',
  ),
  FrozenBookCase(
    number: 47,
    id: 'book-christmas-10-47',
    tier: 'hard',
    size: '7x7',
    sha256: '828ea821acb11e397fdfb5dc8f83c23dd10b90a8a036c9255dbbff077cab041b',
    text: '''
case book-christmas-10-47
title The Forgotten Stocking in the Engine
setting snowtrain
lost stocking
area A First Class
area B Dining Car
area C Sleeper
area D Engine
area E Luggage Car
area F Second Class
kind y sit seat pair table
kind c sit seat
kind t block table
kind b block bar counter
kind s block fir tree
kind x sit bunk berth
kind i block control desk
kind q block control console
kind l block suitcase
grid Snow_Train 7 7
Fy5 F.. F.. D.. Dq4 E.. E..
Fy5 F.. F.. D.. Dq4 E.. E..
B.. B.. B.. D.. Di. C.. El.
B.. Bb2 Bb2 D.. D.. C.. Cx3
B.. Bt. A.. Ay1 A.. C.. Cx3
B.. Bs. A.. Ay1 A.. A.. Ac.
B.. A.. A.. A.. A.. A.. A..
open Snow_Train 1 4 W door
open Snow_Train 2 5 E door
open Snow_Train 3 1 N door
open Snow_Train 4 3 E door
open Snow_Train 3 6 W door
open Snow_Train 5 5 E door
person J Juniper f hat,glasses
person M Mrs_Claus f hat
person G Ginger m hat,scarf
person N Noel m hat
person P Pebble f hat,scarf
person T Tinsel m hat
silent ? Stocking m
clue J is col 4
clue M is on y
clue M is front door
clue G only on x
clue N is in B|D
clue P is line col t
clue T is beside i
clue T others any 1
extra J is in D
extra J is line row y
extra N is in B|F
extra N only beside b
extra P is border
solution J=1:1:4 M=1:2:1 G=1:5:7 N=1:3:3 P=1:7:2 T=1:4:5 ?=1:6:6
''',
  ),
  FrozenBookCase(
    number: 48,
    id: 'book-christmas-10-48',
    tier: 'hard',
    size: '8x8',
    sha256: '5a4de4b8972b00e4a80a990901470f04b5216294500b1423341c4271f6c79aa3',
    text: '''
case book-christmas-10-48
title The Forgotten Wreath in the Luggage Car
setting snowtrain
lost wreath
area A Luggage Car
area B Engine
area C Dining Car
area D Sleeper
area E Second Class
area F First Class
kind v block sack
kind n sit mail sacks
kind i block control desk
kind t block table
kind b block bar counter
kind f block serving trolley
kind g block long table
kind x sit bunk berth
kind y sit seat pair table
kind c sit seat
kind h block clothes rack
grid Snow_Train 8 8
D.. D.. E.. Ey5 B.. B.. Bi. C..
D.. D.. E.. Ey5 Bi. B.. C.. C..
Dx4 Dx4 D.. F.. Cg3 Cg3 C.. C..
F.. F.. F.. Fh6 Fh6 C.. C.. Cf.
A.. A.. Fc. F.. F.. C.. Cb2 Cb2
A.. A.. F.. F.. F.. C.. C.. C..
A.. Av. F.. F.. Fc. C.. C.. C..
An1 An1 F.. F.. F.. Ct. C.. Ct.
person G Ginger m glasses
person J Juniper f glasses
person S Santa m hat,glasses
person P Pebble f scarf
person M Mrs_Claus f
person T Tinsel m hat
person N Noel m hat,glasses
silent ? Wreath m
clue G is on n
clue G is col 2
clue J dir S 0 1
clue J is row 2
clue S is line col b
clue P is line row c
clue P is line col y
clue M is beside v
clue T dir P 0 -1
clue N with S
extra J is in A|C
extra S is col 7
extra S is not border
extra M is line col n
extra T is border
extra T is line row y
extra N is line col g
extra N is in C|D
solution G=1:8:2 J=1:2:8 S=1:3:7 P=1:5:4 M=1:7:1 T=1:1:3 N=1:4:6 ?=1:6:5
''',
  ),
  FrozenBookCase(
    number: 49,
    id: 'book-christmas-10-49',
    tier: 'hard',
    size: '8x8',
    sha256: '5817e11f6ed7618819ff98c11d1b9f90a7e49aebca29c96ceb107073aa667a4e',
    text: '''
case book-christmas-10-49
title The Forgotten Toy Train in the Sleeper
setting snowtrain
lost toy_train
area A Dining Car
area B Sleeper
area C Luggage Car
area D First Class
area E Engine
area F Second Class
kind t block table
kind x sit bunk berth
kind l block suitcase
kind v block sack
kind y sit seat pair table
kind h block clothes rack
kind z block luggage rack
kind i block control desk
grid Snow_Train 8 8
B.. B.. Bx1 B.. B.. F.. F.. F..
B.. Bl. Bx1 B.. Bl. B.. F.. F..
B.. B.. B.. B.. B.. Fz. Fl. Fy4
D.. D.. Dy2 D.. D.. F.. F.. Fy4
D.. D.. Dy2 D.. F.. F.. Fl. F..
D.. D.. Dh3 Dh3 F.. Fz. C.. F..
D.. D.. E.. E.. Ei. E.. C.. C..
D.. Dz. A.. A.. At. Cv. C.. C..
person G Ginger m scarf
person M Mrs_Claus f scarf
person S Santa m hat,glasses
person N Noel m hat,glasses
person T Tinsel m hat
person P Pebble f glasses,scarf
person J Juniper f
silent ? Toy_train m
clue G dir N 1 0
clue G is line col z
clue G is in A|F
clue M notwith J
clue S is in D
clue S dir P 0 1
clue N is col 3
clue N is border
clue T others f 1
clue P alone
clue J dir M 1 1
clue * group f not border
extra M is line row l
extra M is in B|C
extra S is line row y
extra T is in A|B
extra T is beside l
extra P is in B|E
extra P is in E
extra J is line row z
extra J is in C|E
solution G=1:5:6 M=1:3:2 S=1:4:5 N=1:1:3 T=1:2:1 P=1:7:4 J=1:6:7 ?=1:8:8
''',
  ),
  FrozenBookCase(
    number: 50,
    id: 'book-christmas-10-50',
    tier: 'expert',
    size: '8x8',
    sha256: '849db445663f4072db53f3a4647fde4050514c778ee0f4852be6fbffda52a652',
    text: '''
case book-christmas-10-50
title The Forgotten Toy Drum in the Sleeper
setting snowtrain
lost toy_drum
area A Engine
area B Dining Car
area C Second Class
area D Luggage Car
area E Sleeper
area F First Class
kind i block control desk
kind g block long table
kind y sit seat pair table
kind c sit seat
kind z block luggage rack
kind v block sack
kind d block ladder
kind x sit bunk berth
kind h block clothes rack
grid Snow_Train 8 8
B.. B.. Fh5 Fh5 Fc. F.. F.. F..
B.. B.. F.. F.. F.. F.. F.. F..
Bg1 Bg1 Fh6 Fh6 F.. F.. F.. F..
D.. D.. D.. D.. D.. C.. F.. F..
D.. Dd3 D.. D.. C.. C.. C.. C..
D.. Dd3 Dv. C.. Cy2 Cy2 Cc. E..
D.. Dd3 A.. C.. Cz. E.. Ex4 Ex4
D.. D.. Ai. C.. C.. E.. E.. E..
open Snow_Train 4 5 N door
open Snow_Train 4 6 N door
open Snow_Train 1 1 N window
open Snow_Train 1 4 N window
open Snow_Train 8 8 S window
person S Santa m hat
person P Pebble f hat,glasses
person J Juniper f scarf
person T Tinsel m hat
person M Mrs_Claus f hat
person N Noel m hat
person G Ginger m scarf
silent ? Toy_drum m
clue S is in B|D
clue S is line col h
clue P is not beside h
clue J only beside x
clue T is beside z
clue M is in A
clue M offset P 2 *
clue N notwith P
clue G dir N -1 1
clue G is not sees y
clue * count 0 on y
extra S is not sees d
extra P is not sees z
extra P only beside d
extra J is col 8
extra T is col 5
extra N is not sees i
extra N is in B|E
extra G is line row h
solution S=1:4:4 P=1:5:1 J=1:6:8 T=1:8:5 M=1:7:3 N=1:2:2 G=1:1:7 ?=1:3:6
''',
  ),
  FrozenBookCase(
    number: 51,
    id: 'book-christmas-11-51',
    tier: 'expert',
    size: '8x8',
    sha256: 'c0445ef540b48b3255de3c99ff88c4ec05529ec33f2379f72f8aa3b19464e27d',
    text: '''
case book-christmas-11-51
title The Old Present in the Cafe
setting winterpark
lost present
area A Sledge Hill
area B Playground
area C Cafe
area D Snowy Lawn
area E Frozen Pond
area F Snowy Path
kind f sit sledge
kind s sit slide
kind k block counter
kind c sit chair
kind h block hedge
kind d block snow pile
kind e block ice hole
kind n sit bench
kind a block fence
grid Winter_Park 8 8
B.. F.. F.. Fa5 Fa5 Fa5 Fn. F..
B.. F.. F.. F.. F.. F.. F.. Fn.
Bs1 Fh6 F.. Fh4 Fh4 F.. F.. F..
Bs1 Fh6 F.. Fh4 F.. F.. F.. F..
B.. B.. C.. Ck2 Ck2 C.. F.. F..
Ee. B.. B.. C.. C.. Cc. C.. Dd.
E.. A.. Af. A.. C.. C.. D.. D..
E.. D.. Dh3 Dh3 D.. D.. D.. D..
open Winter_Park 5 3 N door
open Winter_Park 6 7 E door
open Winter_Park 7 4 N door
person S Santa m glasses
person J Juniper f glasses,scarf
person T Tinsel m glasses
person B Blitzen m hat
person D Dasher m
person G Ginger m
person N Noel m
silent ? Present m
barred animals BD C off f s c n
clue S is line col h
clue J offset B * 1
clue J dist N 7
clue T only beside f
clue B offset T * 2
clue B is in B|F
clue D is beside s
clue G others glasses 1
clue G is sees h
clue N is col 2
extra S is line row h
extra S is in C|D
extra J is in A|F
extra B is sees a
extra G is in C|F
extra N is not sees n
extra N is not sees f
solution S=1:8:5 J=1:3:7 T=1:7:4 B=1:2:6 D=1:5:1 G=1:4:8 N=1:1:2 ?=1:6:3
''',
  ),
  FrozenBookCase(
    number: 52,
    id: 'book-christmas-11-52',
    tier: 'expert',
    size: '8x8',
    sha256: '32045e7cb87286b369a352bd68972ccfbe385555ff6ff9f45948558eeca172b5',
    text: '''
case book-christmas-11-52
title The Old Star in the Playground
setting winterpark
lost star
rule notouch
area A Sledge Hill
area B Cafe
area C Playground
area D Frozen Pond
area E Snowy Lawn
area F Snowy Path
kind f sit sledge
kind v sit fallen tree
kind d block snow pile
kind t block table
kind c sit chair
kind w sit swing
kind e block ice hole
kind a block fence
kind p block lantern
grid Winter_Park 8 8
B.. B.. B.. A.. A.. A.. A.. Av1
Bt. Bc. B.. Ad. A.. A.. A.. Av1
Bc. B.. A.. A.. Af. Ad. A.. Av1
Bt. A.. A.. A.. A.. Fp. C.. C..
E.. E.. E.. E.. Af. F.. F.. Cw.
E.. E.. E.. E.. E.. Fp. F.. C..
E.. E.. E.. Ed. E.. De. D.. D..
Ed. Ea2 Ea2 Ea2 E.. D.. D.. D..
open Winter_Park 3 3 N door
open Winter_Park 4 1 S door
open Winter_Park 4 1 W window
person M Mrs_Claus f
person P Pebble f
person C Comet m
person B Blitzen m
person T Tinsel m
person D Dasher m
person G Ginger m
silent ? Star m
barred animals CBD B off f c w
clue M dir B 1 -1
clue M others m 2
clue M is sees d
clue P only on c
clue C is in B|D
clue B with D
clue T is not on f
clue D dist G 10
clue D offset C * -2
clue G is in A|E
extra C is in D|F
extra C is not sees e
extra B is in A
extra B is on v
extra T is line col p
extra T is not sees d
extra D is not sees w
extra G is in B|E
extra G is line col t
solution M=1:4:4 P=1:2:2 C=1:8:7 B=1:3:8 T=1:5:6 D=1:1:5 G=1:7:1 ?=1:6:3
''',
  ),
  FrozenBookCase(
    number: 53,
    id: 'book-christmas-11-53',
    tier: 'expert',
    size: '7x7',
    sha256: '6cfbf1724c45f57e5b6d1edf9dfab1441a6ed4ea537d08f11076c0b92686804a',
    text: '''
case book-christmas-11-53
title The Old Sleigh Bell in the Snowy Lawn
setting winterpark
lost bell
rule liar
area A Snowy Lawn
area B Frozen Pond
area C Snowy Path
area D Cafe
area E Playground
area F Sledge Hill
kind n sit bench
kind l sit long bench
kind e block ice hole
kind y block corner cafe counter
kind w sit swing
kind f sit sledge
grid Winter_Park 7 7
B.. B.. Be. B.. D.. Ff. F..
D.. D.. Dy2 Dy2 D.. Ff. F..
D.. D.. D.. Dy2 A.. A.. F..
E.. E.. Ew. E.. A.. A.. A..
Ew. E.. E.. Al1 Al1 Al1 A..
E.. E.. E.. A.. A.. An. An.
E.. E.. Cn. C.. C.. A.. A..
open Winter_Park 1 4 S door
open Winter_Park 1 5 E door
open Winter_Park 3 5 W door
open Winter_Park 1 5 N window
person B Blitzen m
person D Dasher m
person S Santa m
person G Ginger m
person J Juniper f
person F Frosty m
silent ? Bell m
barred animals BD D off n l w f
barred outdoors F D
clue B others m 1
clue D dir B -1 1
clue S is sees y
clue G is beside w
clue G is in B|C
clue J is line row w
clue F is on w
clue F alone
solution B=1:6:4 D=1:3:6 S=1:2:2 G=1:7:3 J=1:4:7 F=1:5:1 ?=1:1:5
''',
  ),
  FrozenBookCase(
    number: 54,
    id: 'book-christmas-11-54',
    tier: 'expert',
    size: '9x9',
    sha256: '8026086420a00c2001b7430c0f906e91884183eec830b529cbbc5f2d1ee6f83a',
    text: '''
case book-christmas-11-54
title The Old Mitten in the Snowy Path
setting winterpark
lost mitten
area A Frozen Pond
area B Playground
area C Snowy Lawn
area D Sledge Hill
area E Snowy Path
area F Cafe
kind e block ice hole
kind d block snow pile
kind m block snow bank
kind w sit swing
kind h block hedge
kind n sit bench
kind f sit sledge
kind l sit long bench
kind k block counter
kind t block table
kind c sit chair
grid Winter_Park 9 9
F.. Fc. F.. E.. El4 El4 El4 E.. B..
F.. Ft. F.. E.. E.. E.. E.. B.. B..
A.. A.. Fk5 A.. Am2 A.. B.. B.. B..
A.. A.. Fk5 A.. Am2 A.. B.. B.. Bh3
A.. Ae. A.. A.. A.. A.. A.. B.. Bh3
D.. A.. Ae. A.. A.. A.. B.. B.. Bw.
Df. A.. A.. A.. A.. A.. Am1 A.. B..
D.. C.. C.. Cn. Ad. A.. Am1 A.. A..
C.. Cn. C.. A.. A.. A.. A.. A.. Ad.
person C Comet m scarf
person M Mrs_Claus f hat
person T Tinsel m hat,glasses
person J Juniper f glasses
person D Dasher m
person N Noel m hat,glasses
person B Blitzen m
person P Pebble f hat
silent ? Mitten m
barred animals CDB F off w n f l c
clue C dist T 11
clue M is not beside m
clue T is beside e
clue J is line col f
clue J others hat 1
clue J is line row k
clue D diag C
clue N with P
clue B is beside m
clue B is areacorner
clue P dir N -1 0
clue * count 2 on n
extra C is not sees l
extra C is not sees e
extra M is not sees k
extra M is in A|E
extra T is not border
extra T is line col e
extra D is sees m
extra D is sees d
extra N is not sees c
extra N is in A|C
extra B is row 3
extra P is line row m
extra P is not sees h
solution C=1:2:9 M=1:1:7 T=1:7:3 J=1:4:1 D=1:6:5 N=1:9:2 B=1:3:6 P=1:8:4 ?=1:5:8
''',
  ),
  FrozenBookCase(
    number: 55,
    id: 'book-christmas-11-55',
    tier: 'expert',
    size: '9x9',
    sha256: '1eb2546eddaa15a6350788624135d31948501f37468fe9fd0ccb8857c46d7d4b',
    text: '''
case book-christmas-11-55
title The Old Candy Cane in the Cafe
setting winterpark
lost candy_cane
area A Sledge Hill
area B Playground
area C Cafe
area D Frozen Pond
area E Snowy Lawn
area F Snowy Path
kind f sit sledge
kind h block hedge
kind w sit swing
kind t block table
kind c sit chair
kind e block ice hole
kind b block pine tree
kind l sit long bench
kind n sit bench
grid Winter_Park 9 9
Eb. E.. D.. De. D.. D.. D.. D.. B..
Eh4 Bw. B.. B.. Bw. B.. B.. B.. B..
Eh4 B.. B.. B.. B.. B.. B.. Bh2 Bh2
E.. Eh3 E.. E.. B.. B.. F.. F.. F..
E.. Eh3 E.. B.. B.. B.. Fl5 F.. F..
E.. E.. Eb. Ah1 B.. B.. Fl5 F.. F..
E.. E.. E.. Ah1 Ct. C.. Fl5 F.. F..
E.. E.. A.. A.. Cc. C.. Ct. F.. F..
A.. Af. A.. A.. C.. C.. Cc. F.. Fn.
open Winter_Park 6 6 S door
open Winter_Park 9 5 S window
person M Mrs_Claus f hat
person J Juniper f
person C Comet m
person T Tinsel m
person G Ginger m glasses
person V Vixen f glasses
person P Pebble f hat,glasses
person D Dasher m hat
silent ? Candy_cane m
barred animals CVD C off f w c l n
clue M notwith P
clue J is in C|D
clue C only beside h
clue C is col 1
clue T is in E
clue T is not sees b
clue G only beside n
clue V is row 4
clue P others any 2
clue P is line col w
clue D is col 7
extra M is not sees n
extra M is not sees t
extra J is sees e
extra J only beside e
extra T is row 7
extra V is in B|F
extra V is in A|B
extra P is line col t
extra D is line col c
extra D is in B|C
solution M=1:9:4 J=1:1:3 C=1:5:1 T=1:7:2 G=1:8:9 V=1:4:6 P=1:3:5 D=1:2:7 ?=1:6:8
''',
  ),
  FrozenBookCase(
    number: 56,
    id: 'book-christmas-12-56',
    tier: 'expert',
    size: '8x8',
    sha256: '604980e2015f15dbc8343c3b7dcca8c53d2f8b6486b497290c0d9d5832f89b26',
    text: '''
case book-christmas-12-56
title The Old Snow Globe in the Gym
setting school_xmas
lost snow_globe
area A Hall
area B Library
area C Gym
area D Canteen
area E Snowy Yard
area F Classroom
kind w block piano
kind o block bookcase
kind t block table
kind c sit chair
kind m sit mat
kind l block long table
kind y block snow pile
kind x block pine tree
kind d block desk
grid School 8 8
C.. Cm. C.. E.. E.. Ey. E.. Ex.
C.. C.. C.. C.. E.. E.. E.. Ey.
C.. C.. C.. C.. E.. E.. Ex. E..
Cm. C.. C.. C.. E.. D.. D.. D..
A.. B.. B.. C.. D.. D.. D.. D..
A.. B.. B.. D.. D.. Dl3 Dc. Dt.
Aw1 Fd. B.. B.. Dc. Dl3 D.. D..
Aw1 Fc. Bt. Bc. Bo2 Bo2 D.. D..
open School 5 5 N door
open School 5 3 N door
open School 7 1 E door
open School 2 1 W window
open School 8 8 E window
open School 8 2 S window
open School 8 4 S window
person G Ginger m
person S Santa m hat,glasses
person M Mrs_Claus f
person N Noel m hat,glasses
person F Frosty m glasses
person V Vixen f hat
person C Comet m
silent ? Snow_globe m
barred animals VC A B C D F off c m
barred outdoors F A B C D F
clue G is not sees c
clue G is line col o
clue S dist V 9
clue M is in A|F
clue N dir C 1 -1
clue F offset N * 1
clue V is not in C
clue C is not in B
clue * more F B
clue * count 1 on c
extra G is in C|D
extra S is line row w
extra S is border
extra M is in A|E
extra N is not sees w
extra N is sees m
extra F is not sees o
extra F is in E|F
extra V is row 2
extra V is line col c
extra C is line row x
extra C is sees y
solution G=1:5:6 S=1:8:2 M=1:6:1 N=1:4:3 F=1:1:4 V=1:2:5 C=1:3:8 ?=1:7:7
''',
  ),
  FrozenBookCase(
    number: 57,
    id: 'book-christmas-12-57',
    tier: 'expert',
    size: '8x8',
    sha256: 'dd36a1dd302adea2bd9603620302f9b503ef0c2226e3316eb1bb78e86fe38203',
    text: '''
case book-christmas-12-57
title The Old Stocking in the Hall
setting school_xmas
lost stocking
rule notouch
area A Classroom
area B Gym
area C Library
area D Canteen
area E Hall
area F Snowy Yard
kind d block desk
kind c sit chair
kind v block volleyball net
kind s block ball basket
kind m sit mat
kind q block bookshelf
kind u block serving counter
kind t block table
kind h block hedge
kind i block bin
grid School 8 8
Bm. B.. Cq. Et. Ec. E.. D.. D..
B.. B.. C.. Cq. C.. C.. Du2 Du2
Bs. B.. B.. B.. C.. C.. D.. D..
B.. Bv1 Bv1 Bv1 B.. F.. D.. D..
F.. Fh3 Fh3 F.. B.. F.. D.. Dc.
Ad. Ac. F.. F.. F.. F.. F.. F..
Ac. A.. A.. A.. F.. F.. Fh4 Fi.
Ad. A.. A.. A.. F.. F.. Fh4 F..
person G Ginger m
person P Pebble f
person S Santa m
person C Comet m
person N Noel m
person T Tinsel m
person F Frosty m
silent ? Stocking m
barred animals C A B C D E off c m
barred outdoors F A B C D E
clue G others f 1
clue P is on c
clue S offset F * 2
clue C offset T 3 *
clue N dir S -1 -1
clue T is beside q
clue F is not beside q
extra G is not sees h
extra G is not sees s
extra P only beside d
extra S is not sees m
extra S is line col i
extra C is in A|F
extra C is in D|F
extra N is beside s
extra N is beside v
extra F is row 6
extra F is in C|F
solution G=1:8:3 P=1:7:1 S=1:4:8 C=1:5:4 N=1:3:2 T=1:2:5 F=1:6:6 ?=1:1:7
''',
  ),
  FrozenBookCase(
    number: 58,
    id: 'book-christmas-12-58',
    tier: 'expert',
    size: '7x7',
    sha256: 'c48d281d13f1985a7398d050d60dad371ebafde21675977ae06d762fc908cf01',
    text: '''
case book-christmas-12-58
title The Old Wreath in the Library
setting school_xmas
lost wreath
rule liar
area A Gym
area B Snowy Yard
area C Classroom
area D Canteen
area E Library
area F Hall
kind m sit mat
kind b sit long bench
kind x block pine tree
kind d block desk
kind c sit chair
kind l block long table
kind o block bookcase
kind q block bookshelf
grid School 7 7
B.. B.. Fq. Fq. F.. E.. E..
B.. B.. F.. F.. F.. E.. E..
B.. Bx. B.. F.. F.. F.. E..
B.. B.. Fo4 Fo4 Am. Eo3 Eo3
B.. B.. B.. A.. A.. A.. D..
Bb1 Bb1 Bb1 A.. Am. Dc. D..
Bx. B.. B.. Cc. Cd. Dl2 Dl2
open School 3 3 E door
open School 4 6 N door
open School 5 6 E door
open School 6 5 S door
open School 7 5 E door
person N Noel m
person G Ginger m
person J Juniper f
person T Tinsel m
person B Blitzen m
person S Santa m
silent ? Wreath m
barred animals B A C D E F off m b c
clue N is sees c
clue G offset B * 1
clue J is row 3
clue T is in A|C
clue T is in B|C
clue B is beside c
clue B is not border
clue S is line row m
solution N=1:6:7 G=1:5:3 J=1:3:6 T=1:7:4 B=1:2:2 S=1:4:1 ?=1:1:5
''',
  ),
  FrozenBookCase(
    number: 59,
    id: 'book-christmas-12-59',
    tier: 'expert',
    size: '9x9',
    sha256: 'c28a7d6370676319f8d611019d6de400c9b5073c3af7381d2cdb849b8765e011',
    text: '''
case book-christmas-12-59
title The Old Toy Train in the Snowy Yard
setting school_xmas
lost toy_train
area A Gym
area B Library
area C Hall
area D Snowy Yard
area E Classroom
area F Canteen
kind m sit mat
kind q block bookshelf
kind j block corner desk
kind c sit chair
kind h block hedge
kind x block pine tree
kind n sit bench
kind k block blackboard
kind e block fir tree
kind l block long table
grid School 9 9
A.. Cq. F.. F.. F.. Dn. Dx. D.. D..
Am. C.. F.. Fc. D.. D.. D.. D.. Dx.
C.. C.. Fl4 Fl4 F.. D.. D.. D.. D..
Cq. Eq. E.. E.. E.. D.. D.. D.. D..
E.. Ec. E.. E.. E.. D.. D.. Dh2 Dh2
E.. E.. E.. Ek3 Ek3 Dn. Bj1 D.. B..
Ee. E.. E.. E.. Ec. Bj1 Bj1 B.. B..
E.. E.. E.. E.. E.. Bc. B.. B.. Bq.
E.. E.. E.. E.. E.. E.. B.. B.. B..
person P Pebble f glasses
person S Santa m hat,glasses,scarf
person C Comet m glasses
person G Ginger m hat,glasses
person M Mrs_Claus f hat,scarf
person T Tinsel m
person B Blitzen m hat
person N Noel m
silent ? Toy_train m
barred animals CB A B C E F off m c n
clue P others hat 2
clue P is line row c
clue S only beside q
clue C is beside h
clue G dist P 3
clue M is line col k
clue T dir M 1 0
clue T is not beside j
clue B only beside x
clue N notwith M
clue * group f beside k
clue * group scarf not border
extra P is in A|E
extra S is in C|D
extra C is not border
extra C is line col h
extra G is in B|E
extra G is line col l
extra M is sees k
extra M is sees e
extra T is in B
extra B is sees h
extra B is border
extra N is not sees n
extra N is line row x
solution P=1:5:5 S=1:2:2 C=1:4:8 G=1:6:3 M=1:7:4 T=1:9:7 B=1:3:9 N=1:1:1 ?=1:8:6
''',
  ),
  FrozenBookCase(
    number: 60,
    id: 'book-christmas-12-60',
    tier: 'expert',
    size: '9x9',
    sha256: '08e4c24fc3953b392985699e0c4d33ffba2bf0a9c65439921adc710ff447e0c5',
    text: '''
case book-christmas-12-60
title The Old Toy Drum in the Canteen
setting school_xmas
lost toy_drum
area A Classroom
area B Canteen
area C Hall
area D Library
area E Gym
area F Snowy Yard
kind d block desk
kind c sit chair
kind k block blackboard
kind t block table
kind e block fir tree
kind q block bookshelf
kind m sit mat
kind z sit sledge
kind h block hedge
grid School 9 9
B.. B.. C.. C.. C.. C.. A.. A.. A..
Bt. Bc. F.. F.. C.. C.. Ac. Ad. Ak1
B.. Fz. F.. F.. Ce. C.. A.. A.. Ak1
Fh2 Fh2 F.. F.. F.. A.. A.. A.. Ac.
F.. Fh2 F.. F.. F.. Em. E.. A.. Ad.
F.. F.. F.. F.. D.. D.. E.. A.. D..
Fh3 Fh3 Fz. F.. D.. D.. Dd. Dc. D..
Fh3 D.. D.. D.. D.. D.. D.. D.. Dc.
F.. F.. D.. Dq. D.. Dq. D.. D.. Dd.
open School 3 5 S door
open School 3 1 E door
open School 4 6 S door
open School 4 6 W door
open School 5 9 S door
open School 7 7 N door
open School 1 1 W window
person S Santa m hat
person V Vixen f glasses,scarf
person T Tinsel m hat,glasses
person J Juniper f
person G Ginger m scarf
person P Pebble f glasses,scarf
person B Blitzen m hat
person D Dasher m
silent ? Toy_drum m
barred animals VBD A B C D E off c m z
clue S offset B -1 *
clue V is in D|F
clue T is col 7
clue J is line col h
clue G is sees d
clue G is col 6
clue P is sees e
clue B is beside h
clue D is beside h x2
clue D alonewith V B
extra S is not sees e
extra S is line row e
extra V is not sees z
extra V is in C|F
extra T is in B|D
extra J is line col c
extra J is line col z
extra P is in A|C
extra P is col 5
extra B is sees z
solution S=1:3:8 V=1:6:4 T=1:9:7 J=1:8:2 G=1:7:6 P=1:2:5 B=1:4:3 D=1:5:1 ?=1:1:9
''',
  ),
];
