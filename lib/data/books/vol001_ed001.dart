// FROZEN by `dart run tool/freeze_book.dart` - never edit by hand.
//
// Volume 1, edition 1: the detective book (docs/features/BookCodes.md, GEN-083).
// DRAFT of edition 1 (2026-12-09): frozen before the owner approved the
// final PDFs; frozen again while it is a draft, then never again.

import 'book_case.dart';

const List<FrozenBookCase> vol001Ed001 = <FrozenBookCase>[
  FrozenBookCase(
    number: 1,
    id: 'book-detective-01-01',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'ecfade008c0bfb23e04beb2829b05c0e0df6dd80725c65b3b716acac776731d4',
    text: '''
case book-detective-01-01
title The Missing Ruby in the Hall
setting home
area A Living Room
area B Bathroom
area C Hall
kind d sit sofa
kind r sit rug
kind z sit bathtub
kind p block plant
grid Home 4 4
B.. Bz2 A.. A..
B.. Bz2 Ar. A..
B.. Ad1 Ad1 C..
C.. Cp. C.. C..
person A Anna f
person B Bea f
person C Cora f
silent V Vlad m
clue A is row 4
clue B is beside r
clue B is row 1
clue C is beside z
solution A=1:4:4 B=1:1:3 C=1:2:1 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 2,
    id: 'book-detective-01-02',
    tier: 'tutorial',
    size: '4x4',
    sha256: '240d9caea8dd969990c482b3237bdbbcd89c1b99afaf5705902da058f0d616e9',
    text: '''
case book-detective-01-02
title The Missing Wallet in the Bedroom
setting home
area A Hall
area B Bedroom
area C Garden
kind q block bookshelf
kind b sit bed
kind 3 block rose bush
grid Home 4 4
A.. Aq. A.. Aq.
B.. B.. A.. A..
B.. Bb1 C3. A..
B.. Bb1 C.. C..
person A Adam m
person B Bea f
person C Carl m
silent V Vicky f
clue A is beside 3
clue B is on b
clue C is col 4
extra C is in A
solution A=1:4:3 B=1:3:2 C=1:2:4 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 3,
    id: 'book-detective-01-03',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'e73a0c11df6056364d2284fadd9a5b8a6e01ab52df4e5337164d117b0721871a',
    text: '''
case book-detective-01-03
title The Missing Necklace in the Garden
setting home
area A Hall
area B Garage
area C Garden
kind o block bookcase
kind q block bookshelf
kind a sit car
kind e block tree
grid Home 4 4
A.. A.. A.. Ao1
A.. Aq. A.. Ao1
C.. B.. B.. Ba2
Ce. B.. B.. Ba2
person A Adam m
person B Bea f
person C Carl m
silent V Victor m
clue A is in C
clue B is col 2
clue C is on a
solution A=1:3:1 B=1:1:2 C=1:4:4 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 4,
    id: 'book-detective-01-04',
    tier: 'tutorial',
    size: '4x4',
    sha256: '852660bbecd2ccd4537cefb28663dab17dd2f5d27652d06035e11295badad5ea',
    text: '''
case book-detective-01-04
title The Missing Crown in the Bathroom
setting home
area A Living Room
area B Garage
area C Bathroom
kind d sit sofa
kind r sit rug
kind a sit car
kind z sit bathtub
grid Home 4 4
B.. B.. Ba2 B..
B.. B.. Ba2 Ad1
Cz3 C.. Ar. Ad1
Cz3 C.. A.. A..
person A Anna f
person B Bea f
person C Cora f
silent V Val m
clue A is beside r
clue B is row 2
clue B is on a
clue C is on z
solution A=1:3:4 B=1:2:3 C=1:4:1 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 5,
    id: 'book-detective-01-05',
    tier: 'easy',
    size: '5x5',
    sha256: '0f1f55c7fa9a340177c078a8749f74af32933091a842810792fc6f0607929915',
    text: '''
case book-detective-01-05
title The Missing Pocket Watch in the Garden
setting home
area A Living Room
area B Hall
area C Garage
area D Garden
kind d sit sofa
kind r sit rug
kind q block bookshelf
kind a sit car
kind 4 block apple tree
grid Home 5 5
C.. C.. B.. Bq. A..
C.. C.. C.. A.. A..
C.. Ca2 A.. A.. A..
C.. Ca2 D4. Ad1 Ad1
D.. D.. D.. A.. Ar.
person A Adam m
person B Bea f
person C Carl m
person D Dana f
silent V Vera f
clue A is beside 4
clue B is beside a
clue C is beside d
clue C is col 4
clue D is in A
clue D is row 2
extra B is col 1
solution A=1:5:3 B=1:4:1 C=1:3:4 D=1:2:5 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 6,
    id: 'book-detective-01-06',
    tier: 'easy',
    size: '5x5',
    sha256: 'd1908cb8e286ac4907e81f77919060e5765dafeb930fc800964494bf2ee6f9b8',
    text: '''
case book-detective-01-06
title The Missing Painting in the Bathroom
setting home
area A Living Room
area B Garage
area C Bedroom
area D Bathroom
kind d sit sofa
kind r sit rug
kind a sit car
kind b sit bed
kind z sit bathtub
grid Home 5 5
Ad1 Ad1 A.. A.. B..
Ar. A.. Ba2 Ba2 B..
D.. D.. C.. B.. B..
Dz4 D.. C.. C.. C..
Dz4 D.. Cb3 Cb3 C..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
silent V Vera f
clue A is corner
clue B is beside a
clue C is in C
clue D is on d
clue D is beside r
extra A is col 5
extra C is col 3
solution A=1:5:5 B=1:3:4 C=1:4:3 D=1:1:1 V=1:2:2
''',
  ),
  FrozenBookCase(
    number: 7,
    id: 'book-detective-01-07',
    tier: 'easy',
    size: '6x6',
    sha256: 'face25915e7ffc716055d59b3f5b66688920d91e86b09c3b6ae197883517682d',
    text: '''
case book-detective-01-07
title The Missing Gold Coin in the Living Room
setting home
area A Garage
area B Living Room
area C Garden
area D Hall
area E Bathroom
kind a sit car
kind d sit sofa
kind r sit rug
kind 3 block rose bush
kind x block clothes rack
kind q block bookshelf
kind z sit bathtub
grid Home 6 6
Dx3 D.. Bd2 Bd2 Br. B..
Dx3 D.. D.. B.. A.. Aa1
D.. D.. Dq. A.. A.. Aa1
D.. D.. E.. E.. A.. C..
D.. D.. Ez5 Ez5 A.. C3.
D.. Dx4 Dx4 E.. A.. C..
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Vanda f
clue A is col 2
clue B is beside r
clue C is row 3
clue C is beside a
clue D is beside z
clue E is in A
extra A is beside x
extra D is row 4
extra E is col 6
solution A=1:5:2 B=1:1:4 C=1:3:5 D=1:4:3 E=1:2:6 V=1:6:1
''',
  ),
  FrozenBookCase(
    number: 8,
    id: 'book-detective-01-08',
    tier: 'easy',
    size: '6x6',
    sha256: '7ac45696ee671b6c703f1b4e452ea569c0cb7d12b39b66d9fb0e5276ae10f07f',
    text: '''
case book-detective-01-08
title The Missing Diamond Ring in the Bathroom
setting home
area A Garage
area B Living Room
area C Bathroom
area D Garden
area E Hall
kind a sit car
kind d sit sofa
kind r sit rug
kind z sit bathtub
kind h block hedge
kind 4 block apple tree
grid Home 6 6
A.. E.. Er. C.. C.. C..
A.. B.. B.. C.. Cz3 Cz3
Aa1 Br. B.. C.. C.. C..
Aa1 Bd2 Bd2 B.. D.. D4.
A.. A.. D.. D.. D.. D..
D.. D.. D.. D.. Dh4 Dh4
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Vlad m
clue A is beside z
clue A is col 5
clue B is in A
clue B is corner
clue C is beside r
clue D is beside d
clue E is row 6
extra C is in B
extra C is col 2
solution A=1:3:5 B=1:1:1 C=1:2:2 D=1:4:4 E=1:6:3 V=1:5:6
''',
  ),
  FrozenBookCase(
    number: 9,
    id: 'book-detective-01-09',
    tier: 'normal',
    size: '6x6',
    sha256: '20c1777618e5c90f3fa825cdc313e13552602ae53b3a155579a4c0a54adc458c',
    text: '''
case book-detective-01-09
title The Missing Key in the Bedroom
setting home
area A Garden
area B Living Room
area C Bedroom
area D Bathroom
area E Kitchen
kind e block tree
kind d sit sofa
kind r sit rug
kind b sit bed
kind z sit bathtub
kind p block plant
kind k block kitchen worktop
grid Home 6 6
E.. E.. Ek4 Ek4 E.. B..
D.. D.. E.. E.. Br. B..
D.. D.. D.. Bd1 Bd1 C..
Ae. D.. Dp. D.. D.. C..
A.. Dr. D.. Dr. D.. Cb2
A.. A.. D.. Dz3 Dz3 Cb2
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Vera f
clue A dir E -1 -1
clue B is col 2
clue C only beside r
clue C offset E * -2
clue D is beside b
clue E is in B
extra A is line col e
extra A is areacorner
extra B is border
extra C is line row b
extra E is col 5
solution A=1:1:1 B=1:6:2 C=1:5:3 D=1:4:6 E=1:2:5 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 10,
    id: 'book-detective-01-10',
    tier: 'normal',
    size: '6x6',
    sha256: 'c91fbecd1384370d03c5b8609c9460d7cc87df56fcc37692dac405e0e114ef57',
    text: '''
case book-detective-01-10
title The Missing Piggy Bank in the Kitchen
setting home
area A Kitchen
area B Living Room
area C Garage
area D Bedroom
area E Hall
kind k block kitchen worktop
kind d sit sofa
kind r sit rug
kind a sit car
kind b sit bed
kind c sit chair
kind o block bookcase
grid Home 6 6
E.. E.. A.. A.. D.. Db4
Eo6 Eo6 Ak1 Ak1 D.. Db4
C.. C.. C.. D.. D.. D..
C.. Ca3 C.. D.. D.. D..
C.. Ca3 B.. Dc. D.. Db5
C.. C.. Bd2 Bd2 Br. Db5
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Vlad m
clue A offset E * -3
clue B is in B
clue C is beside a
clue D is line row c
clue D only on b
clue E alone
extra A is in C
extra A is line col o
extra B is areacorner
extra B is line col k
extra C is line col a
extra E only beside k
solution A=1:4:1 B=1:6:3 C=1:3:2 D=1:5:6 E=1:1:4 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 11,
    id: 'book-detective-02-11',
    tier: 'tutorial',
    size: '4x4',
    sha256: '1d88bd629055dc48666b0e6a018d5df4c74814e02b3daba8067874d13f796d1c',
    text: '''
case book-detective-02-11
title The Lost Ruby in the Dunes
setting beach
area A Sea
area B Dunes
area C Rocks
kind q sit swim ring
kind y block dune
kind x block big rock
grid Beach 4 4
B.. B.. B.. A..
By. B.. A.. A..
Cx1 Cx1 Aq. A..
C.. C.. A.. Aq.
person A Adam m
person B Bea f
person C Cora f
silent V Val m
clue A is in B
clue B is on q
clue C is in C
clue C is col 2
extra A is beside y
solution A=1:1:1 B=1:3:3 C=1:4:2 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 12,
    id: 'book-detective-02-12',
    tier: 'tutorial',
    size: '4x4',
    sha256: '72840b37d0dd4ff9a259611151afa4f74c55bb6b8742d8a78c1686e694f91614',
    text: '''
case book-detective-02-12
title The Lost Wallet in the Sand
setting beach
area A Sand
area B Cafe
area C Sea
kind d sit sunbed
kind t block table
kind c sit chair
kind q sit swim ring
grid Beach 4 4
C.. C.. C.. Cq.
C.. Cq. C.. B..
Ad. A.. C.. Bc.
B.. B.. B.. Bt.
person A Adam m
person B Bea f
person C Carl m
silent V Vicky f
clue A is on c
clue B is beside q
clue B is row 2
clue C is in B
clue C is col 1
solution A=1:3:4 B=1:2:3 C=1:4:1 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 13,
    id: 'book-detective-02-13',
    tier: 'easy',
    size: '5x5',
    sha256: '7594e70fa9e921934fb62d2d9d2bd9d5cefe847a6a9fb0dc2f1eee297afcb38c',
    text: '''
case book-detective-02-13
title The Lost Necklace in the Pier
setting beach
area A Sea
area B Pier
area C Cafe
area D Sand
kind b sit boat
kind 1 block barrel
kind o block long table
kind c sit chair
kind u block umbrella
grid Beach 5 5
B.. A.. A.. Ab1 A..
B1. B.. A.. Ab1 A..
B.. D.. Du. C.. A..
B.. D.. D.. Co2 Co2
B.. D.. Du. C.. Cc.
person A Anna f
person B Bea f
person C Cora f
person D Dan m
silent V Viola f
clue A is corner
clue B is in B
clue C is beside u
clue D is row 1
clue D is beside 1
extra A is row 5
solution A=1:5:5 B=1:2:2 C=1:4:3 D=1:1:1 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 14,
    id: 'book-detective-02-14',
    tier: 'easy',
    size: '5x5',
    sha256: '136264ba2dd66ca2f92a016626ace4dcf80b162abcf0b12cb0f4e081528e3866',
    text: '''
case book-detective-02-14
title The Lost Crown in the Sand
setting beach
area A Pier
area B Sea
area C Cafe
area D Sand
kind 0 sit rope coil
kind 3 sit deckchair
kind s block surfboard
kind t block table
kind c sit chair
kind i sit picnic blanket
grid Beach 5 5
A.. A3. D.. Di2 Di2
A.. A.. A.. A0. D..
A.. A.. A.. A.. B..
C.. C.. A.. B.. B..
Ct. Cc. B.. Bs1 Bs1
person A Anna f
person B Bea f
person C Carl m
person D Dan m
silent V Vlad m
clue A is beside 0
clue B is beside t
clue C is on i
clue C is corner
clue D is beside s
clue D is row 4
solution A=1:2:3 B=1:5:2 C=1:1:5 D=1:4:4 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 15,
    id: 'book-detective-02-15',
    tier: 'easy',
    size: '5x5',
    sha256: 'e8b0db1cdc0fde182d346780462e7065b598deb7f6a6c7facac9e2e33eb94424',
    text: '''
case book-detective-02-15
title The Lost Pocket Watch in the Dunes
setting beach
area A Rocks
area B Sea
area C Cafe
area D Dunes
kind x block big rock
kind a sit canoe
kind n block counter
kind c sit chair
kind y block dune
grid Beach 5 5
Ba2 Ba2 B.. B.. Cc.
Dy. B.. C.. C.. Cn3
D.. B.. C.. C.. Cn3
A.. Ax1 C.. C.. C..
A.. Ax1 A.. C.. Cc.
person A Anna f
person B Ben m
person C Carl m
person D Dan m
silent V Vlad m
clue A is in D
clue B is col 2
clue C is on c
clue D is col 4
clue D is in B
solution A=1:3:1 B=1:2:2 C=1:5:5 D=1:1:4 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 16,
    id: 'book-detective-02-16',
    tier: 'easy',
    size: '6x6',
    sha256: 'ae8b95f9c53caa278516057351ed1a1b63389242d06639b4a0a04fdfb3b95a8c',
    text: '''
case book-detective-02-16
title The Lost Painting in the Sand
setting beach
area A Cafe
area B Rocks
area C Sand
area D Sea
area E Dunes
kind t block table
kind c sit chair
kind k block rock
kind g block rock pool
kind u block umbrella
kind q sit swim ring
kind y block dune
grid Beach 6 6
E.. A.. Ac. At. B.. B..
E.. At. Ac. A.. B.. B..
Ey. A.. A.. A.. B.. B..
Cu. D.. D.. B.. Bg1 B..
C.. D.. Dq. B.. Bg1 Bk.
C.. D.. Dq. B.. B.. B..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Val m
clue A is beside g
clue A is row 6
clue B is on q
clue C is beside c
clue D is corner
clue E is beside k
extra C is row 2
extra D is row 1
solution A=1:6:5 B=1:5:3 C=1:2:4 D=1:1:1 E=1:4:6 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 17,
    id: 'book-detective-02-17',
    tier: 'easy',
    size: '6x6',
    sha256: '6a80ba3e12f78fc11b3d025c98f3a392b34a84d2a43b79049105505d588a9fa4',
    text: '''
case book-detective-02-17
title The Lost Gold Coin in the Dunes
setting beach
area A Pier
area B Dunes
area C Cafe
area D Sand
area E Sea
kind 3 sit deckchair
kind y block dune
kind t block table
kind c sit chair
kind v block volleyball net
kind s block surfboard
grid Beach 6 6
Cc. C.. C.. D.. D.. D..
Ct. C.. C.. D.. D.. D..
B.. C.. Dv1 Dv1 Dv1 D..
By. A.. A.. A3. Es2 Es2
B.. B.. A.. A3. E.. E..
B.. By. A.. A.. A.. A..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vlad m
clue A is in A
clue B is on 3
clue B is row 4
clue C is beside v
clue D is row 1
clue D is beside t
clue E is corner
extra A is beside 3
extra A is col 3
extra C is row 2
extra E is row 6
solution A=1:5:3 B=1:4:4 C=1:2:5 D=1:1:1 E=1:6:6 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 18,
    id: 'book-detective-02-18',
    tier: 'easy',
    size: '6x6',
    sha256: 'f02458a6043328f28948b0a711a17da35dbb53a2543a70dd441445e639c43ecf',
    text: '''
case book-detective-02-18
title The Lost Diamond Ring in the Pier
setting beach
area A Sand
area B Cafe
area C Pier
area D Dunes
area E Sea
kind s block surfboard
kind t block table
kind c sit chair
kind 1 block barrel
kind y block dune
kind z block beach grass
kind b sit boat
grid Beach 6 6
D.. Dz2 Dz2 A.. As1 A..
D.. D.. A.. A.. As1 A..
D.. D.. D.. B.. A.. A..
Dy. D.. Eb3 B.. Bt. Bt.
C1. E.. Eb3 E.. Bc. Bc.
C.. E.. E.. E.. B.. B..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Viola f
clue A is in A
clue B is beside c
clue B is corner
clue C is col 2
clue D is beside t
clue E is on c
extra A is row 2
extra C is in D
solution A=1:2:3 B=1:6:6 C=1:3:2 D=1:4:4 E=1:5:5 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 19,
    id: 'book-detective-02-19',
    tier: 'normal',
    size: '6x6',
    sha256: '12feb09d009117fb9b078042e68d76d25d4cd788ed36ab3910315a8093387d9e',
    text: '''
case book-detective-02-19
title The Lost Key in the Sand
setting beach
area A Pier
area B Cafe
area C Sea
area D Dunes
area E Sand
kind 1 block barrel
kind n block counter
kind m sit air mattress
kind y block dune
kind p block palm
kind 3 sit deckchair
grid Beach 6 6
D.. D.. D.. D.. D.. Dp.
D.. D.. A1. Dy. D.. Dy.
C.. A.. A.. A.. A.. B..
C.. A1. C.. E.. B.. B..
C.. C.. Cm2 E.. Bn1 Bn1
C.. C.. Cm2 E3. B.. B..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Vera f
clue A is row 5
clue B is beside n
clue C is on m
clue D dir A 0 -1
clue D is row 3
clue E is line col y
extra A is line col 1
extra B is line row 1
extra D is areacorner
extra E is line col 3
solution A=1:5:2 B=1:4:6 C=1:6:3 D=1:3:1 E=1:1:4 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 20,
    id: 'book-detective-02-20',
    tier: 'normal',
    size: '6x6',
    sha256: '6d45bc51dbcf17054daacf33b9765d9e3513a8efdb3b6ea9f6f81f2c4fe100b9',
    text: '''
case book-detective-02-20
title The Lost Piggy Bank in the Pier
setting beach
area A Cafe
area B Pier
area C Rocks
area D Sea
area E Sand
kind 2 block corner cafe counter
kind 1 block barrel
kind k block rock
kind g block rock pool
kind e sit raft
kind u block umbrella
grid Beach 6 6
A.. A.. A.. C.. C.. C..
A.. A.. A.. C.. C.. C..
A21 A21 A.. Cg2 Cg2 Ck.
A.. A21 A.. De3 C.. E..
B.. B.. B1. De3 D.. E..
B.. B.. B1. D.. D.. Eu.
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Vlad m
clue A is border
clue A is row 2
clue B is line col k
clue C is line row u
clue D offset C * 3
clue D is not in D
clue E is in D
clue E is areacorner
extra B is in E
extra C is in B
extra D is line col g
extra E is not border
solution A=1:2:1 B=1:5:6 C=1:6:2 D=1:1:5 E=1:4:4 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 21,
    id: 'book-detective-03-21',
    tier: 'easy',
    size: '5x5',
    sha256: 'f7edd4861524c730432f6800f1b91e4f065266f1b879b5b751ce2a37a804947d',
    text: '''
case book-detective-03-21
title The Hidden Ruby in the Clearing
setting forest
area A Lake
area B Clearing
area C Cave
area D Pines
kind s block reeds
kind q block duck
kind u block bush
kind k block rock
kind e block pine tree
grid Forest 5 5
De. D.. D.. A.. A..
D.. D.. D.. A.. A..
Bu. B.. B.. A.. As1
C.. C.. A.. As1 As1
C.. Ck. A.. Aq. A..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
silent V Viola f
clue A is row 4
clue A is in A
clue B is col 1
clue C is beside s
clue D is beside q
solution A=1:4:3 B=1:2:1 C=1:3:4 D=1:5:5 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 22,
    id: 'book-detective-03-22',
    tier: 'easy',
    size: '5x5',
    sha256: 'e73de39be683a6248d835c4c73faa0c877719c3a2e180ac9f16c5c7761c7d55b',
    text: '''
case book-detective-03-22
title The Hidden Wallet in the Clearing
setting forest
area A Cave
area B Path
area C Clearing
area D Pines
kind v block big rock
kind l sit log
kind u block bush
kind e block pine tree
grid Forest 5 5
Cl. C.. Bu. B.. B..
C.. C.. B.. B.. De.
C.. C.. A.. D.. D..
A.. A.. A.. Al. Av1
A.. A.. A.. A.. Av1
person A Adam m
person B Bea f
person C Carl m
person D Dana f
silent V Vera f
clue A is beside l
clue B is in B
clue C is beside e
clue D is beside v
clue D is row 4
extra A is in C
extra B is beside u
solution A=1:1:2 B=1:2:3 C=1:3:5 D=1:4:4 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 23,
    id: 'book-detective-03-23',
    tier: 'easy',
    size: '6x6',
    sha256: '4cb37c2fa3a907e95906bbd7d4962a1d480290ea6fc98b0110f6d46d22e2485c',
    text: '''
case book-detective-03-23
title The Hidden Necklace in the Path
setting forest
area A Lake
area B Path
area C Cave
area D Cabin
area E Pines
kind k block rock
kind u block bush
kind v block big rock
kind t block table
kind c sit chair
kind e block pine tree
grid Forest 6 6
A.. A.. A.. B.. Bk. B..
A.. Ak. A.. B.. B.. Bu.
A.. A.. D.. B.. B.. B..
A.. Ak. Dc. Dt. Bk. B..
C.. C.. C.. Cv1 Bu. E..
C.. C.. C.. Cv1 C.. Ee.
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Victor m
clue A is beside u
clue B is row 4
clue C is beside c
clue D is beside v
clue E is in B
extra A is beside k
extra D is row 6
extra E is col 4
solution A=1:1:6 B=1:4:1 C=1:3:3 D=1:6:5 E=1:2:4 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 24,
    id: 'book-detective-03-24',
    tier: 'easy',
    size: '6x6',
    sha256: '895f9dc6da70c1941dedc523ddeab6d8cdde7c7a24edae89c8e43377adb1872f',
    text: '''
case book-detective-03-24
title The Hidden Crown in the Clearing
setting forest
area A Clearing
area B Path
area C Cabin
area D Cave
area E Lake
kind k block rock
kind f block fence
kind w block wardrobe
kind s block reeds
grid Forest 6 6
A.. B.. B.. B.. B.. B..
A.. B.. Bf1 Bf1 Bf1 Es3
A.. Ak. B.. C.. Es3 Es3
C.. Cw2 Cw2 C.. E.. E..
D.. D.. D.. E.. E.. E..
D.. Dk. Dk. E.. E.. E..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Vera f
clue A is in C
clue B is col 5
clue B is beside s
clue C is in B
clue D is beside k
clue E is in A
clue E is corner
extra A is col 4
extra C is beside f
extra D is row 5
solution A=1:3:4 B=1:4:5 C=1:2:2 D=1:5:3 E=1:1:1 V=1:6:6
''',
  ),
  FrozenBookCase(
    number: 25,
    id: 'book-detective-03-25',
    tier: 'easy',
    size: '6x6',
    sha256: 'cc941291283aa939879700f5270f7ab840377414e09f55115996b10c3e77161f',
    text: '''
case book-detective-03-25
title The Hidden Pocket Watch in the Pines
setting forest
area A Cabin
area B Clearing
area C Cave
area D Pines
area E Path
kind t block table
kind c sit chair
kind g block log pile
kind u block bush
kind v block big rock
kind e block pine tree
grid Forest 6 6
De. D.. D.. E.. E.. Eu.
D.. D.. De. E.. E.. Eu.
D.. D.. B.. B.. B.. B..
At. Ac. B.. Bu. B.. B..
C.. C.. Cv2 Bg1 Bg1 Bg1
C.. C.. Cv2 B.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eli m
silent V Vera f
clue A is row 2
clue B is in D
clue C is beside g
clue C is beside u
clue D is corner
clue D is col 1
clue E is in C
extra A is in E
extra B is row 1
extra E is beside v
solution A=1:2:4 B=1:1:3 C=1:4:5 D=1:6:1 E=1:5:2 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 26,
    id: 'book-detective-03-26',
    tier: 'easy',
    size: '6x6',
    sha256: 'c7a6f6cbda2b69d9c6015f9e5a69d304781848f7ac8098f7c67c4036e6c724c1',
    text: '''
case book-detective-03-26
title The Hidden Painting in the Path
setting forest
area A Pines
area B Cabin
area C Clearing
area D Path
area E Lake
kind e block pine tree
kind t block table
kind c sit chair
kind k block rock
kind u block bush
kind b sit boat
grid Forest 6 6
Bt. Ae. E.. E.. D.. D..
Bc. A.. A.. E.. Du. D..
Ae. A.. E.. E.. E.. D..
E.. E.. Ek. E.. E.. E..
Eb1 Ek. Ck. C.. C.. Ck.
Eb1 E.. C.. C.. C.. C..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vera f
clue A is beside e
clue B is in B
clue C is beside u
clue D is in E
clue E is row 5
extra D is row 4
extra E is in C
solution A=1:3:2 B=1:2:1 C=1:1:5 D=1:4:6 E=1:5:4 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 27,
    id: 'book-detective-03-28',
    tier: 'normal',
    size: '6x6',
    sha256: '6822215485c135fbd57c5ab21e9d9efea2dd2ff40c7f38670de84d8045d170ee',
    text: '''
case book-detective-03-28
title The Hidden Diamond Ring in the Clearing
setting forest
area A Cave
area B Path
area C Pines
area D Clearing
area E Cabin
kind k block rock
kind y block stalagmites
kind e block pine tree
kind l sit log
kind c sit chair
grid Forest 6 6
D.. E.. A.. A.. Ay1 A..
Dl. E.. Ec. A.. Ay1 A..
D.. E.. Ak. A.. A.. A..
D.. C.. Ck. C.. C.. C..
B.. Bk. Ce. C.. C.. C..
B.. B.. C.. C.. Ce. C..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
silent V Val m
clue A dir B 0 -1
clue A is line row y
clue B is not beside y
clue B is row 3
clue C offset E * 1
clue D is on c
clue E is corner
extra A is in A
extra B is border
extra C is in C
extra C is areacorner
extra E is col 1
solution A=1:1:4 B=1:3:6 C=1:4:2 D=1:2:3 E=1:6:1 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 28,
    id: 'book-detective-03-29',
    tier: 'normal',
    size: '7x7',
    sha256: 'd03dc9355cfb7addbe37d6c63c791a649fdfc6714517a0ae5c592ccd225c305d',
    text: '''
case book-detective-03-29
title The Hidden Key in the Pines
setting forest
area A Pines
area B Cave
area C Path
area D Clearing
area E Cabin
area F Lake
kind e block pine tree
kind k block rock
kind g block log pile
kind f block fence
kind u block bush
kind w block wardrobe
grid Forest 7 7
E.. Ew3 Ew3 E.. D.. D.. D..
C.. E.. Df2 Df2 Df2 D.. D..
Ck. C.. C.. Du. D.. Du. D..
C.. B.. B.. B.. D.. D.. D..
A.. F.. Bk. B.. B.. B.. Bg1
Ae. F.. Bk. F.. B.. B.. Bg1
A.. F.. Fk. Fk. F.. B.. Bg1
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Victor m
clue A is not in B
clue B dir D 0 1
clue C is line col k
clue C is in F
clue D is line row k
clue D is in B
clue E is beside u
clue E is col 7
clue F is in C
extra A is border
extra A is beside k
extra B is in D
extra B is line col u
extra D is not border
extra F is line col e
solution A=1:7:2 B=1:1:6 C=1:6:4 D=1:5:5 E=1:3:7 F=1:2:1 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 29,
    id: 'book-detective-03-30',
    tier: 'normal',
    size: '7x7',
    sha256: 'bd3ecec27335ad4a352050351250b8b4f6d5a3d4b130b89fe0f31bba036aba8e',
    text: '''
case book-detective-03-30
title The Hidden Piggy Bank in the Clearing
setting forest
area A Cabin
area B Cave
area C Path
area D Pines
area E Clearing
area F Lake
kind o block long table
kind c sit chair
kind t block table
kind k block rock
kind f block fence
kind e block pine tree
kind l sit log
kind b sit boat
kind i sit raft
grid Forest 7 7
C.. C.. C.. C.. D.. D.. D..
Cf2 Cf2 Cf2 D.. D.. D.. De.
Ac. C.. C.. C.. El. D.. De.
At. Ao1 C.. C.. E.. Bk. B..
Ac. Ao1 A.. F.. F.. F.. Fi4
A.. A.. A.. F.. Fb3 Fb3 Fi4
A.. A.. F.. F.. F.. F.. F..
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eli m
person F Finn m
silent V Vanda f
clue A dir B -1 1
clue A is not beside e
clue B dir F -1 1
clue B is col 5
clue C is line col o
clue D is line col c
clue E only beside i
clue F is in C
clue F is line col f
extra A is in D
extra B is line col b
extra C only beside f
extra D is in A
extra F is not border
solution A=1:1:6 B=1:2:5 C=1:3:2 D=1:6:1 E=1:7:7 F=1:4:3 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 30,
    id: 'book-detective-03-27',
    tier: 'normal',
    size: '6x6',
    sha256: '600c75e7468ebc167b53c553f8152d901970204e83dd8d6fd077d12df4b3f787',
    text: '''
case book-detective-03-27
title The Hidden Gold Coin in the Clearing
setting forest
area A Clearing
area B Cabin
area C Pines
area D Path
area E Lake
kind f block fence
kind o block long table
kind c sit chair
kind e block pine tree
kind u block bush
kind k block rock
grid Forest 6 6
E.. E.. Ce. C.. B.. Bo2
E.. E.. C.. C.. Bc. Bo2
E.. Ek. Ce. C.. B.. B..
E.. Ek. Du. D.. B.. B..
E.. Af1 Af1 Af1 A.. A..
A.. A.. A.. A.. A.. A..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
silent V Vicky f
clue A is beside k
clue B is beside f
clue C dir E 1 0
clue D is on c
clue E is beside u
extra A is border
extra B is line col f
extra C is in A
extra C is row 5
solution A=1:3:1 B=1:6:3 C=1:5:6 D=1:2:5 E=1:4:4 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 31,
    id: 'book-detective-04-31',
    tier: 'easy',
    size: '6x6',
    sha256: '55f4ee468ffeb7ec5da1c674debfb9343b31ed17c99b10e4f6aab2bea26b4cb2',
    text: '''
case book-detective-04-31
title The Secret Ruby in the Shop
setting city
area A Bank
area B Cafe
area C Shop
area D Square
area E Park
kind y block bank teller counter
kind z block safe
kind k block counter
kind c sit chair
kind d block clothes rack
kind m block lamp
kind e block tree
grid City 6 6
B.. B.. B.. Az. Dm. D..
Bk2 B.. B.. A.. A.. D..
Bk2 B.. B.. A.. A.. A..
B.. B.. Bc. Ay1 Ay1 Cd3
E.. B.. C.. C.. C.. Cd3
E.. E.. Ee. C.. C.. C..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Viola f
clue A is beside d
clue B is in E
clue C is beside y
clue D is in D
clue D is row 2
clue E is beside c
extra B is row 6
solution A=1:5:5 B=1:6:1 C=1:3:4 D=1:2:6 E=1:4:2 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 32,
    id: 'book-detective-04-32',
    tier: 'easy',
    size: '6x6',
    sha256: '644d85bd947eb0a3394a92b07c60b503669482149d2afbf1b86380560182646a',
    text: '''
case book-detective-04-32
title The Secret Wallet in the Square
setting city
area A Bank
area B Shop
area C Park
area D Square
area E Cafe
kind y block bank teller counter
kind z block safe
kind d block clothes rack
kind e block tree
kind t block table
kind c sit chair
kind j sit corner bench
grid City 6 6
B.. E.. Ej3 Ej3 E.. E..
B.. E.. Ej3 E.. E.. E..
B.. B.. E.. E.. E.. E..
Bd2 Bd2 Ec. A.. A.. A..
Ce. C.. Et. Az. A.. A..
D.. De. D.. Ay1 Ay1 A..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Vince m
clue A is beside d
clue B is in C
clue C is in D
clue D is corner
clue E is beside z
extra D is row 1
solution A=1:3:1 B=1:5:2 C=1:6:3 D=1:1:6 E=1:4:4 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 33,
    id: 'book-detective-04-33',
    tier: 'easy',
    size: '6x6',
    sha256: '7592600f2ad720facced1341942196d21669e7a596fc44a6579a6f804536aedf',
    text: '''
case book-detective-04-33
title The Secret Necklace in the Cafe
setting city
area A Street
area B Park
area C Shop
area D Bank
area E Cafe
kind a sit car
kind i block bin
kind h block hedge
kind d block clothes rack
kind y block bank teller counter
kind x block corner cafe counter
grid City 6 6
D.. Dy4 Dy4 D.. C.. C..
D.. D.. D.. Cd3 Cd3 C..
D.. D.. Bh2 Bh2 B.. B..
Ex5 Aa1 Aa1 Ai. A.. A..
Ex5 Ex5 A.. A.. A.. A..
E.. E.. E.. E.. E.. A..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Vlad m
clue A is col 6
clue A is in A
clue B is in B
clue C is col 4
clue D is on a
clue D is col 2
clue E is beside x
solution A=1:5:6 B=1:3:5 C=1:1:4 D=1:4:2 E=1:6:1 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 34,
    id: 'book-detective-04-34',
    tier: 'easy',
    size: '6x6',
    sha256: '99d5f6ecdc39ce5239a0ecab0769288938c1bc2511b66bf246dcbe36066c88bd',
    text: '''
case book-detective-04-34
title The Secret Crown in the Cafe
setting city
area A Bank
area B Square
area C Cafe
area D Street
area E Park
kind y block bank teller counter
kind l sit long bench
kind e block tree
kind k block counter
kind m block lamp
kind h block hedge
grid City 6 6
Ck3 Ck3 C.. C.. C.. Eh4
C.. Bl2 B.. E.. E.. Eh4
B.. Bl2 B.. E.. E.. A..
B.. Bl2 B.. B.. Ay1 Ay1
B.. B.. Be. B.. Dm. A..
B.. B.. B.. B.. D.. D..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Victor m
clue A is row 5
clue B is on l
clue C is in C
clue C is col 4
clue D is in E
clue E is beside k
extra D is row 3
solution A=1:5:6 B=1:4:2 C=1:1:4 D=1:3:5 E=1:2:1 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 35,
    id: 'book-detective-04-35',
    tier: 'easy',
    size: '6x6',
    sha256: 'cef4778bcd6990d1f7b9a798ec5a1b33e3d7f5c24d5a3974f28698bc8af044d2',
    text: '''
case book-detective-04-35
title The Secret Pocket Watch in the Shop
setting city
area A Park
area B Square
area C Shop
area D Cafe
area E Street
kind h block hedge
kind n sit bench
kind s block shelf
kind b block bookcase
kind x block corner cafe counter
kind c sit chair
kind u sit bus
grid City 6 6
E.. E.. D.. D.. D.. Dx3
E.. Eu4 D.. D.. Dx3 Dx3
E.. Eu4 D.. D.. Dc. D..
E.. Eu4 A.. Ah1 Bn. B..
C.. C.. A.. Ah1 B.. B..
C.. Cb2 Cb2 Cs. C.. C..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Viola f
clue A is beside c
clue B is on u
clue C is beside s
clue D is in B
clue E is beside h
clue E is row 4
extra D is row 5
solution A=1:3:4 B=1:2:2 C=1:6:5 D=1:5:6 E=1:4:3 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 36,
    id: 'book-detective-04-36',
    tier: 'easy',
    size: '6x6',
    sha256: '988860bb80450ee1851cfc2bdd008363264771a40b3a5777677dfbe8d57e81ca',
    text: '''
case book-detective-04-36
title The Secret Painting in the Street
setting city
area A Cafe
area B Shop
area C Square
area D Park
area E Street
kind k block counter
kind t block table
kind c sit chair
kind d block clothes rack
kind q block service counter
kind i block bin
kind e block tree
kind a sit car
kind m block lamp
grid City 6 6
Bt. B.. B.. C.. Ci. D..
Bd2 Bd2 B.. B.. B.. De.
A.. B.. B.. Bq3 Bq3 B..
A.. Ak1 B.. E.. E.. E..
A.. Ak1 A.. A.. Ea4 Ea4
At. Ac. A.. Em. E.. E..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
silent V Vlad m
clue A is beside t
clue B is beside k
clue C is on a
clue C is col 5
clue D is row 2
clue E is in C
extra A is in A
extra B is col 1
solution A=1:6:2 B=1:4:1 C=1:5:5 D=1:2:3 E=1:1:4 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 37,
    id: 'book-detective-04-37',
    tier: 'normal',
    size: '6x6',
    sha256: '3edef7157bd95821678457e8223abe6a3d1672e54cf4d2151fa0e216ba90cc2d',
    text: '''
case book-detective-04-37
title The Secret Gold Coin in the Cafe
setting city
area A Park
area B Street
area C Square
area D Shop
area E Cafe
kind e block tree
kind a sit car
kind i block bin
kind m block lamp
kind s block shelf
kind b block bookcase
kind t block table
kind c sit chair
grid City 6 6
B.. Bi. B.. Ba1 Bi. B..
B.. B.. B.. Ba1 B.. B..
B.. E.. E.. Ec. A.. B..
Db2 Db2 E.. Et. Ae. A..
D.. D.. D.. C.. C.. A..
D.. Ds. D.. Cm. C.. Cm.
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Viola f
clue A dir E 0 1
clue A is in B
clue B is col 1
clue C is line col e
clue C is beside a
clue D is not in D
clue E is on c
extra A is line row i
extra B is in D
extra D is line row b
solution A=1:1:6 B=1:6:1 C=1:2:5 D=1:4:3 E=1:3:4 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 38,
    id: 'book-detective-04-39',
    tier: 'normal',
    size: '7x7',
    sha256: '232197d9f26e503a37f8985583e38abf9cc0cc60742721ae068892acc6b018df',
    text: '''
case book-detective-04-39
title The Secret Key in the Shop
setting city
area A Square
area B Cafe
area C Street
area D Park
area E Shop
area F Bank
kind m block lamp
kind o block long table
kind c sit chair
kind a sit car
kind e block tree
kind d block clothes rack
kind y block bank teller counter
grid City 7 7
A.. A.. Am. A.. A.. Am. E..
F.. A.. B.. A.. E.. E.. E..
F.. F.. B.. A.. A.. Ed3 Ed3
Fy4 Fy4 Bo1 A.. A.. Ca2 E..
B.. B.. Bo1 C.. C.. Ca2 C..
De. D.. Bc. C.. C.. Cm. C..
D.. B.. B.. C.. Cm. C.. C..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Viola f
clue A is on a
clue B is beside m
clue C offset D * -1
clue C is in F
clue D only beside o
clue E alone
clue F is line row d
extra B is line row c
extra C is line col e
extra E is line col d
extra E is in E
extra F is in A
solution A=1:4:6 B=1:6:5 C=1:2:1 D=1:5:2 E=1:1:7 F=1:3:4 V=1:7:3
''',
  ),
  FrozenBookCase(
    number: 39,
    id: 'book-detective-04-40',
    tier: 'hard',
    size: '7x7',
    sha256: 'f4d98ba2e51523340a6b0784981275bc840ab97a5f855c6f300a476d6aada065',
    text: '''
case book-detective-04-40
title The Secret Piggy Bank in the Shop
setting city
area A Street
area B Square
area C Bank
area D Cafe
area E Shop
area F Park
kind m block lamp
kind i block bin
kind y block bank teller counter
kind z block safe
kind t block table
kind c sit chair
kind d block clothes rack
kind e block tree
grid City 7 7
F.. F.. F.. B.. E.. E.. E..
F.. Dc. Dt. B.. Et. E.. E..
Fe. B.. Bi. B.. E.. E.. E..
Fe. B.. B.. Bi. B.. Ed3 Ed3
B.. B.. Am. C.. Cz. C.. C..
A.. A.. A.. C.. C.. C.. C..
C.. Cy1 Cy1 C.. C.. Cy2 Cy2
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Vera f
clue A is line row i
clue A is not beside d
clue B is border
clue C is in E|F
clue C is line col c
clue D is in E
clue E only beside i
clue F others m 1
clue F is line col i
extra A is row 3
extra B is beside y
extra D is line row c
extra E is line row d
extra F is in B|C
solution A=1:3:5 B=1:6:7 C=1:1:2 D=1:2:6 E=1:4:3 F=1:7:4 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 40,
    id: 'book-detective-04-38',
    tier: 'normal',
    size: '6x6',
    sha256: 'a258af4d97024d23122fed7df843afb0750c6fd01cb3e62022b520eb3e7230c9',
    text: '''
case book-detective-04-38
title The Secret Diamond Ring in the Park
setting city
area A Cafe
area B Bank
area C Shop
area D Park
area E Street
kind k block counter
kind y block bank teller counter
kind s block shelf
kind q block service counter
kind h block hedge
kind m block lamp
grid City 6 6
B.. B.. B.. B.. By2 By2
B.. C.. C.. C.. B.. B..
C.. C.. C.. A.. B.. B..
Cs. Cq3 Cq3 A.. A.. A..
Dh4 D.. E.. A.. A.. A..
Dh4 D.. Em. A.. Ak1 Ak1
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Vanda f
clue A offset B -3 *
clue A is border
clue B offset E 2 *
clue B is not beside k
clue C with B
clue D is in D
clue E is beside s
extra A is line col y
extra B is in A
extra C is line col k
extra C is line row q
solution A=1:2:6 B=1:5:4 C=1:4:5 D=1:6:2 E=1:3:1 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 41,
    id: 'book-detective-05-41',
    tier: 'easy',
    size: '6x6',
    sha256: '4b72542f583b1d0ec48506a30a2c23628b148ba74d0b7632ca0c4d06c8ddee54',
    text: '''
case book-detective-05-41
title The Forgotten Ruby in the House
setting farm
area A House
area B Barn
area C Yard
area D Orchard
area E Pond
kind w block wardrobe
kind o block cow
kind g block pig
kind n sit wagon
kind a sit tractor
kind x block apple tree
kind d sit boat
kind e block duck
seat a
grid Farm 6 6
C.. C.. C.. C.. C.. C..
C.. C.. Ca3 Ca3 C.. C..
D.. Cn2 Cn2 A.. C.. Cg.
Dx. D.. A.. Aw1 Aw1 Ee.
E.. E.. E.. Ed4 Ed4 E..
Bo. B.. E.. E.. E.. E..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vince m
clue A is beside n
clue B is in C
clue B is col 5
clue C is beside w
clue C is row 3
clue D is in A
clue E is corner
extra E is col 6
solution A=1:2:2 B=1:1:5 C=1:3:4 D=1:4:3 E=1:6:6 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 42,
    id: 'book-detective-05-42',
    tier: 'easy',
    size: '6x6',
    sha256: '97de320204e279553c9160b7d9abbe0cd9f473d16f278d993f019b2865c164ec',
    text: '''
case book-detective-05-42
title The Forgotten Wallet in the House
setting farm
area A Pond
area B House
area C Barn
area D Field
area E Yard
kind e block duck
kind k block rock
kind c sit chair
kind h sit hay bale
kind z block hedge
grid Farm 6 6
Ch. B.. Bc. B.. E.. E..
C.. Ch. E.. Ez2 Ez2 E..
C.. C.. C.. A.. Ak. A..
C.. A.. Ae. A.. Ae. A..
D.. Dz1 A.. A.. A.. A..
D.. Dz1 A.. A.. Ak. A..
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Viola f
clue A is in A
clue B is beside k
clue C is on h
clue D is beside e
clue D is col 4
clue E is col 6
clue E is beside z
extra A is col 3
solution A=1:6:3 B=1:5:5 C=1:1:1 D=1:4:4 E=1:2:6 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 43,
    id: 'book-detective-05-43',
    tier: 'easy',
    size: '6x6',
    sha256: '606a012bfa825ef674e80d76b87fb2f608b2678d172a80d33d90ca776aed1ffb',
    text: '''
case book-detective-05-43
title The Forgotten Necklace in the Yard
setting farm
area A Pond
area B Yard
area C Barn
area D House
area E Orchard
kind d sit boat
kind e block duck
kind a sit tractor
kind g block pig
kind b sit bed
kind t block table
kind c sit chair
kind x block apple tree
seat a
grid Farm 6 6
Cg. C.. A.. Ad1 A.. Ae.
C.. D.. A.. Ad1 A.. A..
Dc. D.. A.. A.. A.. E..
Dt. Db3 Ae. Ba2 Ex. E..
D.. Db3 B.. Ba2 E.. E..
D.. D.. B.. B.. Ex. E..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Viola f
clue A is beside e
clue A is col 3
clue B is beside x
clue C is corner
clue C is col 1
clue D is in B
clue E is in C
extra D is col 4
solution A=1:3:3 B=1:5:5 C=1:6:1 D=1:4:4 E=1:1:2 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 44,
    id: 'book-detective-05-44',
    tier: 'easy',
    size: '6x6',
    sha256: '9457d4ff2b05a4a4199186370364750a4086d1f1b3b11e0c4ae392299508bc0f',
    text: '''
case book-detective-05-44
title The Forgotten Crown in the Field
setting farm
area A Yard
area B House
area C Orchard
area D Field
area E Pond
kind g block pig
kind n sit wagon
kind c sit chair
kind x block apple tree
kind u block trough
kind e block duck
grid Farm 6 6
E.. E.. E.. E.. E.. E..
D.. E.. Ee. Ee. A.. A..
D.. D.. D.. An1 An1 A..
Du2 Du2 A.. A.. A.. A..
C.. C.. Cx. A.. A.. A..
C.. C.. C.. B.. Bc. Ag.
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Val m
clue A is row 4
clue B is in E
clue B is col 5
clue C is beside x
clue D is beside e
clue E is on n
solution A=1:4:6 B=1:1:5 C=1:6:3 D=1:2:2 E=1:3:4 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 45,
    id: 'book-detective-05-46',
    tier: 'normal',
    size: '6x6',
    sha256: '1d3454e5591abf14e637fb719a9c0255e473bb46ab687a06c1633d605e9817d7',
    text: '''
case book-detective-05-46
title The Forgotten Painting in the Orchard
setting farm
area A House
area B Orchard
area C Field
area D Pond
area E Barn
kind l block long table
kind c sit chair
kind x block apple tree
kind h sit hay bale
kind k block rock
kind g block pig
kind u block trough
grid Farm 6 6
B.. E.. E.. E.. Dk. D..
B.. Bx. E.. E.. D.. D..
B.. Bx. B.. E.. E.. E..
C.. C.. C.. Eu2 Eu2 Eg.
Ac. A.. Ch. E.. Eg. C..
Al1 Al1 C.. Ch. C.. C..
open Farm 2 2 E door
open Farm 6 2 E door
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
silent V Vlad m
clue A dir C 1 0
clue A only on c
clue B is front door
clue C is line col u
clue D only beside g
clue E with D
extra C is row 2
extra E is col 4
extra E is in E
solution A=1:5:1 B=1:6:3 C=1:2:5 D=1:3:6 E=1:1:4 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 46,
    id: 'book-detective-05-47',
    tier: 'normal',
    size: '7x7',
    sha256: '5f40e62dcea73ee2f6d778ce4d99b9178539b30a0f819bc733272522738a439d',
    text: '''
case book-detective-05-47
title The Forgotten Gold Coin in the Field
setting farm
area A House
area B Pond
area C Field
area D Yard
area E Orchard
area F Barn
kind t block table
kind c sit chair
kind j sit raft
kind o block cow
kind i block log pile
kind g block pig
kind x block apple tree
kind z block hedge
grid Farm 7 7
Ex. E.. B.. Bj1 B.. B.. A..
E.. E.. E.. Bj1 B.. B.. A..
Ez3 Ez3 E.. Di2 B.. B.. A..
Co. E.. E.. Di2 Fo. B.. A..
C.. C.. C.. Di2 F.. F.. A..
C.. Dg. D.. D.. D.. D.. Ac.
C.. D.. D.. D.. A.. A.. At.
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Vera f
clue A only beside j
clue B is beside z
clue C offset A 1 *
clue C is line row i
clue D dir E 1 1
clue D is not in D
clue E is col 1
clue F is in D
clue F is areacorner
extra A is line col o
extra B is line col z
extra B is not border
extra C is line row z
extra D is line row g
extra E is in C
extra F is line row t
solution A=1:2:5 B=1:4:2 C=1:3:3 D=1:6:7 E=1:5:1 F=1:7:4 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 47,
    id: 'book-detective-05-48',
    tier: 'normal',
    size: '7x7',
    sha256: '8e928fc812b6b7e7acae1ec5b1483bd03da55fa8c36b6f24640c6edd1e1cccec',
    text: '''
case book-detective-05-48
title The Forgotten Diamond Ring in the Barn
setting farm
area A Field
area B House
area C Barn
area D Yard
area E Pond
area F Orchard
kind z block hedge
kind s sit sofa
kind t block table
kind c sit chair
kind g block pig
kind n sit wagon
kind j sit raft
kind x block apple tree
grid Farm 7 7
E.. A.. A.. Az1 A.. Fx. F..
E.. E.. Cg. Az1 B.. B.. B..
E.. Ej4 C.. C.. B.. Bc. B..
E.. Ej4 D.. B.. B.. Bt. B..
E.. E.. Dn3 Dn3 Bs2 Bs2 B..
E.. D.. D.. D.. D.. B.. B..
Dg. D.. D.. D.. Bc. B.. B..
open Farm 1 3 S door
open Farm 3 3 S door
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Vlad m
clue A dir F -1 0
clue A is line row c
clue B only beside z
clue C is col 4
clue D is front door
clue E is col 2
clue E is line row n
clue F is in E
extra A is in B
extra C is areacorner
extra C is line col n
extra D is not border
extra F is line col g
solution A=1:3:7 B=1:1:5 C=1:7:4 D=1:4:3 E=1:5:2 F=1:6:1 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 48,
    id: 'book-detective-05-49',
    tier: 'normal',
    size: '7x7',
    sha256: 'c3c17b7197275b4d8f599ba605ccd9d969bb499ef16991287af882108229afda',
    text: '''
case book-detective-05-49
title The Forgotten Key in the Field
setting farm
area A Orchard
area B House
area C Barn
area D Pond
area E Yard
area F Field
kind x block apple tree
kind z block hedge
kind q sit corner bench
kind c sit chair
kind o block cow
kind k block rock
kind g block pig
kind n sit wagon
grid Farm 7 7
F.. F.. Fn3 Fn3 F.. D.. D..
B.. B.. B.. D.. Dk. D.. Dk.
B.. Bq2 B.. Bc. B.. B.. B..
Ax. Bq2 Bq2 B.. Eg. E.. E..
A.. A.. A.. A.. E.. E.. Co.
Az1 Az1 A.. A.. A.. A.. C..
Az1 A.. A.. A.. A.. A.. C..
open Farm 5 2 N door
open Farm 6 6 E door
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Val m
clue A is line row n
clue B only on q
clue C dir E 0 -1
clue C is front door
clue D alone
clue E dir F 0 1
clue F is in E
clue F with E
extra A is areacorner
extra A is in F
extra B is line col z
extra C is in A
extra D is beside k
extra D is row 2
extra E is col 7
extra E is line row q
extra F is beside g
solution A=1:1:1 B=1:3:2 C=1:6:6 D=1:2:4 E=1:4:7 F=1:5:5 V=1:7:3
''',
  ),
  FrozenBookCase(
    number: 49,
    id: 'book-detective-05-50',
    tier: 'hard',
    size: '7x7',
    sha256: 'b7dd25925e883b6f2971ea9ffb64926f28299062b7086344c8b53831d13d36e8',
    text: '''
case book-detective-05-50
title The Forgotten Piggy Bank in the Orchard
setting farm
area A Field
area B House
area C Barn
area D Yard
area E Orchard
area F Pond
kind a sit tractor
kind h sit hay bale
kind b sit bed
kind u block trough
kind z block hedge
kind x block apple tree
kind e block duck
seat a
grid Farm 7 7
B.. Bb2 B.. Cu4 C.. C.. C..
B.. Bb2 B.. Cu4 C.. C.. C..
A.. A.. Ah. F.. F.. Cu3 Cu3
A.. A.. A.. F.. F.. F.. C..
Aa1 Aa1 A.. Fe. F.. Fe. F..
E.. E.. A.. D.. Dz5 Dz5 F..
E.. E.. E.. Ex. Ex. D.. D..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Vicky f
clue A is in D|F
clue B dir E -1 1
clue B is corner
clue C dir A -1 0
clue C is col 2
clue D is beside h
clue E others m 0
clue E is not in B
clue F alone
clue F is beside e
extra A only beside z
extra B is line col u
extra C is in A|C
extra E is in E
extra F is line row a
solution A=1:6:4 B=1:1:7 C=1:3:2 D=1:4:3 E=1:7:1 F=1:5:5 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 50,
    id: 'book-detective-05-45',
    tier: 'easy',
    size: '6x6',
    sha256: '46404c4e7b97398d1906596d2c078f7eb588296bc1a503f0e86c3409bc231074',
    text: '''
case book-detective-05-45
title The Forgotten Pocket Watch in the Orchard
setting farm
area A Orchard
area B Pond
area C Field
area D Yard
area E House
kind x block apple tree
kind d sit boat
kind f block fence
kind a sit tractor
kind n sit wagon
kind c sit chair
seat a
grid Farm 6 6
A.. A.. Ax. A.. D.. D..
A.. A.. A.. Ax. Dn4 Dn4
C.. C.. C.. Ec. D.. D..
C.. C.. Ca3 E.. C.. D..
B.. B.. Ca3 Cf2 Cf2 Cf2
Bd1 Bd1 C.. C.. C.. C..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Vicky f
clue A is beside d
clue B is on n
clue B is col 5
clue C is on c
clue D is beside f
clue E is beside x
extra D is row 6
extra E is row 1
solution A=1:5:1 B=1:2:5 C=1:3:4 D=1:6:6 E=1:1:2 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 51,
    id: 'book-detective-06-51',
    tier: 'easy',
    size: '6x6',
    sha256: 'ab73552337a3186bd5ff6b91d79efde0654d12e71643e631209ea36e3941a0e3',
    text: '''
case book-detective-06-51
title The Old Ruby in the Canteen
setting school
area A Yard
area B Gym
area C Classroom
area D Canteen
area E Library
kind h block hedge
kind m sit mat
kind s block ball basket
kind k block blackboard
kind l block long table
kind c sit chair
kind o block bookcase
grid School 6 6
Dl3 Dl3 C.. Ck2 E.. E..
D.. Dc. C.. Ck2 E.. Eo4
C.. C.. C.. C.. C.. Eo4
A.. A.. B.. Bm. B.. B..
Ah1 B.. B.. B.. Bm. B..
Ah1 B.. B.. B.. B.. Bs.
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Vera f
clue A is col 2
clue B is on m
clue C is beside m
clue D is col 5
clue D is in C
clue E is col 1
extra A is in B
extra C is beside s
solution A=1:6:2 B=1:4:4 C=1:5:6 D=1:3:5 E=1:2:1 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 52,
    id: 'book-detective-06-53',
    tier: 'easy',
    size: '6x6',
    sha256: 'dd1269648f82ec0fc58df678376a5c03c8e176afded110b1875370ab9cda60b9',
    text: '''
case book-detective-06-53
title The Old Necklace in the Library
setting school
area A Hall
area B Library
area C Classroom
area D Yard
area E Canteen
kind c sit chair
kind q block bookshelf
kind d block desk
kind v block volleyball net
kind x block serving counter
grid School 6 6
Dv1 Dv1 Dv1 D.. D.. D..
D.. D.. D.. B.. Bq. Bq.
Cc. C.. B.. B.. E.. E..
Cd. C.. C.. Ex2 Ex2 E..
C.. C.. A.. A.. A.. E..
A.. A.. Ac. Ac. E.. E..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Vanda f
clue A is row 3
clue A is beside d
clue B is in D
clue C is on c
clue D is beside q
clue E is beside x
extra B is row 1
extra C is in A
solution A=1:3:1 B=1:1:5 C=1:6:3 D=1:2:4 E=1:4:6 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 53,
    id: 'book-detective-06-52',
    tier: 'easy',
    size: '6x6',
    sha256: '23111c3f90b66128bbe91abf4a4c083d9cadfb3458a851599a927adb20e16a94',
    text: '''
case book-detective-06-52
title The Old Wallet in the Gym
setting school
area A Canteen
area B Library
area C Gym
area D Yard
area E Hall
kind t block table
kind c sit chair
kind o block bookcase
kind m sit mat
kind i block bin
kind a block clothes rack
grid School 6 6
A.. At. Ac. C.. C.. C..
Bo1 Bo1 B.. B.. Bc. Cm.
B.. B.. B.. B.. B.. B..
B.. E.. E.. E.. E.. E..
E.. Ea2 E.. Ea3 D.. D..
E.. Ea2 E.. Ea3 D.. Di.
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
silent V Vera f
clue A is beside a
clue A is col 1
clue B is beside c
clue C is in E
clue C is col 2
clue D is beside m
clue E is row 5
clue E is in D
solution A=1:6:1 B=1:2:4 C=1:4:2 D=1:1:6 E=1:5:5 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 54,
    id: 'book-detective-06-55',
    tier: 'normal',
    size: '6x6',
    sha256: 'f8724647f59c9f72d2b5f7c934915658a9a7bf5e7962e007094d37f8993caaf4',
    text: '''
case book-detective-06-55
title The Old Pocket Watch in the Canteen
setting school
area A Yard
area B Canteen
area C Library
area D Gym
area E Hall
kind v block volleyball net
kind x block serving counter
kind q block bookshelf
kind m sit mat
kind b sit long bench
grid School 6 6
D.. C.. Cq. C.. C.. C..
Dm. A.. Cq. C.. B.. B..
A.. A.. C.. C.. B.. Bx2
A.. Av1 Av1 Av1 B.. Bx2
A.. A.. E.. Eb3 Eb3 Eb3
E.. E.. E.. E.. E.. E..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Victor m
clue A is in C
clue B is line col q
clue C dir B 1 0
clue C is col 6
clue D only beside q
clue E is row 3
extra A is row 1
extra B is not border
extra C is in E
extra D is line col b
extra E is in A
solution A=1:1:5 B=1:5:3 C=1:6:6 D=1:2:4 E=1:3:2 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 55,
    id: 'book-detective-06-56',
    tier: 'normal',
    size: '6x6',
    sha256: 'e49facf9106b3fb3c25d5167ca2fc00aae7e41addb4fe6b50d36edb9866d3b50',
    text: '''
case book-detective-06-56
title The Old Painting in the Classroom
setting school
area A Library
area B Gym
area C Canteen
area D Classroom
area E Yard
kind q block bookshelf
kind o block bookcase
kind m sit mat
kind l block long table
kind c sit chair
kind d block desk
kind e block tree
grid School 6 6
C.. C.. C.. C.. Ao1 Aq.
C.. C.. C.. A.. Ao1 A..
Cc. Cl2 Cl2 A.. A.. A..
Dc. Dd. B.. A.. A.. A..
B.. B.. B.. B.. B.. Bm.
B.. Ee. E.. Bm. B.. B..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vlad m
clue A is in A
clue B offset D * -3
clue B with C
clue C is beside l
clue C is line col d
clue D only on m
clue E is line col q
clue E is areacorner
extra A is beside o
extra A is not border
extra B is line col c
extra E is line col m
solution A=1:3:5 B=1:1:1 C=1:2:2 D=1:6:4 E=1:4:6 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 56,
    id: 'book-detective-06-57',
    tier: 'normal',
    size: '7x7',
    sha256: 'b3c4c8514e75ef17bf97a242247dcff8562376975b4a75587b43db7b7ca691e2',
    text: '''
case book-detective-06-57
title The Old Gold Coin in the Gym
setting school
area A Yard
area B Gym
area C Library
area D Canteen
area E Hall
area F Classroom
kind v block volleyball net
kind e block tree
kind q block bookshelf
kind t block table
kind c sit chair
kind a block clothes rack
kind k block blackboard
grid School 7 7
Bv2 B.. A.. A.. A.. A.. A..
Bv2 B.. Av1 Av1 Av1 A.. A..
Bv2 B.. B.. A.. A.. A.. Ae.
B.. B.. F.. F.. A.. A.. A..
F.. Fk4 Fk4 F.. A.. C.. C..
F.. E.. E.. Ea3 Cq. C.. C..
E.. E.. E.. Ea3 Dt. Dc. D..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eli m
person F Finn m
silent V Vicky f
clue A is row 4
clue B with A
clue C only beside t
clue D only beside e
clue E is col 2
clue F with E
extra A is in F
extra B is line row a
extra B is line col v
extra D is col 7
extra E only beside v
extra F is line col k
extra F is line row v
solution A=1:4:4 B=1:6:1 C=1:7:6 D=1:2:7 E=1:1:2 F=1:3:3 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 57,
    id: 'book-detective-06-58',
    tier: 'normal',
    size: '7x7',
    sha256: '9014b34582a7a2d21bcedc6f13cb9434373db92766c6a4ad3ef21f2651a294b7',
    text: '''
case book-detective-06-58
title The Old Diamond Ring in the Library
setting school
area A Library
area B Classroom
area C Hall
area D Gym
area E Canteen
area F Yard
kind q block bookshelf
kind j block corner desk
kind c sit chair
kind t block table
kind m sit mat
kind x block serving counter
kind i block bin
kind e block tree
grid School 7 7
F.. F.. F.. B.. B.. Bj1 Bj1
Fi. F.. B.. B.. B.. Bj1 Bc.
F.. F.. F.. B.. B.. Dm. D..
Fi. F.. C.. Cc. Ct. D.. D..
Fe. Cc. Ct. Ex2 E.. D.. D..
C.. C.. C.. Ex2 E.. D.. D..
Aq. A.. E.. E.. D.. D.. Dm.
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eli m
person F Faye f
silent V Vince m
clue A is in C
clue B dir D 0 -1
clue C is row 1
clue D is beside t
clue D is line row e
clue E is beside m
clue F is beside x
clue F is border
extra A is line col t
extra B is beside i
extra B is line col i
extra C is in B
extra E is col 6
solution A=1:6:3 B=1:3:1 C=1:1:5 D=1:5:2 E=1:4:6 F=1:7:4 V=1:2:7
''',
  ),
  FrozenBookCase(
    number: 58,
    id: 'book-detective-06-59',
    tier: 'hard',
    size: '7x7',
    sha256: '3e54b945f0efcb83f1d484da7742513b9969003b7cefab235183c713b435e712',
    text: '''
case book-detective-06-59
title The Old Key in the Yard
setting school
area A Canteen
area B Library
area C Gym
area D Hall
area E Yard
area F Classroom
kind l block long table
kind c sit chair
kind o block bookcase
kind m sit mat
kind e block tree
kind w block flower bed
kind j block corner desk
grid School 7 7
Ew4 Ew4 C.. C.. C.. F.. F..
Do3 Ew4 E.. C.. Cm. Fj5 Fj5
Do3 E.. Ee. Ee. Cm. Fj5 F..
D.. E.. E.. E.. F.. Fc. F..
D.. E.. E.. B.. Bo2 F.. F..
E.. E.. E.. B.. Bo2 Al1 Al1
E.. E.. E.. A.. A.. A.. Ac.
person A Anna f scarf
person B Bea f hat
person C Carl m scarf
person D Dan m hat
person E Eli m
person F Faye f scarf
silent V Vicky f
clue A dir D 1 1
clue B is not beside c
clue C is in B|D
clue D is col 6
clue D is line row o
clue E is in A|D
clue F is on m
extra A is in A|B
extra A is in A|C
extra B is in D|E
extra B is in C|E
extra C is in B
extra E is line row c
extra E is line col o
solution A=1:7:7 B=1:3:2 C=1:6:4 D=1:5:6 E=1:4:1 F=1:2:5 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 59,
    id: 'book-detective-06-60',
    tier: 'hard',
    size: '7x7',
    sha256: 'cd18698d84c1e5bc3bb50f257cebc3e80e9cc525d01dadcabd8fd711bcfb7f3a',
    text: '''
case book-detective-06-60
title The Old Piggy Bank in the Canteen
setting school
area A Yard
area B Gym
area C Library
area D Classroom
area E Hall
area F Canteen
kind e block tree
kind b sit long bench
kind v block volleyball net
kind s block ball basket
kind q block bookshelf
kind d block desk
kind c sit chair
kind x block serving counter
grid School 7 7
D.. D.. C.. Cq. C.. E.. E..
D.. D.. A.. A.. B.. B.. Eq.
Dc. D.. A.. Ab1 A.. Bs. B..
Dd. D.. Ae. Ab1 A.. A.. B..
F.. F.. A.. Ab1 A.. B.. Bv2
F.. F.. A.. A.. A.. B.. Bv2
Fx3 Fx3 A.. Ae. A.. B.. Bv2
person A Adam m
person B Bea f hat
person C Cora f hat,scarf
person D Dan m hat
person E Eva f glasses,scarf
person F Finn m
silent V Vlad m
clue A dir F 0 -1
clue A is in A|E
clue B others m 1
clue C is not beside b
clue D dir C 1 -1
clue E is beside v
clue E is row 6
clue F is line row x
clue * group scarf not border
clue * count 1 on c
extra A is in A|F
extra B is in A|D
extra B is in D|E
extra C is line row q
extra C is not border
extra D is line row s
extra D is in D
extra F is in A
solution A=1:5:4 B=1:1:2 C=1:2:3 D=1:3:1 E=1:6:6 F=1:7:5 V=1:4:7
''',
  ),
  FrozenBookCase(
    number: 60,
    id: 'book-detective-06-54',
    tier: 'easy',
    size: '6x6',
    sha256: 'd6f87b06ec5ae32b351ce9ed53464184f274562c9d85dc309585a7330a91477b',
    text: '''
case book-detective-06-54
title The Old Crown in the Library
setting school
area A Canteen
area B Library
area C Classroom
area D Hall
area E Gym
kind l block long table
kind c sit chair
kind q block bookshelf
kind j block corner desk
kind m sit mat
kind s block ball basket
grid School 6 6
C.. Em. Es. E.. E.. E..
C.. C.. E.. Es. E.. E..
C.. C.. E.. E.. E.. Em.
C.. C.. E.. E.. Al1 Al1
D.. Cc. Cj2 B.. A.. Ac.
Dq. Cj2 Cj2 Bq. A.. A..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Val m
clue A is beside s
clue A is row 3
clue B is in A
clue C is in E
clue D is on c
clue E is beside m
extra B is row 6
extra C is col 3
solution A=1:3:4 B=1:6:5 C=1:4:3 D=1:5:2 E=1:2:6 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 61,
    id: 'book-detective-07-61',
    tier: 'easy',
    size: '6x6',
    sha256: 'a8b20530c4d11cde5e941e84f3b1498f2fecb33c6f5c426755c7c4c8404e0645',
    text: '''
case book-detective-07-61
title The Little Ruby in the Sleeper
setting train
area A Sleeper
area B First Class
area C Engine
area D Luggage Car
area E Second Class
kind x sit bunk berth
kind c sit seat
kind h block clothes rack
kind i block control desk
kind z block luggage rack
kind n sit mail sacks
kind y sit seat pair table
grid Train 6 6
E.. B.. B.. B.. Ci. C..
Ey4 Ey4 E.. Bh2 Bh2 B..
E.. Ec. Ez. E.. Bc. B..
E.. E.. E.. E.. B.. D..
Ax1 A.. E.. Dz. D.. D..
Ax1 A.. D.. D.. Dn3 Dn3
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vera f
clue A is beside c
clue B is in A
clue B is corner
clue C is beside n
clue D is col 4
clue D is beside z
clue E is on y
extra A is row 4
extra C is row 5
solution A=1:4:5 B=1:6:1 C=1:5:6 D=1:3:4 E=1:2:2 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 62,
    id: 'book-detective-07-62',
    tier: 'easy',
    size: '6x6',
    sha256: 'b1ebaf64e5efb5e31e852b903a0b6c8d5d3ce9f2d93676478e240a67e234a9cd',
    text: '''
case book-detective-07-62
title The Little Wallet in the Engine
setting train
area A Dining Car
area B Engine
area C First Class
area D Luggage Car
area E Sleeper
kind g block long table
kind f block serving trolley
kind i block control desk
kind y sit seat pair table
kind l block suitcase
kind z block luggage rack
kind x sit bunk berth
grid Train 6 6
D.. D.. B.. Bi. B.. Bi.
D.. D.. D.. B.. B.. B..
D.. Dl. Dz. Dl. D.. Dz.
Cy2 C.. A.. A.. A.. Af.
Cy2 E.. Ex3 Ag1 Ag1 A..
C.. E.. Ex3 A.. A.. A..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Val m
clue A is beside i
clue A is col 5
clue B is in A
clue B is col 6
clue C is beside g
clue D is beside l
clue E is row 5
clue E is beside x
extra C is row 4
extra D is row 3
solution A=1:1:5 B=1:6:6 C=1:4:4 D=1:3:1 E=1:5:2 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 63,
    id: 'book-detective-07-63',
    tier: 'easy',
    size: '6x6',
    sha256: '5a2e5d930bf29b7394b084539deb7c87ee08ba43fc6b3aae21fae22a853140c6',
    text: '''
case book-detective-07-63
title The Little Necklace in the Luggage Car
setting train
area A Luggage Car
area B Second Class
area C Sleeper
area D Engine
area E Dining Car
kind l block suitcase
kind c sit seat
kind x sit bunk berth
kind i block control desk
kind q block control console
kind t block table
kind y sit seat pair table
grid Train 6 6
C.. C.. Cx1 A.. Al. A..
C.. C.. Cx1 A.. Al. A..
Bc. C.. C.. E.. E.. E..
B.. D.. Di. E.. Et. Ey3
B.. D.. D.. E.. E.. Ey3
D.. D.. Dq2 Dq2 E.. E..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Vanda f
clue A is in A
clue B is beside y
clue B is col 6
clue C is on x
clue C is row 2
clue D is row 4
clue E is beside q
extra A is col 4
solution A=1:1:4 B=1:3:6 C=1:2:3 D=1:4:1 E=1:6:2 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 64,
    id: 'book-detective-07-64',
    tier: 'easy',
    size: '6x6',
    sha256: '2ff5bbe3dcd27f526a88a92b496706a38bd5ad11f75d66237508ab7c2a34c3dd',
    text: '''
case book-detective-07-64
title The Little Crown in the Luggage Car
setting train
area A Second Class
area B Luggage Car
area C Engine
area D Dining Car
area E Sleeper
kind c sit seat
kind y sit seat pair table
kind z block luggage rack
kind i block control desk
kind t block table
kind g block long table
kind x sit bunk berth
grid Train 6 6
D.. E.. E.. A.. A.. Ay1
D.. E.. E.. Ez. Ac. Ay1
D.. Ex3 Ex3 E.. E.. A..
D.. Dg2 E.. E.. E.. A..
D.. Dg2 Dt. Bz. C.. A..
D.. D.. B.. B.. Ci. C..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vera f
clue A is beside z
clue B is in D
clue B is row 3
clue C is in E
clue D is beside g
clue E is beside y
extra A is beside x
extra C is row 4
extra E is col 5
solution A=1:2:3 B=1:3:1 C=1:4:4 D=1:6:2 E=1:1:5 V=1:5:6
''',
  ),
  FrozenBookCase(
    number: 65,
    id: 'book-detective-07-65',
    tier: 'normal',
    size: '6x6',
    sha256: '6d9777af50aebeb49678faaec69eef17e7e155f4111935bc8c5bca6571a50a7a',
    text: '''
case book-detective-07-65
title The Little Pocket Watch in the Sleeper
setting train
area A Luggage Car
area B First Class
area C Sleeper
area D Second Class
area E Engine
kind z block luggage rack
kind a block trunk stack
kind y sit seat pair table
kind l block suitcase
kind x sit bunk berth
kind c sit seat
kind i block control desk
grid Train 6 6
By2 By2 B.. B.. B.. B..
Dc. B.. B.. B.. Az. A..
D.. D.. B.. Ei. E.. A..
D.. D.. Bl. Cz. A.. Aa1
C.. C.. C.. C.. A.. Aa1
C.. Cx3 Cx3 C.. A.. A..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Val m
clue A dir D -1 1
clue A is line col y
clue B is line col x
clue C is beside a
clue C is col 5
clue D dir B -1 0
clue E is in C
extra A is line row z
extra B is col 3
extra B is not border
extra D is border
extra D is in D
extra E is line col z
solution A=1:2:2 B=1:5:3 C=1:4:5 D=1:3:1 E=1:6:4 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 66,
    id: 'book-detective-07-66',
    tier: 'normal',
    size: '6x6',
    sha256: 'c09e91b8f8cbb67d0ba4e4fd80e7f6cfec170921d91cddcc081432bdb12674fc',
    text: '''
case book-detective-07-66
title The Little Painting in the Dining Car
setting train
area A Sleeper
area B First Class
area C Dining Car
area D Luggage Car
area E Engine
kind x sit bunk berth
kind c sit seat
kind h block clothes rack
kind r block dining table
kind y sit seat pair table
kind l block suitcase
kind i block control desk
grid Train 6 6
Dl. D.. Bh2 B.. B.. A..
E.. D.. Bh2 B.. Bc. Ax1
E.. E.. B.. B.. B.. Ax1
E.. E.. C.. C.. A.. A..
E.. Ei. C.. C.. C.. A..
Ei. C.. C.. Cr. Cy3 Cy3
person A Anna f
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Viola f
clue A is col 1
clue B dir D 0 1
clue B is on c
clue C is line row i
clue D alone
clue E with A
clue E is not beside i
extra C is line col y
extra D only beside r
extra E is line col i
solution A=1:4:1 B=1:2:5 C=1:5:6 D=1:6:3 E=1:3:2 V=1:1:4
''',
  ),
  FrozenBookCase(
    number: 67,
    id: 'book-detective-07-67',
    tier: 'normal',
    size: '7x7',
    sha256: 'fb4c48284e360bf8b5c5060f5c3ff591e3d564be40ebf772fe709adaebf2ae91',
    text: '''
case book-detective-07-67
title The Little Gold Coin in the Second Class
setting train
area A Dining Car
area B Luggage Car
area C Sleeper
area D First Class
area E Second Class
area F Engine
kind g block long table
kind l block suitcase
kind x sit bunk berth
kind z block luggage rack
kind y sit seat pair table
kind c sit seat
kind i block control desk
grid Train 7 7
Fi. F.. C.. C.. C.. C.. C..
F.. C.. Cx2 C.. Cz. C.. E..
F.. D.. Cx2 C.. C.. E.. Ey4
D.. D.. Ag1 Ag1 A.. E.. Ey4
D.. Dy3 A.. A.. E.. E.. Ec.
D.. Dy3 A.. A.. E.. E.. B..
D.. D.. B.. B.. B.. Bl. Bl.
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Finn m
silent V Vanda f
clue A with F
clue B offset A -2 *
clue B alone
clue C is row 3
clue C is in F
clue D is line col x
clue E only beside l
clue F is line col z
extra A is col 6
extra A is line row y
extra B is line col g
extra D is border
extra F is in E
solution A=1:4:6 B=1:2:4 C=1:3:1 D=1:7:3 E=1:6:7 F=1:5:5 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 68,
    id: 'book-detective-07-68',
    tier: 'normal',
    size: '7x7',
    sha256: '74f0604393bf62cd6937bc1bd3522e80f41f545b83e2c1e2c1572bf11607165f',
    text: '''
case book-detective-07-68
title The Little Diamond Ring in the Second Class
setting train
area A Sleeper
area B Second Class
area C Dining Car
area D Engine
area E First Class
area F Luggage Car
kind x sit bunk berth
kind z block luggage rack
kind y sit seat pair table
kind c sit seat
kind g block long table
kind i block control desk
kind t block table
grid Train 7 7
E.. E.. D.. D.. D.. D.. D..
Et. Ey4 D.. Di. By2 Bc. Di.
E.. Ey4 Fz. B.. By2 B.. B..
E.. E.. F.. C.. C.. B.. B..
F.. F.. Fz. A.. C.. B.. Bz.
Ax1 A.. A.. A.. Cg3 B.. B..
Ax1 Az. A.. A.. Cg3 B.. B..
open Train 4 7 E window
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Vicky f
clue A only beside i
clue B dir F 1 -1
clue B is row 6
clue C is front window
clue D is line col y
clue E is in B
clue F is row 2
clue F is in E
extra A is border
extra B is in A
extra D is in C
extra E is beside y
solution A=1:1:4 B=1:6:1 C=1:4:7 D=1:5:5 E=1:3:6 F=1:2:2 V=1:7:3
''',
  ),
  FrozenBookCase(
    number: 69,
    id: 'book-detective-07-69',
    tier: 'hard',
    size: '7x7',
    sha256: '20c9b73958e12e6ea9f5ae8b3974a56d7716be82198ed68d0b1a3eb851549385',
    text: '''
case book-detective-07-69
title The Little Key in the Dining Car
setting train
area A Dining Car
area B Luggage Car
area C Second Class
area D First Class
area E Engine
area F Sleeper
kind g block long table
kind f block serving trolley
kind z block luggage rack
kind c sit seat
kind y sit seat pair table
kind i block control desk
kind x sit bunk berth
grid Train 7 7
C.. C.. Fx4 F.. B.. B.. B..
C.. C.. Fx4 F.. Af. Bz. B..
C.. Cc. F.. A.. A.. A.. Ei.
C.. Cc. F.. Ag1 Ag1 A.. E..
Dy3 C.. F.. A.. A.. A.. E..
Dy3 D.. D.. A.. A.. A.. E..
D.. D.. D.. D.. Ag2 Ag2 E..
person A Anna f
person B Bea f hat,glasses
person C Carl m glasses,scarf
person D Dan m glasses
person E Eli m hat,glasses,scarf
person F Faye f hat,glasses
silent V Viola f
clue A is in D|E
clue B is line row c
clue C is line col f
clue D is border
clue E is in D
clue F dir A -1 -1
clue F only beside z
clue * group scarf not border
clue * count 1 on c
extra A is line col i
extra A is line row g
extra B is row 3
extra B is in A|F
extra C is line row y
extra D is line col y
extra D is in C
extra E is line col x
solution A=1:7:7 B=1:3:4 C=1:5:5 D=1:2:1 E=1:6:3 F=1:1:6 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 70,
    id: 'book-detective-07-70',
    tier: 'hard',
    size: '8x8',
    sha256: '01fb9e0d3a965b640371c2e67caa721630b78e34692b1630c01a3903c3106a31',
    text: '''
case book-detective-07-70
title The Little Piggy Bank in the Engine
setting train
area A Engine
area B Second Class
area C First Class
area D Sleeper
area E Dining Car
area F Luggage Car
kind i block control desk
kind q block control console
kind p sit driver seat
kind y sit seat pair table
kind c sit seat
kind x sit bunk berth
kind l block suitcase
kind r block dining table
grid Train 8 8
D.. Dx3 D.. E.. Er. E.. Ey4 E..
D.. Dx3 Dl. E.. E.. E.. Ey4 E..
D.. D.. D.. B.. E.. E.. B.. B..
C.. C.. D.. B.. B.. B.. B.. B..
C.. C.. C.. B.. Bc. A.. B.. B..
C.. Cc. Cc. C.. Ai. A.. By2 By2
Fl. F.. F.. A.. A.. A.. Aq1 B..
F.. F.. F.. A.. Ap. A.. Aq1 A..
person A Anna f hat,glasses,scarf
person B Ben m
person C Carl m glasses
person D Dana f scarf
person E Eli m hat
person F Finn m
person G Gina f hat
silent V Vicky f
clue A is on x
clue B is line col c
clue C others hat 2
clue C is col 4
clue D offset F * -1
clue D only beside q
clue D is not border
clue E is on c
clue F is line row l
clue G is in B|D
extra B is in F
extra B is border
extra C is in A|B
extra F is in C|E
extra G is line row c
solution A=1:1:2 B=1:8:3 C=1:4:4 D=1:7:6 E=1:5:5 F=1:2:7 G=1:6:8 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 71,
    id: 'book-detective-08-71',
    tier: 'easy',
    size: '6x6',
    sha256: '56e44729d4905e08e77c4de766d136735a68caa935d6a2e6c1ec929ae8714150',
    text: '''
case book-detective-08-71
title The Tiny Ruby in the Galley
setting ship
area A Hold
area B Cabin
area C Bow
area D Galley
area E Deck
kind k block crate
kind b sit bed
kind c sit chair
kind y sit deckchair
kind i block kitchen worktop
kind l block barrel
grid Ship 6 6
E.. E.. D.. D.. B.. B..
E.. E.. Dc. D.. B.. B..
El. E.. D.. Di2 Bc. Bb1
C.. E.. El. Di2 B.. Bb1
Cy. D.. D.. D.. B.. B..
C.. A.. A.. A.. Ak. A..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vicky f
clue A is in D
clue A is row 1
clue B is in A
clue C is beside c
clue C is row 3
clue D is in C
clue E is row 5
clue E is beside i
extra D is beside y
solution A=1:1:3 B=1:6:2 C=1:3:6 D=1:4:1 E=1:5:4 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 72,
    id: 'book-detective-08-72',
    tier: 'easy',
    size: '6x6',
    sha256: '5ca4bf25fb0e96f501c913426f0a320f2b64ace3db01c1179f704a194729b113',
    text: '''
case book-detective-08-72
title The Tiny Wallet in the Hold
setting ship
area A Deck
area B Cabin
area C Bridge
area D Hold
area E Bow
kind n sit long bench
kind p sit rope coil
kind k block crate
kind b sit bed
kind x block ship wheel
kind l block barrel
grid Ship 6 6
C.. Bb2 Bb2 B.. B.. B..
Cx. C.. Ep. E.. B.. A..
C.. C.. A.. Ap. A.. A..
Ak. A.. A.. An1 An1 An1
D.. D.. D.. A.. A.. A..
Dl. D.. D.. Ap. A.. A..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vicky f
clue A is col 1
clue B is in D
clue B is col 2
clue C is beside b
clue D is in B
clue E is corner
extra A is beside x
extra D is col 5
extra E is col 6
solution A=1:3:1 B=1:5:2 C=1:1:4 D=1:2:5 E=1:6:6 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 73,
    id: 'book-detective-08-73',
    tier: 'easy',
    size: '6x6',
    sha256: '81d153f373599f19e951257683c567fca622ec1576b54e46935eb560919c0bf7',
    text: '''
case book-detective-08-73
title The Tiny Necklace in the Bow
setting ship
area A Galley
area B Deck
area C Hold
area D Bow
area E Bridge
kind i block kitchen worktop
kind y sit deckchair
kind k block crate
kind p sit rope coil
kind x block ship wheel
kind t block table
kind c sit chair
grid Ship 6 6
A.. A.. Ai1 C.. C.. Ck.
D.. A.. Ai1 A.. Ck. C..
D.. Dp. A.. E.. By. B..
D.. D.. Ec. E.. E.. E..
Dp. E.. Et. E.. Ex. E..
D.. E.. Ex. E.. E.. E..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
silent V Viola f
clue A is beside i
clue B is beside k
clue C is corner
clue D is row 4
clue D is beside x
clue E is in C
extra C is row 6
extra E is row 1
solution A=1:3:3 B=1:2:6 C=1:6:1 D=1:4:5 E=1:1:4 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 74,
    id: 'book-detective-08-75',
    tier: 'normal',
    size: '7x7',
    sha256: '4c64a6bfdba08c10783e0eb0b1fc2268014eb836bb2506bf529666e675c80895',
    text: '''
case book-detective-08-75
title The Tiny Pocket Watch in the Deck
setting ship
area A Bridge
area B Galley
area C Bow
area D Deck
area E Hold
area F Cabin
kind x block ship wheel
kind e block corner counter
kind l block barrel
kind a block anchor winch
kind j block cargo pallet
kind b sit bed
kind t block table
kind c sit chair
grid Ship 7 7
F.. F.. F.. F.. F.. Fc. A..
Fb3 Fb3 B.. F.. F.. Ft. Ax.
B.. B.. Bl. B.. B.. B.. Ej2
B.. Be1 Be1 B.. B.. E.. Ej2
Bl. B.. Be1 B.. B.. E.. E..
Da. D.. D.. D.. E.. El. El.
Ca. C.. D.. E.. E.. E.. E..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
person F Finn m
silent V Vera f
clue A offset C * 1
clue A is line row j
clue B is row 7
clue C is row 4
clue D is beside e
clue E offset D * 2
clue E is line row c
clue F alone
extra A is in B
extra B is line col l
extra B is in E
extra C is not border
extra D is line col b
extra D is line row l
extra E is in F
extra F is in D
extra F is line col e
solution A=1:3:6 B=1:7:7 C=1:4:5 D=1:5:2 E=1:1:4 F=1:6:3 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 75,
    id: 'book-detective-08-76',
    tier: 'normal',
    size: '7x7',
    sha256: '2ceeceb97b88e2671b1831562f799084cb0890bec5f0c15f7c441c8be2bd7148',
    text: '''
case book-detective-08-76
title The Tiny Painting in the Galley
setting ship
area A Cabin
area B Deck
area C Hold
area D Bridge
area E Galley
area F Bow
kind b sit bed
kind h sit corner bench
kind y sit deckchair
kind l block barrel
kind x block ship wheel
kind s block corner desk
kind c sit chair
kind i block kitchen worktop
kind n sit long bench
grid Ship 7 7
Ei4 Ei4 C.. C.. Cl. C.. B..
E.. E.. E.. B.. C.. C.. B..
F.. F.. B.. B.. B.. B.. B..
F.. F.. Bh2 B.. B.. By. B..
Fn5 F.. Bh2 Bh2 D.. Dx. D..
Fn5 Ds3 Ds3 Dc. D.. D.. D..
Fn5 D.. Ds3 Ab1 Ab1 A.. A..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Finn m
silent V Vicky f
clue A is not in B
clue B offset E * 3
clue B alone
clue C is line col n
clue D offset A -1 *
clue D is row 3
clue E is in A
clue F is beside l
extra A is line row y
extra B is in D
extra C is areacorner
extra D is in B
extra E only on b
extra F is line row l
solution A=1:4:2 B=1:6:7 C=1:2:1 D=1:3:5 E=1:7:4 F=1:1:6 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 76,
    id: 'book-detective-08-77',
    tier: 'normal',
    size: '7x7',
    sha256: '8fbc0e9ffff9fae850d3e099d01718fcf5d03c62e02d570641d645d16f2729ae',
    text: '''
case book-detective-08-77
title The Tiny Gold Coin in the Hold
setting ship
area A Deck
area B Bow
area C Bridge
area D Galley
area E Hold
area F Cabin
kind y sit deckchair
kind n sit long bench
kind x block ship wheel
kind i block kitchen worktop
kind t block table
kind c sit chair
kind l block barrel
kind b sit bed
grid Ship 7 7
F.. F.. Fb4 Fb4 F.. Dt. Dc.
Fb3 Fb3 F.. F.. F.. D.. D..
F.. F.. Fc. F.. Di2 D.. C..
F.. Fc. E.. El. Di2 D.. C..
F.. A.. E.. E.. D.. Cx. C..
Ay. A.. A.. Bn1 Bn1 Bn1 B..
A.. Ay. A.. B.. B.. B.. B..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Finn m
silent V Vera f
clue A is beside b
clue B is line col c
clue C is beside n
clue C is col 7
clue D with F
clue D is on c
clue E is line row b
clue F is row 2
extra A is col 1
extra B is line row x
extra B is line col b
extra D is areacorner
extra E is col 5
extra F is in F
extra F is line col n
solution A=1:3:1 B=1:5:3 C=1:6:7 D=1:4:2 E=1:1:5 F=1:2:4 V=1:7:6
''',
  ),
  FrozenBookCase(
    number: 77,
    id: 'book-detective-08-78',
    tier: 'hard',
    size: '7x7',
    sha256: '2040b6d6b72c138708f0df82ae759ecc182ed21a3897a11a028c8e75d0b49c05',
    text: '''
case book-detective-08-78
title The Tiny Diamond Ring in the Bow
setting ship
area A Bow
area B Deck
area C Hold
area D Bridge
area E Cabin
area F Galley
kind l block barrel
kind y sit deckchair
kind x block ship wheel
kind h sit corner bench
kind b sit bed
kind t block table
kind c sit chair
kind i block kitchen worktop
grid Ship 7 7
B.. B.. E.. Ec. E.. D.. Dx.
B.. B.. E.. Et. E.. D.. D..
By. C.. Eb2 Eb2 E.. D.. Dh1
F.. Cl. C.. E.. E.. Dh1 Dh1
Fi3 F.. C.. E.. A.. A.. D..
Fi3 F.. E.. E.. Al. D.. D..
F.. F.. E.. A.. A.. D.. D..
person A Anna f glasses
person B Bea f
person C Carl m hat,scarf
person D Dana f hat,glasses
person E Eva f scarf
person F Finn m glasses,scarf
silent V Viola f
clue A is on b
clue B is line col c
clue C is in B|F
clue D is in A|C
clue E is in C|F
clue E is line col y
clue F is line col h
clue * count 1 on h
clue * group glasses not border
extra B is line row l
extra C is line row x
extra D is in A
extra D is line col l
extra F is line row t
solution A=1:3:3 B=1:6:4 C=1:1:2 D=1:5:5 E=1:7:1 F=1:2:6 V=1:4:7
''',
  ),
  FrozenBookCase(
    number: 78,
    id: 'book-detective-08-79',
    tier: 'hard',
    size: '7x7',
    sha256: '8945ace91d89b53670926b6cdd298655260427c5da9a54cadb1b17692f358d78',
    text: '''
case book-detective-08-79
title The Tiny Key in the Bridge
setting ship
area A Hold
area B Cabin
area C Galley
area D Deck
area E Bridge
area F Bow
kind l block barrel
kind b sit bed
kind r sit rug
kind c sit chair
kind i block kitchen worktop
kind p sit rope coil
kind x block ship wheel
kind s block corner desk
kind y sit deckchair
grid Ship 7 7
Es3 Es3 B.. B.. B.. B.. B..
Es3 Ex. B.. B.. Bb1 Bb1 Br.
Ec. E.. B.. Bc. Al. A.. A..
E.. B.. B.. Br. Ci2 C.. C..
E.. E.. Dp. D.. Ci2 C.. C..
E.. E.. Dp. D.. D.. D.. D..
E.. Fy. F.. F.. D.. D.. D..
person A Anna f glasses
person B Ben m hat
person C Cora f hat,glasses
person D Dan m
person E Eli m hat
person F Faye f glasses,scarf
silent V Viola f
clue A is in C|D
clue A is line row y
clue B is beside c
clue C is row 4
clue D is line row i
clue E is in E
clue E is line col c
clue E with D
clue F is areacorner
extra A is line col b
extra B is col 4
extra C is in C|F
extra D is in E|F
extra F is line row c
solution A=1:7:5 B=1:2:4 C=1:4:6 D=1:5:2 E=1:6:1 F=1:3:7 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 79,
    id: 'book-detective-08-80',
    tier: 'hard',
    size: '8x8',
    sha256: '912d730fe18924cab73d588a18f156167c1fbf57bc6ab98eb6b2947acd930049',
    text: '''
case book-detective-08-80
title The Tiny Piggy Bank in the Cabin
setting ship
area A Cabin
area B Bow
area C Galley
area D Hold
area E Deck
area F Bridge
kind b sit bed
kind t block table
kind c sit chair
kind p sit rope coil
kind i block kitchen worktop
kind l block barrel
kind j block cargo pallet
kind x block ship wheel
grid Ship 8 8
Ab2 A.. Ab1 D.. D.. Dj4 Dj4 D..
Ab2 A.. Ab1 D.. D.. D.. D.. D..
A.. Ac. At. A.. A.. A.. Dl. B..
A.. A.. A.. A.. A.. A.. B.. Bp.
E.. E.. E.. E.. A.. A.. B.. B..
F.. E.. E.. E.. El. A.. A.. B..
F.. F.. El. C.. Ci3 Ci3 A.. A..
Fx. Cc. C.. C.. C.. C.. C.. A..
person A Adam m hat
person B Bea f scarf
person C Carl m hat,scarf
person D Dan m hat
person E Eva f
person F Faye f hat
person G Gus m
silent V Val m
clue A is in A|D
clue B only beside x
clue C is col 5
clue C only beside j
clue D is beside l
clue E is in A
clue F is in C|D
clue F others m 1
clue G offset A 1 *
extra A is in A|E
extra A is not border
extra D is in B|E
extra E is line col p
extra F is in D|E
extra G is in B
solution A=1:3:6 B=1:7:1 C=1:1:5 D=1:6:3 E=1:8:8 F=1:2:4 G=1:4:7 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 80,
    id: 'book-detective-08-74',
    tier: 'normal',
    size: '6x6',
    sha256: '4e9f332cdc90d4082e90f8c24de387094be986840beb38ed001229aa84965b52',
    text: '''
case book-detective-08-74
title The Tiny Crown in the Bridge
setting ship
area A Bow
area B Hold
area C Bridge
area D Cabin
area E Galley
kind a block anchor winch
kind k block crate
kind x block ship wheel
kind b sit bed
kind e block corner counter
grid Ship 6 6
C.. C.. Aa. Aa. A.. A..
C.. C.. Cx. A.. A.. B..
E.. E.. Bk. B.. B.. B..
E.. E.. Ee2 Bk. B.. B..
E.. E.. Ee2 Ee2 E.. E..
D.. D.. D.. D.. Db1 Db1
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
silent V Vince m
clue A is beside x
clue B is in C
clue C only beside e
clue D offset E * 3
clue E is not beside x
extra B is line row a
extra C is row 5
extra D is col 6
extra D is areacorner
extra E is line row b
extra E is line col a
solution A=1:2:2 B=1:1:1 C=1:5:5 D=1:4:6 E=1:6:3 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 81,
    id: 'book-detective-09-81',
    tier: 'easy',
    size: '6x6',
    sha256: 'bbe28b1a95ddd7567f98f7b7cab36875d043d47bacfb521330d8fbf71d3b0d53',
    text: '''
case book-detective-09-81
title The Curious Ruby in the Kitchen
setting camp
area A Lake
area B Woods
area C Fire Ring
area D Tents
area E Kitchen
kind x sit swim ring
kind y block pine tree
kind f block campfire
kind 0 sit camp chair
kind n sit tent
kind p sit picnic blanket
kind r block kitchen worktop
grid Camp 6 6
A.. A.. Ax. E.. E.. E..
C.. B.. A.. A.. Er2 E..
C.. By. A.. A.. Er2 E..
C.. C.. C.. Ax. Dp1 Dp1
C.. Cf. C0. D.. D.. D..
C.. C.. C0. D.. Dn. D..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vanda f
clue A is col 2
clue B is in E
clue B is row 2
clue C is on p
clue D is in D
clue E is row 1
clue E is corner
extra A is in C
extra D is col 4
solution A=1:6:2 B=1:2:6 C=1:4:5 D=1:5:4 E=1:1:1 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 82,
    id: 'book-detective-09-82',
    tier: 'easy',
    size: '6x6',
    sha256: '26831e95e4f86a8675f9bda49026d8ef0df4046fc961b1d845f45c806cea4153',
    text: '''
case book-detective-09-82
title The Curious Wallet in the Kitchen
setting camp
area A Fire Ring
area B Kitchen
area C Field
area D Woods
area E Tents
kind f block campfire
kind r block kitchen worktop
kind p sit picnic blanket
kind e block tree
kind n sit tent
grid Camp 6 6
D.. E.. En. E.. E.. E..
De. En. E.. E.. E.. E..
D.. D.. D.. E.. Ep3 Ep3
D.. De. D.. E.. E.. E..
Af. A.. B.. C.. Cp2 Cp2
B.. Br1 Br1 C.. C.. C..
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eva f
silent V Vanda f
clue A is beside e
clue A is col 2
clue B is beside n
clue C is in D
clue C is row 4
clue D is on p
clue D is col 5
clue E is col 4
clue E is in C
solution A=1:3:2 B=1:2:3 C=1:4:1 D=1:5:5 E=1:6:4 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 83,
    id: 'book-detective-09-83',
    tier: 'easy',
    size: '6x6',
    sha256: '81b126a0fd80ceac63b252f5e4159d2948975a910141f805261ee6aa36ab5a1e',
    text: '''
case book-detective-09-83
title The Curious Necklace in the Kitchen
setting camp
area A Lake
area B Kitchen
area C Field
area D Fire Ring
area E Tents
kind k block rock
kind r block kitchen worktop
kind c sit chair
kind z block hedge
kind f block campfire
kind n sit tent
grid Camp 6 6
A.. A.. D.. Df. Br1 B..
Ak. D.. D.. D.. Br1 B..
A.. B.. B.. Bc. B.. B..
Ak. C.. C.. C.. B.. E..
A.. C.. C.. Cz2 E.. E..
C.. C.. Cz2 Cz2 En. E..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Vera f
clue A is beside z
clue B is beside f
clue C is beside n
clue C is row 6
clue D is in E
clue E is in A
extra D is row 5
extra E is beside k
solution A=1:4:4 B=1:1:3 C=1:6:6 D=1:5:5 E=1:3:1 V=1:2:2
''',
  ),
  FrozenBookCase(
    number: 84,
    id: 'book-detective-09-84',
    tier: 'normal',
    size: '6x6',
    sha256: '1de6623788518d802107a432a94876c15565dd9ec9e8e42c9b2e2f9bc16a652b',
    text: '''
case book-detective-09-84
title The Curious Crown in the Field
setting camp
area A Field
area B Fire Ring
area C Woods
area D Tents
area E Lake
kind v block volleyball net
kind f block campfire
kind y block pine tree
kind n sit tent
kind s block reeds
grid Camp 6 6
C.. Cy. Bf. D.. D.. Dn.
C.. C.. B.. B.. E.. D..
A.. A.. B.. B.. E.. E..
Av1 A.. B.. B.. Es2 Es2
Av1 A.. E.. E.. Es2 E..
Av1 A.. E.. E.. E.. E..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Val m
clue A is row 6
clue B dir C 0 -1
clue C is in C
clue D is in D
clue D is col 4
clue E is row 4
extra A is line col s
extra B is beside v
extra B is border
extra C only beside y
extra E is in B
solution A=1:6:5 B=1:3:1 C=1:2:2 D=1:1:4 E=1:4:3 V=1:5:6
''',
  ),
  FrozenBookCase(
    number: 85,
    id: 'book-detective-09-85',
    tier: 'normal',
    size: '7x7',
    sha256: 'e4fb6309fb78c736e4691236c8f61edd8c9b727edd00459e90de8cd35d463aaf',
    text: '''
case book-detective-09-85
title The Curious Pocket Watch in the Kitchen
setting camp
area A Kitchen
area B Field
area C Lake
area D Woods
area E Fire Ring
area F Tents
kind r block kitchen worktop
kind o block long table
kind w block duck
kind e block tree
kind k block rock
kind f block campfire
kind l sit log
kind n sit tent
grid Camp 7 7
D.. D.. D.. D.. Dk. Ar1 Ar1
D.. Dk. D.. De. D.. A.. A..
D.. D.. De. D.. E.. E.. A..
B.. F.. Fn. F.. El. E.. E..
Bo2 B.. E.. Ef. E.. E.. E..
Bo2 B.. El. C.. C.. E.. E..
B.. B.. E.. C.. C.. Cw. Cw.
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Finn m
silent V Vicky f
clue A is line row o
clue B dir A 1 1
clue B is not border
clue C is in E
clue C is not beside l
clue D only beside e
clue E is not in E
clue F with E
clue F is col 7
extra A is areacorner
extra A is line row f
extra B is col 3
extra C is on l
extra D is line col e
extra D only beside k
extra E is beside r
extra F is line row e
solution A=1:5:2 B=1:6:3 C=1:4:5 D=1:1:4 E=1:2:6 F=1:3:7 V=1:7:1
''',
  ),
  FrozenBookCase(
    number: 86,
    id: 'book-detective-09-86',
    tier: 'normal',
    size: '7x7',
    sha256: '7ec9f21f8b00340260e7480c454c06f354efa4f6e708a2925df116ec22d891d4',
    text: '''
case book-detective-09-86
title The Curious Painting in the Kitchen
setting camp
area A Field
area B Lake
area C Woods
area D Tents
area E Kitchen
area F Fire Ring
kind 0 sit camp chair
kind k block rock
kind b sit canoe
kind y block pine tree
kind l sit log
kind n sit tent
kind g block corner counter
kind c sit chair
kind f block campfire
grid Camp 7 7
B.. Bk. B.. Cl. C.. C.. C..
B.. B.. B.. Cy. C.. C.. C..
B.. B.. Bb1 Bb1 C.. C.. Cy.
F.. F.. F.. F.. F.. C.. E..
F.. F.. E.. Ff. Dn. D.. Eg2
A.. A.. E.. E.. D.. Eg2 Eg2
A.. A0. E.. E.. E.. Ec. E..
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Vlad m
clue A dir F -1 1
clue A is on n
clue B is line col y
clue C is beside f
clue D is in A
clue E is beside k
clue E is areacorner
clue F is border
clue F is in E
extra B is line row y
extra D is beside 0
extra F is line col b
solution A=1:5:5 B=1:2:7 C=1:4:4 D=1:6:2 E=1:1:1 F=1:7:3 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 87,
    id: 'book-detective-09-87',
    tier: 'normal',
    size: '7x7',
    sha256: '95578fc14aec406c21ae660e4664f9fc0ee14b0fd8418c65a9bb2f2501621d67',
    text: '''
case book-detective-09-87
title The Curious Gold Coin in the Woods
setting camp
area A Tents
area B Fire Ring
area C Woods
area D Field
area E Lake
area F Kitchen
kind n sit tent
kind f block campfire
kind e block tree
kind l sit log
kind o block long table
kind s block reeds
kind g block corner counter
grid Camp 7 7
A.. D.. D.. Cl. C.. C.. C..
An. D.. Do1 C.. Ce. C.. C..
D.. D.. Do1 C.. C.. C.. E..
D.. D.. Ce. C.. E.. E.. Es2
D.. D.. Bf. B.. E.. Es2 Es2
F.. F.. B.. F.. F.. Fg3 E..
F.. F.. F.. F.. Fg3 Fg3 E..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
person F Faye f
silent V Vera f
clue A is line row f
clue B is not border
clue C is col 7
clue D only beside g
clue E only on l
clue F is not in D
clue F is line row n
extra A is in D
extra B is row 4
extra C only beside s
extra F only beside e
solution A=1:5:1 B=1:4:2 C=1:3:7 D=1:6:5 E=1:1:4 F=1:2:6 V=1:7:3
''',
  ),
  FrozenBookCase(
    number: 88,
    id: 'book-detective-09-88',
    tier: 'hard',
    size: '7x7',
    sha256: '2073f89429a3a1b615dccff5367cf9cd84fcb19b0c64b0e6be2aa98e97f3409c',
    text: '''
case book-detective-09-88
title The Curious Diamond Ring in the Kitchen
setting camp
area A Field
area B Tents
area C Lake
area D Woods
area E Fire Ring
area F Kitchen
kind t block table
kind n sit tent
kind x sit swim ring
kind e block tree
kind l sit log
kind f block campfire
kind r block kitchen worktop
kind c sit chair
grid Camp 7 7
At. Bn. B.. B.. D.. D.. D..
A.. E.. E.. D.. D.. De. D..
Ef. E.. E.. Dl. D.. D.. D..
E.. F.. F.. Dl. D.. D.. D..
F.. F.. F.. De. D.. C.. D..
F.. Fc. F.. C.. C.. Cx. Cx.
F.. Ft. Fr1 Fr1 C.. C.. C..
person A Anna f hat,glasses
person B Ben m
person C Carl m hat,glasses,scarf
person D Dana f hat
person E Eva f hat,scarf
person F Faye f hat,scarf
silent V Viola f
clue A is beside e
clue A is line row l
clue B others any 1
clue C others glasses 1
clue D is not beside f
clue D is line col t
clue D with B
clue E is line col n
clue F is col 5
extra B is in B|F
extra B is in C|F
extra C is in C|D
extra C is in D|F
extra E is in D|E
extra F is in C
solution A=1:3:6 B=1:4:3 C=1:1:7 D=1:5:1 E=1:2:2 F=1:7:5 V=1:6:4
''',
  ),
  FrozenBookCase(
    number: 89,
    id: 'book-detective-09-89',
    tier: 'hard',
    size: '8x8',
    sha256: 'e3fc8a89664543d462acaa32fcad07be2b80db3199653dc5aa7b598e577c2bd7',
    text: '''
case book-detective-09-89
title The Curious Key in the Fire Ring
setting camp
area A Field
area B Lake
area C Woods
area D Tents
area E Fire Ring
area F Kitchen
kind t block table
kind h sit raft
kind w block duck
kind b sit canoe
kind e block tree
kind n sit tent
kind 0 sit camp chair
kind f block campfire
kind r block kitchen worktop
grid Camp 8 8
B.. B.. B.. B.. E.. E.. E.. E..
Dn. B.. Bw. B.. E.. Ef. E.. E..
D.. D.. D.. B.. Ce. E.. C.. Ce.
D.. D.. D.. B.. C.. C.. C.. C..
Dn. D0. B.. B.. C.. C.. C.. F..
D.. B.. Bh1 Bh1 A.. A.. F.. F..
D.. B.. Bw. B.. At. A.. F.. Fr3
B.. Bb2 Bb2 B.. A.. A.. F.. Fr3
person A Adam m scarf
person B Bea f glasses
person C Cora f hat,glasses
person D Dan m glasses
person E Eli m glasses,scarf
person F Faye f hat
person G Gina f scarf
silent V Vince m
clue A offset E * -3
clue A only beside t
clue B offset A * -3
clue C is in A|C
clue C is line col f
clue D notwith B
clue E is in F
clue F alonewith G
clue G is on b
clue * count 0 on n
clue * group hat not border
extra A is areacorner
extra B is line col b
extra B is in C|D
extra C is in C|F
extra D is col 7
extra D is in E
extra E is line col r
extra F is row 2
extra F is not border
solution A=1:6:5 B=1:3:2 C=1:4:6 D=1:1:7 E=1:5:8 F=1:2:4 G=1:8:3 V=1:7:1
''',
  ),
  FrozenBookCase(
    number: 90,
    id: 'book-detective-09-90',
    tier: 'hard',
    size: '8x8',
    sha256: '62ce17570cb57a44f924c091c57eaf11f93da02b65d79bb8a23935d48457a2b1',
    text: '''
case book-detective-09-90
title The Curious Piggy Bank in the Tents
setting camp
area A Fire Ring
area B Woods
area C Field
area D Kitchen
area E Tents
area F Lake
kind f block campfire
kind i block log pile
kind y block pine tree
kind 0 sit camp chair
kind r block kitchen worktop
kind n sit tent
kind k block rock
kind w block duck
kind s block reeds
grid Camp 8 8
A.. Ai1 Dr2 Dr2 D.. D.. Dr3 D..
A.. Ai1 D.. D.. D.. D.. Dr3 D..
A.. Ai1 A.. C0. C.. Fw. F.. F..
A.. A.. C.. C.. F.. F.. F.. F..
Af. A.. F.. F.. F.. Fk. F.. F..
Fs4 Fs4 F.. B.. F.. F.. F.. F..
Fk. Fs4 By. By. B.. E.. E.. En.
F.. Fw. B.. B.. B.. E.. E.. En.
person A Adam m scarf
person B Ben m
person C Cora f glasses
person D Dana f
person E Eli m
person F Finn m hat,scarf
person G Gus m glasses
silent V Vlad m
clue A is in C|D
clue B others hat 1
clue B is row 4
clue C offset F * -1
clue C is border
clue D is in B|C
clue D is areacorner
clue E is in D|E
clue F is line col k
clue G is col 2
clue * count 0 on n
clue * count 0 on 0
extra A is line col r
extra A is line row i
extra B is in E|F
extra C is in D
extra D is in B|D
extra E is col 7
extra F is in B|F
extra F is line col w
solution A=1:2:4 B=1:4:8 C=1:1:5 D=1:8:3 E=1:7:7 F=1:6:6 G=1:5:2 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 91,
    id: 'book-detective-10-91',
    tier: 'easy',
    size: '6x6',
    sha256: 'c11aaaf5e4eb0ab16d0938bca1d493267c5bf634b019920c39cced047dc5d4e0',
    text: '''
case book-detective-10-91
title The Mysterious Ruby in the Attic
setting hotel
area A Garden
area B Suite
area C Lobby
area D Bar
area E Attic
kind h block hedge
kind c sit chair
kind b sit bed
kind p block plant
kind 4 block bar counter
grid Hotel 6 6
B.. B.. A.. A.. A.. A..
B.. B.. A.. Ah1 Ah1 A..
B.. D.. D.. Ac. E.. A..
Bb2 Bb2 D.. D.. Eb4 A..
D.. D43 D43 E.. Eb4 A..
Cp. C.. C.. E.. E.. E..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Vlad m
clue A is in A
clue A is row 4
clue B is corner
clue C is on b
clue D is in B
clue E is in C
extra B is row 1
extra C is in E
extra D is row 2
solution A=1:4:6 B=1:1:1 C=1:5:5 D=1:2:2 E=1:6:3 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 92,
    id: 'book-detective-10-93',
    tier: 'normal',
    size: '7x7',
    sha256: '8251fc938dbabb00f0107dea78f847d63a72061a24afe587d0719947c00a878d',
    text: '''
case book-detective-10-93
title The Mysterious Necklace in the Lobby
setting hotel
area A Garden
area B Suite
area C Attic
area D Kitchen
area E Pool
area F Lobby
kind y block flower bed
kind b sit bed
kind p block plant
kind c sit chair
kind 0 block kitchen worktop
kind t block table
kind s sit air mattress
grid Hotel 7 7
Fp. D.. D.. D.. D.. Dc. Dt.
F.. D.. C.. C.. Cb3 Cb3 C..
D04 D.. C.. C.. C.. C.. Cc.
D04 D.. B.. Cc. B.. A.. A..
D.. B.. Bp. B.. B.. A.. Ay1
B.. Bb2 Bb2 B.. B.. Ay1 Ay1
Es5 Es5 E.. E.. E.. A.. A..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
person F Finn m
silent V Vanda f
clue A only beside 0
clue B is col 1
clue C dir E 1 -1
clue C is beside b
clue D dir B -1 1
clue D with C
clue E is line row c
clue F with E
extra A is line col b
extra C is col 4
extra D is line row p
extra E is in C
extra F is line col y
extra F is beside c
solution A=1:4:2 B=1:7:1 C=1:6:4 D=1:5:5 E=1:3:6 F=1:2:7 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 93,
    id: 'book-detective-10-94',
    tier: 'normal',
    size: '7x7',
    sha256: 'bda1f32cee47d9029917e52511632fcadbb49bacaa19404d8a4d125a05b0fad6',
    text: '''
case book-detective-10-94
title The Mysterious Crown in the Suite
setting hotel
area A Pool
area B Suite
area C Garden
area D Attic
area E Bar
area F Kitchen
kind s sit air mattress
kind u sit swim ring
kind b sit bed
kind h block hedge
kind 4 block bar counter
kind 0 block kitchen worktop
grid Hotel 7 7
Au. A.. D.. Db4 C.. Ch3 Ch3
A.. A.. A.. Db4 C.. C.. Ch3
A.. A.. A.. D.. C.. C.. C..
As1 A.. D.. D.. Bb2 E.. E..
As1 F.. F.. F.. Bb2 E45 E..
F.. F06 F.. F.. B.. E45 E..
F.. F06 F.. F.. B.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Viola f
clue A dir F -1 1
clue B is beside b
clue C dir B 1 1
clue D is on s
clue E with C
clue F is line col 4
extra A is col 7
extra B is in D
extra C is line col b
extra C is not border
extra E is line row b
extra E is line row s
solution A=1:3:7 B=1:1:3 C=1:6:4 D=1:4:1 E=1:5:2 F=1:7:6 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 94,
    id: 'book-detective-10-95',
    tier: 'normal',
    size: '7x7',
    sha256: '8b87cf7a5f0151474f7331aeb2a516161e959f71d80f2c0549fd78c5522b69a5',
    text: '''
case book-detective-10-95
title The Mysterious Pocket Watch in the Lobby
setting hotel
area A Attic
area B Kitchen
area C Garden
area D Pool
area E Lobby
area F Bar
kind b sit bed
kind 0 block kitchen worktop
kind t block table
kind c sit chair
kind y block flower bed
kind u sit swim ring
kind 4 block bar counter
grid Hotel 7 7
F.. F.. F.. F.. Ec. E.. D..
F44 F44 F.. D.. D.. Du. D..
B.. B.. F.. B02 D.. C.. C..
B.. B.. B.. B02 Cy3 C.. C..
B.. B.. B.. Bc. Cy3 Cy3 C..
B.. B.. B.. Bt. C.. C.. C..
A.. A.. Ab1 Ab1 C.. C.. C..
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eva f
person F Finn m
silent V Viola f
clue A is not border
clue B dir D -1 0
clue B only beside y
clue C offset F -2 *
clue C is in B
clue D is line col u
clue E is beside 0
clue F is col 1
extra A is line col c
extra A is in D
extra B is line row t
extra C is line col 4
extra D is in C
extra F is line row y
solution A=1:2:4 B=1:6:5 C=1:3:2 D=1:7:6 E=1:4:3 F=1:5:1 V=1:1:7
''',
  ),
  FrozenBookCase(
    number: 95,
    id: 'book-detective-10-96',
    tier: 'normal',
    size: '7x7',
    sha256: 'f15df5b0e3e42ecf468f9bcd358905f4ab80bb5134c745cb5b0f7c6e119a61fa',
    text: '''
case book-detective-10-96
title The Mysterious Painting in the Garden
setting hotel
area A Garden
area B Kitchen
area C Attic
area D Pool
area E Bar
area F Lobby
kind e block tree
kind 0 block kitchen worktop
kind b sit bed
kind v sit diving board
kind 4 block bar counter
kind c sit chair
kind p block plant
grid Hotel 7 7
F.. F.. A.. D.. D.. D.. D..
F.. F.. A.. B.. D.. Dv3 Dv3
F.. F.. A.. B01 B.. D.. D..
F.. F.. Ae. B01 E.. E.. D..
F.. Fp. F.. E.. E.. E.. E..
C.. C.. Fp. E.. E.. Ec. E..
C.. Cb2 Cb2 E.. E.. E44 E44
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
person F Finn m
silent V Val m
clue A is beside 4
clue B offset D 2 *
clue C with B
clue D is col 6
clue D is line row 0
clue E is line col e
clue F is border
clue F is beside v
extra B is in F
extra B is areacorner
extra C is line col b
extra C is col 2
extra E is in A
extra E is not border
extra F is row 1
solution A=1:7:5 B=1:5:1 C=1:4:2 D=1:3:6 E=1:2:3 F=1:1:7 V=1:6:4
''',
  ),
  FrozenBookCase(
    number: 96,
    id: 'book-detective-10-97',
    tier: 'normal',
    size: '7x7',
    sha256: '8a0fffe7417082e1ec79f8873730b82d23e0b4d489632afd25b3a0ccff22a9a9',
    text: '''
case book-detective-10-97
title The Mysterious Gold Coin in the Kitchen
setting hotel
area A Suite
area B Kitchen
area C Pool
area D Bar
area E Garden
area F Lobby
kind b sit bed
kind 0 block kitchen worktop
kind t block table
kind c sit chair
kind v sit diving board
kind 4 block bar counter
kind e block tree
kind p block plant
grid Hotel 7 7
F.. F.. D.. Dc. Dt. D.. D..
Fp. Ee. B.. D.. D.. D45 D45
E.. E.. B03 B03 B.. B.. D..
B.. B.. Bc. Bt. B02 B02 B..
B.. B.. B.. A.. Ab1 A.. A..
B.. B.. B.. A.. Ab1 C.. C..
B.. B.. B.. Cv4 Cv4 C.. C..
open Hotel 4 1 N door
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Vince m
clue A dir F 1 -1
clue A is line col b
clue B offset E 3 *
clue B is not beside 0
clue C is front door
clue D is beside 0
clue E is line row c
clue F is beside b
extra B is in B
extra D is col 3
extra E is row 1
extra E is line col 4
extra F is row 5
solution A=1:7:5 B=1:4:2 C=1:3:1 D=1:2:3 E=1:1:7 F=1:5:6 V=1:6:4
''',
  ),
  FrozenBookCase(
    number: 97,
    id: 'book-detective-10-98',
    tier: 'hard',
    size: '7x7',
    sha256: 'eacdaad11ce1b6779f0c5062c6129c3b0e06d5578c94f943d65dfd1221f87042',
    text: '''
case book-detective-10-98
title The Mysterious Diamond Ring in the Garden
setting hotel
area A Bar
area B Garden
area C Suite
area D Kitchen
area E Pool
area F Attic
kind 4 block bar counter
kind h block hedge
kind p block plant
kind b sit bed
kind 0 block kitchen worktop
kind u sit swim ring
kind c sit chair
grid Hotel 7 7
F.. F.. F.. F.. F.. B.. B..
A41 A.. F.. F.. B.. B.. B..
A41 D04 F.. F.. B.. B.. B..
A.. D04 F.. F.. F.. Bh2 Bh2
D.. D.. E.. Fc. F.. Bh2 Cb3
E.. E.. Eu. Fb5 Fb5 Bp. Cb3
Eu. E.. E.. Fc. C.. C.. C..
person A Anna f
person B Bea f hat
person C Carl m hat
person D Dan m hat
person E Eva f
person F Finn m hat,glasses
silent V Viola f
clue A is line col 0
clue B is not beside h
clue C is line col u
clue C is row 7
clue D is col 7
clue E offset B * 1
clue E alonewith A B
clue F is beside h
clue * count 0 on b
clue * count 0 on c
extra A is in D|F
extra B is col 4
extra B is not border
extra D is line row 4
extra E is in B|F
solution A=1:1:2 B=1:4:4 C=1:7:3 D=1:2:7 E=1:5:5 F=1:3:6 V=1:6:1
''',
  ),
  FrozenBookCase(
    number: 98,
    id: 'book-detective-10-99',
    tier: 'hard',
    size: '8x8',
    sha256: '401edbf77e8a8fc73b25724c5a3582bb2c478bfb66b574c2c4326a3a7e86c70e',
    text: '''
case book-detective-10-99
title The Mysterious Key in the Lobby
setting hotel
area A Lobby
area B Attic
area C Garden
area D Kitchen
area E Bar
area F Suite
area G Pool
kind j block piano
kind c sit chair
kind b sit bed
kind 1 block rose bush
kind 0 block kitchen worktop
kind 4 block bar counter
kind p block plant
kind s sit air mattress
kind u sit swim ring
grid Hotel 8 8
D03 Gu. G.. G.. G.. F.. F.. Fp.
D03 D.. G.. G.. Gs6 F.. F.. Fb5
D.. D.. G.. G.. Gs6 F.. C.. Fb5
Dc. D.. D.. E44 C.. C.. C.. A..
D.. E.. E.. E44 C1. C1. A.. A..
D.. E.. E.. E.. A.. A.. A.. Ac.
B.. Bc. B.. Bb2 B.. A.. Aj1 Aj1
B.. B.. B.. Bb2 B.. A.. A.. A..
person A Anna f hat
person B Bea f
person C Carl m scarf
person D Dana f scarf
person E Eva f scarf
person F Finn m glasses
person G Gina f hat,glasses
silent V Vicky f
clue A is line row p
clue B is in E|G
clue C is in A|B
clue C is col 6
clue D is in A|E
clue E dir F 0 1
clue E others any 1
clue F is on b
clue F is row 7
clue G is in F
clue * count 0 on s
extra A is in D|G
extra A is areacorner
extra B is in B|G
extra B is col 3
extra C is not border
extra D is line col u
extra E is line col b
extra G is line col j
extra G is line row 0
solution A=1:1:5 B=1:3:3 C=1:6:6 D=1:5:2 E=1:4:8 F=1:7:4 G=1:2:7 V=1:8:1
''',
  ),
  FrozenBookCase(
    number: 99,
    id: 'book-detective-10-100',
    tier: 'hard',
    size: '8x8',
    sha256: 'd2cde7371ae87147d4cb2cb5ee1353a3558d7e99b37131a1db3a5309b3cfdd3d',
    text: '''
case book-detective-10-100
title The Mysterious Piggy Bank in the Lobby
setting hotel
area A Suite
area B Kitchen
area C Attic
area D Garden
area E Bar
area F Pool
area G Lobby
kind b sit bed
kind c sit chair
kind r block corner counter
kind h block hedge
kind 4 block bar counter
kind u sit swim ring
kind 3 block reception desk
kind p block plant
grid Hotel 8 8
Ab1 Ab1 A.. E.. E.. E.. E.. E..
Ac. A.. A.. E.. E.. E45 E45 E..
A.. A.. A.. C.. C.. C.. F.. F..
Gp. A.. Cb3 Cb3 C.. B.. B.. F..
G.. G36 G36 G.. B.. Br2 B.. Fu.
G.. G.. G.. G.. Br2 Br2 B.. B..
D.. Dh4 G.. B.. B.. B.. Bc. B..
D.. Dh4 B.. B.. B.. B.. B.. Bc.
person A Adam m glasses,scarf
person B Bea f
person C Cora f hat,scarf
person D Dan m hat
person E Eva f scarf
person F Faye f
person G Gus m scarf
silent V Vanda f
clue A is line col u
clue A is line row 4
clue B is on b
clue B is beside c
clue C dir E 1 1
clue D is line col 4
clue D is in B|D
clue E with G
clue E only beside 3
clue F is beside r
clue F is not beside c
clue G is not border
extra C is in B
extra D is line col c
extra E is row 5
extra F is line col r
extra G is in G
solution A=1:2:8 B=1:1:1 C=1:8:5 D=1:6:7 E=1:5:4 F=1:4:6 G=1:7:3 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 100,
    id: 'book-detective-10-92',
    tier: 'easy',
    size: '6x6',
    sha256: '116b96427871ecfe5b6bb35f8128bd89b5441772cad53de4a41bbf7bff4f9c37',
    text: '''
case book-detective-10-92
title The Mysterious Wallet in the Garden
setting hotel
area A Lobby
area B Pool
area C Attic
area D Suite
area E Garden
kind j block piano
kind u sit swim ring
kind s sit air mattress
kind b sit bed
kind h block hedge
grid Hotel 6 6
D.. D.. D.. D.. D.. D..
B.. B.. D.. Db4 D.. D..
Cb3 B.. Bu. Db4 Aj1 A..
Cb3 C.. B.. A.. Aj1 A..
C.. B.. B.. E.. Eh5 Eh5
Bs2 Bs2 B.. E.. E.. E..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vera f
clue A is in C
clue A is on b
clue B is beside b
clue C is in E
clue C is col 5
clue D is on u
clue E is col 6
extra B is in D
solution A=1:4:1 B=1:1:4 C=1:6:5 D=1:3:3 E=1:2:6 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 101,
    id: 'book-detective-11-101',
    tier: 'easy',
    size: '6x6',
    sha256: '0866c9d1f8bfab5eff56c3c068bde9c5e0b103738558e3a7767ece95760a2382',
    text: '''
case book-detective-11-101
title The Peculiar Ruby in the Cafe
setting park
area A Cafe
area B Pond
area C Playground
area D Path
area E Lawn
kind k block counter
kind b sit boat
kind w sit swing
kind n sit bench
kind h block hedge
kind m block flower bed
kind u block bush
grid Park 6 6
Cw. C.. C.. Bb2 Bb2 B..
C.. Em4 Em4 B.. B.. B..
E.. Em4 E.. E.. A.. A..
E.. E.. E.. E.. A.. A..
Eu. Eh3 E.. E.. Ak1 Ak1
E.. Eh3 E.. E.. Dn. D..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Vanda f
clue A is on b
clue B is in A
clue C is beside w
clue D is col 2
clue E is on n
extra B is row 3
solution A=1:1:4 B=1:3:6 C=1:2:1 D=1:4:2 E=1:6:5 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 102,
    id: 'book-detective-11-102',
    tier: 'easy',
    size: '6x6',
    sha256: '2080cd8f3d2ed962dce796ead5648f417b3baa5612209b88ddd593312277e132',
    text: '''
case book-detective-11-102
title The Peculiar Wallet in the Lawn
setting park
area A Rose Garden
area B Cafe
area C Playground
area D Lawn
area E Pond
kind y block rose bush
kind h block hedge
kind k block counter
kind w sit swing
kind g sit seesaw
kind u block bush
kind x block rock
grid Park 6 6
Ex. E.. E.. E.. B.. B..
A.. E.. Ex. C.. B.. Bk2
Ay. A.. A.. C.. Cw. Bk2
A.. A.. A.. C.. Cg3 C..
A.. A.. A.. Ay. Cg3 C..
A.. A.. Ah1 Ah1 D.. Du.
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
silent V Vlad m
clue A is beside w
clue B is corner
clue C is in E
clue D is in B
clue E is on g
clue E is row 4
extra C is col 2
extra D is beside k
solution A=1:3:4 B=1:6:1 C=1:2:2 D=1:1:6 E=1:4:5 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 103,
    id: 'book-detective-11-103',
    tier: 'normal',
    size: '7x7',
    sha256: '307f4e104b41626b9c6a128f08e3b0442bc16c9b376950ab5638dde85a7eeca6',
    text: '''
case book-detective-11-103
title The Peculiar Necklace in the Playground
setting park
area A Cafe
area B Pond
area C Lawn
area D Rose Garden
area E Playground
area F Path
kind z block corner cafe counter
kind q block reeds
kind d sit raft
kind p sit picnic blanket
kind y block rose bush
kind h block hedge
kind w sit swing
kind u block bush
grid Park 7 7
Fu. F.. Fu. F.. F.. B.. B..
F.. F.. Bq2 Bq2 Bd3 B.. B..
Ew. E.. Bq2 B.. Bd3 B.. B..
A.. A.. Az1 B.. B.. B.. B..
A.. Az1 Az1 B.. D.. D.. Dh5
A.. A.. A.. A.. D.. Dy. Dh5
Cp4 Cp4 C.. C.. D.. D.. D..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Finn m
silent V Vlad m
clue A offset F 2 *
clue A is line col y
clue B offset E -1 *
clue C is line col d
clue D is beside z
clue E is in D
clue F is row 2
extra A is line row z
extra B is in A
extra B is line row y
extra C is border
extra D is line row h
extra D is line col p
extra E only beside h
extra F is in F
solution A=1:4:6 B=1:6:3 C=1:1:5 D=1:5:1 E=1:7:7 F=1:2:2 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 104,
    id: 'book-detective-11-104',
    tier: 'normal',
    size: '7x7',
    sha256: '2d73fb0cc6961b0b45e64de70b04d55ca9c3715e954142848cfeb0e509658fd6',
    text: '''
case book-detective-11-104
title The Peculiar Crown in the Playground
setting park
area A Playground
area B Cafe
area C Path
area D Pond
area E Lawn
area F Rose Garden
kind w sit swing
kind g sit seesaw
kind o block long table
kind c sit chair
kind m block flower bed
kind b sit boat
kind p sit picnic blanket
kind y block rose bush
grid Park 7 7
B.. B.. A.. Ag1 Aw. A.. Aw.
Bc. B.. A.. Ag1 A.. A.. D..
Bo2 B.. B.. A.. E.. D.. D..
Bo2 B.. B.. A.. E.. E.. Db4
Cm3 Cm3 B.. F.. E.. E.. Db4
C.. Cm3 C.. Fy. F.. Ep5 Ep5
C.. C.. C.. C.. F.. F.. F..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Vlad m
clue A only on g
clue B offset C 3 *
clue B is col 3
clue C offset E * 3
clue D is beside b
clue E is line row w
clue F with C
extra B is in C
extra C is col 5
extra C is line row b
extra E is areacorner
extra F is not border
extra F is line row m
solution A=1:2:4 B=1:7:3 C=1:4:5 D=1:3:7 E=1:1:2 F=1:5:6 V=1:6:1
''',
  ),
  FrozenBookCase(
    number: 105,
    id: 'book-detective-11-105',
    tier: 'normal',
    size: '7x7',
    sha256: '86dc23e5643ad0104c450241888e854c9828416c0bab4b0b1c681aab44fb946a',
    text: '''
case book-detective-11-105
title The Peculiar Pocket Watch in the Rose Garden
setting park
area A Lawn
area B Cafe
area C Playground
area D Pond
area E Rose Garden
area F Path
kind u block bush
kind l sit long bench
kind z block corner cafe counter
kind s sit slide
kind n sit bench
kind d sit raft
kind y block rose bush
kind h block hedge
grid Park 7 7
F.. F.. F.. F.. F.. B.. B..
F.. F.. Fh5 Fh5 B.. Bz2 B..
Dd4 Dd4 D.. B.. B.. Bz2 Bz2
A.. A.. D.. D.. Ey. Cn. C..
A.. A.. A.. D.. E.. C.. C..
Al1 Al1 Al1 A.. C.. C.. C..
A.. Au. A.. Cs3 Cs3 C.. C..
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Vince m
clue A is border
clue B dir A -1 1
clue B is areacorner
clue C is line col y
clue C is line row d
clue D only beside s
clue E is line row n
clue E is in C
clue F is col 3
extra A is row 6
extra B is line col h
extra F is line col l
solution A=1:6:1 B=1:5:4 C=1:3:5 D=1:7:6 E=1:4:7 F=1:1:3 V=1:2:2
''',
  ),
  FrozenBookCase(
    number: 106,
    id: 'book-detective-11-106',
    tier: 'normal',
    size: '7x7',
    sha256: 'd46cf913e02af32c91eddd17efa71f36c41fad0db42b191cac73a446b5b406c8',
    text: '''
case book-detective-11-106
title The Peculiar Painting in the Lawn
setting park
area A Playground
area B Pond
area C Cafe
area D Path
area E Lawn
area F Rose Garden
kind w sit swing
kind h block hedge
kind b sit boat
kind x block rock
kind v block duck
kind z block corner cafe counter
kind t block table
kind c sit chair
kind n sit bench
kind y block rose bush
grid Park 7 7
B.. B.. B.. B.. B.. Bx. B..
B.. Bv. B.. B.. Bx. B.. B..
Dh4 D.. B.. B.. Bb2 Bb2 Ct.
Dh4 D.. D.. En. F.. C.. Cc.
A.. Aw. Ah1 E.. F.. C.. Cz3
A.. A.. Ah1 A.. Fy. Cz3 Cz3
A.. A.. C.. C.. C.. C.. C..
open Park 7 5 S window
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eli m
person F Finn m
silent V Vera f
clue A is in E
clue B is beside x
clue C is line row b
clue D is not beside x
clue D is corner
clue E dir A 1 0
clue F is front window
extra B is row 2
extra C is in B
extra D is line col h
extra E only beside w
solution A=1:5:4 B=1:2:6 C=1:3:3 D=1:1:1 E=1:6:2 F=1:7:5 V=1:4:7
''',
  ),
  FrozenBookCase(
    number: 107,
    id: 'book-detective-11-107',
    tier: 'hard',
    size: '7x7',
    sha256: '201764687cdf18e9ad7ede865ff7c77e92601e065c069822679a8b47a75f286a',
    text: '''
case book-detective-11-107
title The Peculiar Gold Coin in the Path
setting park
area A Pond
area B Lawn
area C Playground
area D Path
area E Rose Garden
area F Cafe
kind x block rock
kind v block duck
kind u block bush
kind w sit swing
kind n sit bench
kind y block rose bush
kind t block table
kind c sit chair
grid Park 7 7
B.. B.. B.. B.. A.. A.. A..
Dn. B.. Bu. Bu. E.. E.. Ax.
D.. Cw. C.. B.. E.. E.. A..
Fc. C.. Cn. Cn. Ey. Ax. A..
Ft. F.. C.. Cw. C.. A.. Av.
F.. F.. C.. C.. C.. A.. A..
F.. C.. C.. C.. C.. C.. C..
person A Anna f hat,scarf
person B Ben m glasses
person C Carl m hat,glasses
person D Dan m scarf
person E Eva f hat
person F Faye f hat,glasses
silent V Vera f
clue A offset E * -1
clue A is in C|E
clue B is beside v
clue C is beside t
clue D is border
clue D is beside x
clue E notwith F
clue F is beside y
extra A is in C|D
extra C is line col t
extra E is in B
solution A=1:7:3 B=1:5:6 C=1:6:1 D=1:4:7 E=1:1:4 F=1:3:5 V=1:2:2
''',
  ),
  FrozenBookCase(
    number: 108,
    id: 'book-detective-11-108',
    tier: 'hard',
    size: '7x7',
    sha256: '2e91638eb319305fef3a1d19cfeaf23ce6df9c433ba7b00b21ba60daee4a1a0d',
    text: '''
case book-detective-11-108
title The Peculiar Diamond Ring in the Rose Garden
setting park
area A Path
area B Pond
area C Lawn
area D Cafe
area E Playground
area F Rose Garden
kind n sit bench
kind b sit boat
kind p sit picnic blanket
kind k block counter
kind c sit chair
kind w sit swing
kind y block rose bush
kind h block hedge
grid Park 7 7
Dc. An. A.. An. A.. B.. B..
D.. D.. A.. Ew. B.. B.. Bb1
D.. D.. A.. E.. E.. B.. Bb1
Dk4 Dk4 D.. C.. C.. C.. Cp3
F.. D.. D.. C.. C.. C.. Cp3
Fy. F.. F.. Fh5 C.. C.. C..
F.. F.. F.. Fh5 C.. Cp2 Cp2
person A Adam m
person B Ben m hat,scarf
person C Cora f hat,glasses
person D Dana f
person E Eli m glasses,scarf
person F Faye f hat
silent V Vicky f
clue A is line col n
clue B is line col w
clue B others scarf 1
clue C only beside k
clue D with F
clue D is line row n
clue E is not in E
clue F is not on b
clue * group glasses not border
extra A is line row p
extra A is col 2
extra B is in C|E
extra C is areacorner
extra D is in B
extra E is in C|D
extra E is in A|C
extra F is in A|B
extra F is in B|F
solution A=1:7:2 B=1:5:4 C=1:4:3 D=1:1:7 E=1:6:5 F=1:3:6 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 109,
    id: 'book-detective-11-109',
    tier: 'hard',
    size: '8x8',
    sha256: 'e1e57a964cdef609646c09fa02e130f033477892d32a0a0de0406655ec293a5d',
    text: '''
case book-detective-11-109
title The Peculiar Key in the Playground
setting park
area A Playground
area B Pond
area C Cafe
area D Path
area E Lawn
area F Rose Garden
kind s sit slide
kind b sit boat
kind o block long table
kind c sit chair
kind n sit bench
kind p sit picnic blanket
kind y block rose bush
kind l sit long bench
grid Park 8 8
D.. E.. Ep5 E.. E.. E.. E.. F..
D.. E.. Ep5 E.. Ep4 E.. F.. Fl6
Dn. D.. E.. E.. Ep4 E.. F.. Fl6
D.. Dn. E.. E.. E.. F.. F.. Fl6
D.. D.. Cc. C.. E.. Fy. F.. F..
C.. Co3 Co3 C.. C.. F.. F.. F..
B.. B.. B.. B.. B.. A.. A.. F..
B.. B.. Bb2 Bb2 A.. As1 As1 A..
person A Adam m
person B Bea f hat,scarf
person C Carl m hat
person D Dan m
person E Eli m hat
person F Faye f hat,glasses
person G Gina f
silent V Viola f
clue A is in B
clue B is row 1
clue C is row 2
clue D dir E -1 1
clue D is not border
clue D is not beside l
clue E offset F 3 *
clue E only on s
clue F offset G * 2
clue G is line row p
clue * count 2 on p
extra A is col 1
extra B is line col o
extra C is on p
extra F is line col b
extra F is in C|E
extra G is beside n
solution A=1:7:1 B=1:1:3 C=1:2:5 D=1:6:7 E=1:8:6 F=1:5:4 G=1:3:2 V=1:4:8
''',
  ),
  FrozenBookCase(
    number: 110,
    id: 'book-detective-11-110',
    tier: 'hard',
    size: '8x8',
    sha256: 'e71451a66d35c1cf2ef4714014817c7378eb3b3164f74b396bd5ea0fcb679669',
    text: '''
case book-detective-11-110
title The Peculiar Piggy Bank in the Cafe
setting park
area A Path
area B Cafe
area C Rose Garden
area D Playground
area E Lawn
area F Pond
kind n sit bench
kind z block corner cafe counter
kind t block table
kind c sit chair
kind k block counter
kind y block rose bush
kind g sit seesaw
kind h block hedge
kind d sit raft
kind v block duck
grid Park 8 8
D.. D.. D.. A.. A.. A.. An. Bt.
Dg3 Dg3 D.. E.. E.. E.. E.. Bc.
F.. D.. Eh4 Eh4 E.. B.. B.. B..
F.. F.. F.. E.. B.. B.. B.. B..
F.. F.. F.. Fv. B.. B.. B.. B..
F.. Fd5 Fd5 B.. B.. B.. B.. B..
C.. C.. C.. B.. Bk2 Bz1 Bz1 Bc.
C.. Cy. Cy. B.. Bk2 Bz1 B.. Bt.
person A Adam m
person B Bea f
person C Cora f hat,glasses
person D Dana f scarf
person E Eli m hat
person F Finn m glasses
person G Gina f hat,glasses
silent V Val m
clue A offset B -2 *
clue B is line row k
clue C with D
clue D is beside k
clue E is line col n
clue F is beside c
clue G is line col h
clue * group f not border
clue * group m border
extra A is in E|F
extra A is in C|F
extra B is line col v
extra C is in A|B
extra C is not border
extra E is beside z
extra G is in D|E
extra G is in A|D
solution A=1:5:1 B=1:7:4 C=1:4:6 D=1:6:5 E=1:8:7 F=1:3:8 G=1:2:3 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 111,
    id: 'book-detective-12-111',
    tier: 'easy',
    size: '6x6',
    sha256: '056417bc87757291ce0778da26ce2c08777070dfe4fb3cb85bc3ab6afab6700b',
    text: '''
case book-detective-12-111
title The Precious Ruby in the Gift Shop
setting museum
area A Dino Room
area B Gift Shop
area C Gallery
area D Cafe
area E Hall
kind o block skeleton
kind d block display case
kind v block vase
kind y block corner cafe counter
grid Museum 6 6
C.. C.. E.. Ed3 E.. Bd1
Dy2 Cv. C.. Ed3 E.. Bd1
Dy2 Dy2 C.. C.. B.. B..
D.. D.. C.. Cv. B.. A..
D.. D.. Ao. B.. B.. A..
D.. D.. A.. A.. A.. A..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vanda f
clue A is in E
clue A is col 3
clue B is corner
clue C is row 2
clue D is in B
clue E is beside d
extra B is col 1
extra D is row 5
solution A=1:1:3 B=1:6:1 C=1:2:5 D=1:5:4 E=1:3:6 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 112,
    id: 'book-detective-12-113',
    tier: 'normal',
    size: '7x7',
    sha256: '5c119ea70b0853c625fc78f46434f62889d38dfa3cbeef5c5c06ff746e62a064',
    text: '''
case book-detective-12-113
title The Precious Necklace in the Hall
setting museum
area A Garden
area B Hall
area C Cafe
area D Gallery
area E Gift Shop
area F Dino Room
kind h block hedge
kind p block plant
kind y block corner cafe counter
kind v block vase
kind u block statue
kind d block display case
kind o block skeleton
grid Museum 7 7
D.. D.. Fo. F.. F.. F.. F..
D.. D.. Dv. E.. F.. F.. F..
D.. Dv. Du. E.. E.. Ep. E..
Ah1 D.. C.. C.. E.. Ep. Ed3
Ah1 D.. C.. C.. E.. E.. Ed3
A.. D.. Cy2 C.. C.. B.. Bp.
A.. Cy2 Cy2 C.. C.. C.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Vanda f
clue A with E
clue B dir C 0 1
clue B is not border
clue C is line col o
clue D is in B
clue E is areacorner
clue E is row 4
clue F is line row o
extra A is row 6
extra A is in C
extra B is line row v
extra F is in D
solution A=1:6:5 B=1:2:6 C=1:5:3 D=1:7:7 E=1:4:4 F=1:1:2 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 113,
    id: 'book-detective-12-114',
    tier: 'normal',
    size: '7x7',
    sha256: 'd853a827bfd9f2bb0853d47ccc969cd9f6b9373ef8279327085738bd9a9c9f99',
    text: '''
case book-detective-12-114
title The Precious Crown in the Cafe
setting museum
area A Hall
area B Dino Room
area C Cafe
area D Garden
area E Gift Shop
area F Gallery
kind d block display case
kind o block skeleton
kind l sit long bench
kind t block table
kind c sit chair
kind h block hedge
kind u block statue
grid Museum 7 7
E.. F.. B.. B.. B.. B.. B..
E.. F.. Fu. B.. B.. Bl2 Bo.
E.. F.. F.. B.. B.. Bl2 C..
E.. F.. F.. B.. B.. Bl2 Ct.
E.. E.. D.. D.. A.. A.. Cc.
Ed5 E.. Ed4 Dh3 Dh3 A.. A..
Ed5 E.. Ed4 D.. D.. Ad1 Ad1
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
person F Faye f
silent V Vicky f
clue A dir F 1 1
clue A is in B
clue B is line row c
clue C offset E * -1
clue C is line row t
clue D with F
clue E is line row h
clue F is line row o
clue F with C
extra A is line col h
extra B is line col d
extra C is areacorner
extra D is row 1
extra E is in A
extra F is line row l
solution A=1:3:5 B=1:5:1 C=1:4:6 D=1:1:3 E=1:6:7 F=1:2:4 V=1:7:2
''',
  ),
  FrozenBookCase(
    number: 114,
    id: 'book-detective-12-115',
    tier: 'normal',
    size: '7x7',
    sha256: '2f51d353366b601d1b65f3ac68f5eaf045a4a47853f297173d4a33d97869f98c',
    text: '''
case book-detective-12-115
title The Precious Pocket Watch in the Dino Room
setting museum
area A Gift Shop
area B Gallery
area C Dino Room
area D Cafe
area E Hall
area F Garden
kind d block display case
kind v block vase
kind o block skeleton
kind l sit long bench
kind k block counter
kind u block statue
kind h block hedge
grid Museum 7 7
Cl3 Co. C.. C.. C.. D.. D..
Cl3 C.. C.. C.. Fh5 Dk4 Dk4
Cl3 C.. C.. C.. Fh5 B.. B..
A.. A.. F.. F.. F.. Bv. B..
A.. A.. Ad1 F.. F.. B.. B..
E.. A.. Ad1 F.. B.. B.. Bd2
Eu. E.. E.. F.. B.. B.. Bd2
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Vlad m
clue A only beside u
clue B is on l
clue C with F
clue C is col 4
clue D offset C -1 *
clue E is line row h
clue F is line row d
extra B is areacorner
extra C is not border
extra D is line col d
extra D is line col k
extra E is col 3
extra F is line col h
solution A=1:7:2 B=1:1:1 C=1:4:4 D=1:3:7 E=1:2:3 F=1:5:5 V=1:6:6
''',
  ),
  FrozenBookCase(
    number: 115,
    id: 'book-detective-12-116',
    tier: 'normal',
    size: '7x7',
    sha256: 'c44a194180df4c176f6a7cc8aa1057d3962f84112166daa922e10ebc78efa2e7',
    text: '''
case book-detective-12-116
title The Precious Painting in the Garden
setting museum
area A Gallery
area B Garden
area C Gift Shop
area D Hall
area E Cafe
area F Dino Room
kind v block vase
kind h block hedge
kind d block display case
kind u block statue
kind k block counter
kind o block skeleton
grid Museum 7 7
F.. F.. Fd4 E.. Av. A.. A..
F.. F.. Fd4 E.. A.. A.. Av.
F.. F.. F.. Ek3 Ek3 A.. A..
F.. F.. B.. B.. E.. Cv. C..
Fo. F.. B.. Bh1 Bh1 C.. C..
B.. B.. B.. Bh1 C.. Cd2 Cd2
B.. B.. D.. Du. C.. C.. C..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
person F Finn m
silent V Vlad m
clue A only beside h
clue B only beside d
clue B is border
clue C dir B 1 -1
clue D dir B 1 0
clue D is not in B
clue E is corner
clue F is row 3
extra B is line col v
extra C is row 6
extra D is areacorner
extra E is col 1
extra F is line col d
extra F is not border
solution A=1:4:4 B=1:5:7 C=1:6:2 D=1:7:3 E=1:1:1 F=1:3:6 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 116,
    id: 'book-detective-12-117',
    tier: 'hard',
    size: '7x7',
    sha256: 'd2221f72fc1edaa6220384e15611be28fbc47a5b64aa2ef1b2af2e5c4a9ffb7c',
    text: '''
case book-detective-12-117
title The Precious Gold Coin in the Hall
setting museum
area A Dino Room
area B Hall
area C Gift Shop
area D Cafe
area E Garden
area F Gallery
kind o block skeleton
kind d block display case
kind p block plant
kind y block corner cafe counter
kind c sit chair
kind h block hedge
kind u block statue
grid Museum 7 7
Dc. C.. F.. Fu. F.. A.. A..
D.. C.. Cd2 Cd2 C.. Ad1 Ad1
D.. C.. D.. C.. C.. Ao. A..
Dy3 Dy3 D.. D.. A.. A.. A..
Dy3 D.. D.. D.. B.. Bp. A..
Eh4 Eh4 E.. E.. Eu. B.. Bp.
E.. E.. E.. B.. B.. B.. B..
person A Adam m glasses,scarf
person B Bea f hat,glasses
person C Cora f
person D Dana f hat,glasses,scarf
person E Eli m scarf
person F Faye f hat
silent V Val m
clue A is line row y
clue A is not beside y
clue A others m 1
clue B is line row o
clue C is beside h
clue D is in C|E
clue E is in D|E
clue E is areacorner
clue F is col 3
extra B is line col d
extra B is in A|D
extra C is row 7
extra D is in C
extra D is line col u
extra E is in B|D
extra F is in A|E
solution A=1:5:4 B=1:3:7 C=1:7:2 D=1:2:5 E=1:1:1 F=1:6:3 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 117,
    id: 'book-detective-12-118',
    tier: 'hard',
    size: '8x8',
    sha256: '3415760b6ee9b415333192949833528e2fbd68fbaa5dc0061bfc0dbe6bbc6352',
    text: '''
case book-detective-12-118
title The Precious Diamond Ring in the Hall
setting museum
area A Garden
area B Dino Room
area C Gift Shop
area D Gallery
area E Hall
area F Cafe
kind h block hedge
kind o block skeleton
kind p block plant
kind d block display case
kind v block vase
kind g block long table
kind c sit chair
grid Museum 8 8
F.. D.. D.. D.. D.. Dv. D.. D..
F.. F.. F.. D.. D.. D.. Dv. B..
Fg5 Fg5 F.. Cd3 Cd3 C.. Bo. B..
Fc. F.. C.. C.. C.. C.. B.. B..
F.. Ah1 Ah1 A.. A.. A.. B.. B..
A.. A.. Ah1 A.. A.. A.. Bp. Bp.
E.. A.. A.. A.. A.. Ah2 Ah2 B..
E.. Ed4 Ed4 A.. A.. Ah2 A.. A..
open Museum 3 7 N door
open Museum 3 5 N door
open Museum 3 4 W door
open Museum 5 2 N door
open Museum 5 4 N door
open Museum 7 2 S door
person A Anna f glasses
person B Ben m
person C Carl m hat,glasses,scarf
person D Dan m hat
person E Eli m glasses
person F Finn m hat,glasses
person G Gus m glasses
silent V Vlad m
clue A offset D * -3
clue A others any 2
clue B is row 5
clue C dir F 0 1
clue C is beside h
clue D is not beside d
clue E dir D -1 1
clue E is front door
clue F is line row d
clue G only beside g
extra A is line col g
extra B is in B|C
extra C is beside h x2
extra D is in A
extra D is line col d
extra E is in A|D
extra F is in C|F
extra G is areacorner
solution A=1:6:1 B=1:5:8 C=1:8:7 D=1:7:4 E=1:2:5 F=1:3:6 G=1:4:2 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 118,
    id: 'book-detective-12-119',
    tier: 'hard',
    size: '8x8',
    sha256: '3df4debcf2fb56606dc02d777810d95687ad27def98448199cb43f59ed2ecc03',
    text: '''
case book-detective-12-119
title The Precious Key in the Cafe
setting museum
area A Garden
area B Gallery
area C Hall
area D Gift Shop
area E Cafe
area F Dino Room
kind i block rose bush
kind v block vase
kind l sit long bench
kind p block plant
kind d block display case
kind g block long table
kind c sit chair
kind o block skeleton
grid Museum 8 8
F.. F.. F.. Dd3 C.. C.. Cp. C..
F.. F.. F.. Dd3 C.. C.. Cl1 C..
Fo. F.. D.. D.. C.. C.. Cl1 C..
F.. D.. D.. Dd2 B.. C.. Cl1 C..
D.. D.. D.. Dd2 B.. C.. E.. Eg4
D.. D.. D.. D.. Bv. Cp. Ec. Eg4
D.. D.. Ai. B.. B.. E.. E.. E..
A.. A.. A.. A.. Ai. A.. A.. A..
person A Anna f glasses
person B Ben m
person C Cora f hat,scarf
person D Dana f scarf
person E Eli m hat,scarf
person F Finn m hat
person G Gina f glasses
silent V Vanda f
clue A only beside o
clue A alone
clue B is border
clue C dir G -1 -1
clue C is line row g
clue D is line row v
clue E is line row d
clue F is in A
clue G is col 5
clue G offset E * -3
clue * group glasses not border
extra A is areacorner
extra B only beside p
extra C is line col o
extra D is not border
extra E is in A|C
extra E is line row l
extra F is beside i
extra G is in B|D
solution A=1:3:2 B=1:1:6 C=1:5:1 D=1:6:7 E=1:2:8 F=1:8:4 G=1:7:5 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 119,
    id: 'book-detective-12-120',
    tier: 'hard',
    size: '8x8',
    sha256: '2b2bbd1e39cfaeb93be24b491f85adbae3dd39ac7c3ff54d579038474e065915',
    text: '''
case book-detective-12-120
title The Precious Piggy Bank in the Gallery
setting museum
area A Dino Room
area B Gift Shop
area C Cafe
area D Gallery
area E Hall
area F Garden
kind o block skeleton
kind d block display case
kind v block vase
kind k block counter
kind p block plant
kind u block statue
grid Museum 8 8
A.. C.. C.. C.. C.. C.. Ck2 Ck2
A.. A.. C.. C.. C.. Cp. C.. C..
A.. A.. C.. C.. C.. C.. Cp. D..
A.. A.. A.. Ao. C.. Dv. D.. D..
E.. E.. E.. A.. B.. D.. D.. F..
E.. Eu. Bv. B.. B.. D.. Dv. Fp.
E.. E.. B.. B.. B.. D.. F.. F..
E.. B.. B.. Bd1 Bd1 B.. Fp. F..
person A Adam m hat,glasses,scarf
person B Bea f hat,scarf
person C Carl m scarf
person D Dan m hat
person E Eva f hat
person F Faye f
person G Gina f hat
silent V Vince m
clue A alonewith D
clue A is row 4
clue B with E
clue B is line col o
clue C is line row p
clue C is line col k
clue D is areacorner
clue E dir D 1 1
clue F is in A|F
clue G is line row k
clue G is beside p
extra A is in A|D
extra B is in A|B
extra C is in D|F
extra D is row 2
extra E is col 5
extra F is row 7
solution A=1:4:1 B=1:6:4 C=1:8:8 D=1:2:2 E=1:5:5 F=1:7:7 G=1:1:6 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 120,
    id: 'book-detective-12-112',
    tier: 'easy',
    size: '6x6',
    sha256: 'a665410815df8310a4e6ce101a1d695222af9d446e03e84c007de0bc49b4e964',
    text: '''
case book-detective-12-112
title The Precious Wallet in the Hall
setting museum
area A Gallery
area B Dino Room
area C Hall
area D Gift Shop
area E Garden
kind v block vase
kind o block skeleton
kind l sit long bench
kind d block display case
kind i block rose bush
kind n sit bench
grid Museum 6 6
E.. En. E.. E.. C.. C..
Ei. E.. E.. C.. Cd2 Cd2
E.. E.. Ei. Bo. B.. B..
D.. A.. A.. B.. B.. B..
D.. Av. B.. Bl1 Bl1 Bl1
Dd3 Dd3 B.. B.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Vicky f
clue A is beside l
clue A is col 6
clue B is row 1
clue B is beside d
clue C is beside i
clue D is beside v
clue E is row 3
extra C is row 2
extra E is in E
solution A=1:6:6 B=1:1:5 C=1:2:3 D=1:4:2 E=1:3:1 V=1:5:4
''',
  ),
];
