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
    id: 'book-detective-02-06',
    tier: 'tutorial',
    size: '4x4',
    sha256: '6dfb940efcefe1ab230227761dafa99e57b817c65c9c20c1fc74f147652b519a',
    text: '''
case book-detective-02-06
title The Missing Painting in the Cafe
setting beach
area A Pier
area B Cafe
area C Sea
kind l sit long bench
kind t block table
kind c sit chair
kind e sit raft
grid Beach 4 4
Al1 Al1 Al1 A..
A.. A.. A.. A..
Ce2 C.. C.. Bc.
Ce2 C.. C.. Bt.
person A Adam m
person B Ben m
person C Cora f
silent V Viola f
clue A is on l
clue B is on e
clue C is beside e
clue C is row 4
solution A=1:1:3 B=1:3:1 C=1:4:2 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 7,
    id: 'book-detective-02-07',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'f0b795ac3219ba1d33083170a17cc27ef485c860fcbf7567e0c7f37cae6de8db',
    text: '''
case book-detective-02-07
title The Missing Gold Coin in the Dunes
setting beach
area A Sand
area B Dunes
area C Cafe
kind j block beach ball
kind y block dune
kind o block long table
kind c sit chair
grid Beach 4 4
Aj. Co1 Co1 Cc.
A.. A.. C.. B..
Aj. A.. A.. B..
By. By. B.. B..
person A Adam m
person B Ben m
person C Carl m
silent V Vince m
clue A is beside y
clue B is row 3
clue C is on c
extra B is in A
solution A=1:4:3 B=1:3:2 C=1:1:4 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 8,
    id: 'book-detective-02-08',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'fe0aa868052c2ca47450b04bd0431f54f0dca6d312b567e89eb9d7b2b325e0b6',
    text: '''
case book-detective-02-08
title The Missing Diamond Ring in the Cafe
setting beach
area A Sand
area B Sea
area C Cafe
kind s block surfboard
kind e sit raft
kind o block long table
kind c sit chair
grid Beach 4 4
Co3 Co3 A.. As1
Cc. B.. B.. As1
C.. Be2 Be2 A..
C.. A.. A.. A..
person A Adam m
person B Ben m
person C Carl m
silent V Viola f
clue A is beside o
clue B is row 1
clue C is in B
extra C is on e
solution A=1:2:1 B=1:1:3 C=1:3:2 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 9,
    id: 'book-detective-02-09',
    tier: 'tutorial',
    size: '4x4',
    sha256: '90e0ee70809ad246629666654f52ddff40d444c68bbc6f50c38f8e87b201b287',
    text: '''
case book-detective-02-09
title The Missing Key in the Dunes
setting beach
area A Pier
area B Dunes
area C Sea
kind 3 sit deckchair
kind y block dune
kind e sit raft
grid Beach 4 4
B.. B.. C.. C..
B.. A3. C.. Ce1
By. A3. A.. Ce1
A.. A.. A.. A..
person A Anna f
person B Ben m
person C Cora f
silent V Val m
clue A is in B
clue B is on 3
clue C is beside e
clue C is col 3
extra A is col 1
solution A=1:1:1 B=1:3:2 C=1:2:3 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 10,
    id: 'book-detective-02-10',
    tier: 'easy',
    size: '5x5',
    sha256: 'ddb1187ad60d3f9a07c90db18aac0362ec9180627764b920603f32e028cda026',
    text: '''
case book-detective-02-10
title The Missing Piggy Bank in the Dunes
setting beach
area A Sea
area B Cafe
area C Dunes
area D Sand
kind x block big rock
kind n block counter
kind y block dune
kind s block surfboard
kind 3 sit deckchair
grid Beach 5 5
B.. D.. D.. Ds3 Ds3
B.. Bn2 D.. D.. D3.
B.. Bn2 D.. D.. D..
B.. A.. A.. A.. C..
A.. Ax1 Ax1 A.. Cy.
person A Adam m
person B Ben m
person C Cora f
person D Dana f
silent V Vanda f
clue A is in D
clue B is beside x
clue B is col 4
clue C is on 3
clue D is corner
extra A is row 3
solution A=1:3:3 B=1:5:4 C=1:2:5 D=1:1:1 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 11,
    id: 'book-detective-03-11',
    tier: 'easy',
    size: '5x5',
    sha256: 'f32a401a27d032fa5b2b6daa85d418a461cab4756e5a0a73b403e8e97960dd7b',
    text: '''
case book-detective-03-11
title The Lost Ruby in the Cave
setting forest
area A Clearing
area B Pines
area C Lake
area D Cave
kind p sit picnic blanket
kind e block pine tree
kind k block rock
kind a sit canoe
grid Forest 5 5
C.. Ca2 C.. D.. Dk.
C.. Ca2 C.. Ck. D..
C.. C.. C.. B.. Be.
A.. Ap1 C.. Be. B..
A.. Ap1 B.. B.. B..
person A Anna f
person B Ben m
person C Carl m
person D Dan m
silent V Val m
clue A is in D
clue B is corner
clue C is row 5
clue C is beside e
clue D is on p
extra B is col 1
solution A=1:2:5 B=1:1:1 C=1:5:4 D=1:4:2 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 12,
    id: 'book-detective-03-12',
    tier: 'easy',
    size: '5x5',
    sha256: '59d7492e061db2f37a189e574038be61aa5c3670ac8a87890b1177bd730d420f',
    text: '''
case book-detective-03-12
title The Lost Wallet in the Cave
setting forest
area A Pines
area B Cabin
area C Cave
area D Clearing
kind e block pine tree
kind d sit bed
kind k block rock
kind y block stalagmites
kind l sit log
grid Forest 5 5
A.. B.. B.. B.. D..
A.. B.. Bd1 Bd1 Dl.
A.. Ae. C.. Ck. C..
A.. A.. C.. C.. Cy2
Ae. A.. C.. C.. Cy2
person A Adam m
person B Ben m
person C Cora f
person D Dan m
silent V Vicky f
clue A is row 5
clue B is beside d
clue B is col 4
clue C is on d
clue D is beside y
extra D is beside k
solution A=1:5:2 B=1:1:4 C=1:2:3 D=1:3:5 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 13,
    id: 'book-detective-03-13',
    tier: 'easy',
    size: '6x6',
    sha256: 'c01dbb12a3902fab5203135e773dfc530d1d61239cfccc915abb79f089661032',
    text: '''
case book-detective-03-13
title The Lost Necklace in the Path
setting forest
area A Path
area B Lake
area C Cave
area D Cabin
area E Pines
kind f block fence
kind k block rock
kind o block long table
kind c sit chair
kind e block pine tree
grid Forest 6 6
D.. E.. E.. E.. Ee. E..
Dc. Do2 Ee. C.. C.. E..
D.. Do2 D.. C.. Ck. Ck.
B.. B.. Af1 Af1 Af1 A..
Bk. B.. B.. A.. A.. A..
B.. B.. B.. Bk. A.. A..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vicky f
clue A is corner
clue B is in C
clue C is row 3
clue C is beside k
clue D is beside e
clue E is in A
clue E is row 5
extra A is row 6
extra B is row 2
solution A=1:6:1 B=1:2:5 C=1:3:4 D=1:1:3 E=1:5:6 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 14,
    id: 'book-detective-03-14',
    tier: 'easy',
    size: '6x6',
    sha256: '985fba80c79521a345478fa67097eb49a4b32bbbf8102c7cacbbdbb6a1d2551e',
    text: '''
case book-detective-03-14
title The Lost Crown in the Cave
setting forest
area A Clearing
area B Lake
area C Pines
area D Cave
area E Path
kind k block rock
kind q block duck
kind s block reeds
kind e block pine tree
kind l sit log
kind u block bush
grid Forest 6 6
C.. D.. Dk. D.. E.. Eu.
C.. C.. B.. A.. Ak. A..
C.. Ce. Bq. A.. A.. Ak.
C.. Cl. Bs1 B.. B.. Bq.
Ce. C.. Bs1 Bs1 B.. B..
C.. C.. B.. B.. B.. B..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vince m
clue A is row 4
clue A is beside s
clue B is in C
clue B is row 1
clue C is beside k
clue D is in B
clue E is row 3
extra C is row 2
extra D is row 6
extra E is in A
solution A=1:4:4 B=1:1:1 C=1:2:6 D=1:6:3 E=1:3:5 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 15,
    id: 'book-detective-03-15',
    tier: 'normal',
    size: '6x6',
    sha256: '1895eb0370eb78453e6959e70b136c3bd0d16229cdfd8cdd9a94c53e662812a4',
    text: '''
case book-detective-03-15
title The Lost Pocket Watch in the Path
setting forest
area A Pines
area B Cabin
area C Lake
area D Path
area E Cave
kind e block pine tree
kind t block table
kind c sit chair
kind a sit canoe
kind k block rock
kind l sit log
grid Forest 6 6
E.. E.. E.. C.. C.. C..
E.. E.. El. E.. C.. Ca1
E.. E.. E.. E.. Ek. Ca1
A.. A.. A.. E.. Ek. E..
Ae. A.. B.. Bc. Bt. D..
B.. B.. B.. B.. Dk. D..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vlad m
clue A dir B -1 -1
clue A is on c
clue B is not in E
clue C only beside l
clue C is border
clue D is beside e
clue E is col 5
extra B is in D
solution A=1:5:4 B=1:6:6 C=1:1:3 D=1:4:1 E=1:2:5 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 16,
    id: 'book-detective-04-16',
    tier: 'easy',
    size: '5x5',
    sha256: '4eb475aadb34769c6e1592a0c8b9b91aa42b0019094634bdb42d084bf7738257',
    text: '''
case book-detective-04-16
title The Lost Painting in the Shop
setting city
area A Cafe
area B Street
area C Shop
area D Bank
kind t block table
kind c sit chair
kind a sit car
kind d block clothes rack
kind y block bank teller counter
grid City 5 5
Ac. D.. C.. C.. C..
At. Dy3 C.. C.. Cd2
A.. Dy3 Ct. C.. Cd2
D.. D.. Ba1 Ba1 B..
D.. B.. B.. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
silent V Vicky f
clue A is beside t
clue B is beside a
clue B is col 5
clue C is beside y
clue D is in A
extra A is in C
solution A=1:2:3 B=1:4:5 C=1:1:2 D=1:3:1 V=1:5:4
''',
  ),
  FrozenBookCase(
    number: 17,
    id: 'book-detective-04-17',
    tier: 'easy',
    size: '5x5',
    sha256: '82db242530a3ab0f99e47fb11ac7a9204206528b43404d6ad45e9745e94232d8',
    text: '''
case book-detective-04-17
title The Lost Gold Coin in the Shop
setting city
area A Street
area B Shop
area C Bank
area D Square
kind a sit car
kind s block shelf
kind y block bank teller counter
kind e block tree
grid City 5 5
C.. C.. D.. De. Bs.
C.. C.. Cy2 D.. Bs.
C.. C.. Cy2 C.. B..
A.. B.. B.. B.. B..
A.. Aa1 Aa1 A.. A..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
silent V Vera f
clue A is in D
clue B is beside y
clue C is col 5
clue D is in B
clue D is col 2
extra B is row 3
solution A=1:1:3 B=1:3:4 C=1:5:5 D=1:4:2 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 18,
    id: 'book-detective-04-18',
    tier: 'easy',
    size: '6x6',
    sha256: '6e23a12c8203b811609d8a234cfa7ef3a77e40331568a2f6d478a372d4305981',
    text: '''
case book-detective-04-18
title The Lost Diamond Ring in the Street
setting city
area A Cafe
area B Shop
area C Square
area D Bank
area E Street
kind o block long table
kind c sit chair
kind s block shelf
kind w block flower bed
kind m block lamp
kind y block bank teller counter
kind a sit car
kind i block bin
grid City 6 6
C.. C.. A.. Ac. Ei. E..
Cw2 Cw2 Ao1 Ao1 E.. E..
C.. Cw2 Bs. B.. E.. Ei.
C.. C.. C.. D.. Ea4 Ea4
C.. Cm. D.. Dy3 E.. E..
C.. C.. D.. Dy3 E.. E..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Vince m
clue A is beside i
clue B is row 5
clue C is row 1
clue C is corner
clue D is in C
clue D is row 3
clue E is in D
extra A is col 5
solution A=1:2:5 B=1:5:3 C=1:1:6 D=1:3:1 E=1:4:4 V=1:6:2
''',
  ),
  FrozenBookCase(
    number: 19,
    id: 'book-detective-04-19',
    tier: 'easy',
    size: '6x6',
    sha256: 'b8b8fe654d4fb823a4b601e255f358e84b95e334497f95ec07e219127a7eed30',
    text: '''
case book-detective-04-19
title The Lost Key in the Park
setting city
area A Bank
area B Shop
area C Park
area D Street
area E Square
kind y block bank teller counter
kind t block table
kind c sit chair
kind s block shelf
kind h block hedge
kind a sit car
kind m block lamp
grid City 6 6
A.. Ac. At. Ay1 Ay1 A..
C.. A.. A.. A.. A.. A..
C.. Em. E.. B.. Bs. B..
C.. C.. E.. E.. E.. E..
Ch2 E.. Em. D.. Da3 E..
Ch2 E.. E.. D.. Da3 D..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Vanda f
clue A is in D
clue A is col 4
clue B is beside m
clue C is beside h
clue D is on a
clue D is row 5
clue E is on c
extra B is col 3
solution A=1:6:4 B=1:3:3 C=1:4:1 D=1:5:5 E=1:1:2 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 20,
    id: 'book-detective-04-20',
    tier: 'normal',
    size: '6x6',
    sha256: 'c0fd97743c52a5f0896afd8f5224e9b5886b3943c8732fd9799c28f942ffb96a',
    text: '''
case book-detective-04-20
title The Lost Piggy Bank in the Park
setting city
area A Park
area B Shop
area C Bank
area D Street
area E Square
kind e block tree
kind d block clothes rack
kind y block bank teller counter
kind a sit car
kind i block bin
grid City 6 6
Ei. E.. D.. D.. D.. D..
B.. Bd1 B.. Di. D.. D..
A.. Bd1 Cy2 D.. D.. D..
A.. B.. Cy2 D.. D.. Da3
Ae. A.. C.. C.. D.. Da3
A.. A.. C.. C.. C.. Di.
open City 2 3 E door
open City 3 1 E door
open City 3 3 E door
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Viola f
clue A offset E * 1
clue A is line row a
clue B is corner
clue C is not beside d
clue C alone
clue D is front door
clue E with B
extra A is in D
extra C is in A
extra D is areacorner
extra E only beside i
extra E is line row d
solution A=1:5:5 B=1:1:6 C=1:6:1 D=1:2:3 E=1:3:4 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 21,
    id: 'book-detective-05-21',
    tier: 'easy',
    size: '5x5',
    sha256: 'd175b144e0e936117108246cdccbd77da33e30851e1edc065d5db871ccc1d118',
    text: '''
case book-detective-05-21
title The Hidden Ruby in the Orchard
setting farm
area A House
area B Orchard
area C Pond
area D Yard
kind c sit chair
kind w block wardrobe
kind x block apple tree
kind v block reeds
kind u block trough
grid Farm 5 5
C.. D.. D.. D.. D..
C.. D.. Du3 Du3 Aw1
C.. Cv2 Cv2 C.. Aw1
C.. Cv2 A.. A.. A..
B.. Bx. A.. A.. Ac.
person A Adam m
person B Bea f
person C Cora f
person D Dana f
silent V Vince m
clue A is on c
clue B is in C
clue B is row 4
clue C is row 2
clue D is beside v
extra D is row 3
solution A=1:5:5 B=1:4:1 C=1:2:2 D=1:3:4 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 22,
    id: 'book-detective-05-22',
    tier: 'easy',
    size: '5x5',
    sha256: '11d263ea2973b66d5f8d6cbf7ac93dbd957383bfb1d852c45bf7aebcd0fd9dd8',
    text: '''
case book-detective-05-22
title The Hidden Wallet in the Barn
setting farm
area A House
area B Pond
area C Barn
area D Field
kind t block table
kind c sit chair
kind k block rock
kind u block trough
kind h sit hay bale
grid Farm 5 5
Ac. A.. A.. A.. A..
At. A.. A.. D.. D..
C.. Cu1 C.. D.. D..
C.. Cu1 Bk. B.. Dh.
C.. B.. B.. Bk. B..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
silent V Vlad m
clue A is in B
clue B is col 3
clue B is in A
clue C is on h
clue D is on c
extra A is row 5
solution A=1:5:2 B=1:2:3 C=1:4:5 D=1:1:1 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 23,
    id: 'book-detective-05-23',
    tier: 'easy',
    size: '6x6',
    sha256: '0a9bbf3251485dc449f044ddae712993be62a5a21cf9599e7f0f5b08ace53639',
    text: '''
case book-detective-05-23
title The Hidden Necklace in the House
setting farm
area A Field
area B House
area C Barn
area D Yard
area E Orchard
kind a sit tractor
kind c sit chair
kind g block pig
kind n sit wagon
kind x block apple tree
seat a
grid Farm 6 6
Ex. B.. Bc. B.. Aa1 A..
E.. Ex. E.. A.. Aa1 A..
E.. E.. E.. A.. A.. A..
E.. Dn3 C.. Ca2 Ca2 C..
D.. Dn3 C.. C.. C.. C..
D.. D.. D.. D.. Cg. C..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Viola f
clue A is beside a
clue A is col 3
clue B is beside c
clue B is col 2
clue C is in E
clue C is row 3
clue D is in D
clue E is in A
extra D is row 6
extra E is col 6
solution A=1:4:3 B=1:1:2 C=1:3:1 D=1:6:4 E=1:2:6 V=1:5:5
''',
  ),
  FrozenBookCase(
    number: 24,
    id: 'book-detective-05-24',
    tier: 'easy',
    size: '6x6',
    sha256: '0b45c9e6ccc6826b9690b77cd4e2f1a6947971cc466181d7a6d167da79920214',
    text: '''
case book-detective-05-24
title The Hidden Crown in the Orchard
setting farm
area A Orchard
area B House
area C Barn
area D Yard
area E Field
kind x block apple tree
kind f block fence
kind w block wardrobe
kind c sit chair
kind o block cow
kind h sit hay bale
kind n sit wagon
grid Farm 6 6
A.. A.. A.. Af1 Af1 Af1
E.. E.. B.. A.. A.. A..
En3 En3 B.. Ax. A.. Dh.
C.. E.. B.. B.. B.. D..
C.. Eo. E.. E.. Bw2 Bw2
Co. E.. E.. B.. B.. Bc.
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vera f
clue A is beside c
clue B is on h
clue C is in B
clue C is row 2
clue D is corner
clue E is row 5
extra E is in E
solution A=1:6:5 B=1:3:6 C=1:2:3 D=1:1:1 E=1:5:4 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 25,
    id: 'book-detective-05-25',
    tier: 'normal',
    size: '6x6',
    sha256: '748e98b40695c8243920d7c75d694685ce77e1a22c80e1ce63c0f9d7612eee10',
    text: '''
case book-detective-05-25
title The Hidden Pocket Watch in the Yard
setting farm
area A House
area B Pond
area C Barn
area D Yard
area E Orchard
kind c sit chair
kind v block reeds
kind u block trough
kind x block apple tree
grid Farm 6 6
E.. Ex. E.. E.. Cu2 Cu2
Ex. A.. E.. E.. C.. C..
A.. A.. A.. Ac. D.. D..
B.. B.. B.. B.. D.. D..
B.. B.. B.. Bv1 D.. Du3
B.. B.. B.. Bv1 Bv1 Du3
open Farm 2 2 E door
open Farm 2 6 S door
person A Adam m
person B Bea f
person C Carl m
person D Dana f
person E Eli m
silent V Vera f
clue A is in D
clue B is row 4
clue B is beside v
clue C dir D 0 1
clue C is front door
clue D alone
clue E is line col v
extra A is col 6
extra C is row 2
extra D is areacorner
extra D is in E
extra E is not border
extra E is line col u
solution A=1:3:6 B=1:4:4 C=1:2:2 D=1:1:1 E=1:5:5 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 26,
    id: 'book-detective-06-26',
    tier: 'normal',
    size: '6x6',
    sha256: '097dcb98f2ef82686e85bcb809470be18e678e370ef7bd672ca54b5213ae991e',
    text: '''
case book-detective-06-26
title The Hidden Painting in the Classroom
setting school
area A Classroom
area B Gym
area C Yard
area D Canteen
area E Hall
kind d block desk
kind c sit chair
kind m sit mat
kind n sit bench
kind l block long table
kind t block table
grid School 6 6
E.. Ec. Et. D.. D.. D..
Ad. E.. D.. D.. D.. D..
Ac. B.. D.. Dl1 Dl1 Dc.
A.. B.. Bm. C.. C.. C..
A.. B.. B.. C.. C.. C..
A.. A.. A.. Cn. Cn. C..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Victor m
clue A dir E -1 -1
clue B is in C
clue B is not beside n
clue C offset A 2 *
clue D is line row m
clue D is col 1
clue E is areacorner
extra A is in E
extra A is line row t
extra B is border
extra C is line col t
extra C is in D
extra E is row 6
solution A=1:1:2 B=1:5:6 C=1:3:3 D=1:4:1 E=1:6:4 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 27,
    id: 'book-detective-06-27',
    tier: 'normal',
    size: '6x6',
    sha256: 'd11e1bcf5bb1ef4b4c7f0319aae0f92a8e911f9a4174013f16b274f2727f5779',
    text: '''
case book-detective-06-27
title The Hidden Gold Coin in the Gym
setting school
area A Hall
area B Library
area C Gym
area D Canteen
area E Yard
kind a block clothes rack
kind q block bookshelf
kind m sit mat
kind l block long table
kind c sit chair
kind n sit bench
grid School 6 6
En. D.. D.. B.. Bq. C..
E.. D.. D.. B.. Bq. C..
E.. D.. D.. B.. B.. C..
E.. Dc. D.. Cm. C.. C..
E.. Dl2 A.. A.. A.. A..
D.. Dl2 A.. A.. Aa1 Aa1
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Vanda f
clue A only on n
clue B is row 3
clue C offset D * -2
clue C is in D
clue D is line col q
clue E is line row c
extra B is not border
extra C is line row q
extra E is line col a
solution A=1:1:1 B=1:3:2 C=1:2:3 D=1:5:5 E=1:4:6 V=1:6:4
''',
  ),
  FrozenBookCase(
    number: 28,
    id: 'book-detective-06-28',
    tier: 'normal',
    size: '7x7',
    sha256: '8acf5265cdfc17c32fa84f7c322d9a3c7884479fe4386a1cc38cda991543a6c3',
    text: '''
case book-detective-06-28
title The Hidden Diamond Ring in the Classroom
setting school
area A Yard
area B Classroom
area C Hall
area D Canteen
area E Library
area F Gym
kind n sit bench
kind e block tree
kind d block desk
kind c sit chair
kind q block bookshelf
kind x block serving counter
kind t block table
kind m sit mat
grid School 7 7
E.. Eq. A.. A.. A.. An. An.
A.. A.. A.. A.. D.. D.. Ae.
A.. Ae. Dt. Dc. D.. D.. D..
C.. Bd. Bc. B.. Dx1 Dx1 D..
C.. F.. F.. Fm. D.. D.. D..
C.. F.. F.. F.. Fm. F.. D..
Cq. F.. F.. F.. F.. F.. F..
person A Anna f
person B Bea f
person C Cora f
person D Dan m
person E Eva f
person F Faye f
silent V Viola f
clue A with E
clue B is line row x
clue C offset B 3 *
clue C is line col d
clue D dir A -1 1
clue D only beside c
clue E is not beside m
clue E is col 4
clue F only beside e
extra A is line col t
extra A is line col c
extra B is areacorner
extra C is in F
extra E is not border
extra F is border
solution A=1:6:3 B=1:4:1 C=1:7:2 D=1:3:5 E=1:5:4 F=1:1:7 V=1:2:6
''',
  ),
  FrozenBookCase(
    number: 29,
    id: 'book-detective-06-29',
    tier: 'normal',
    size: '7x7',
    sha256: '2e83e219989d0bf254085ee3fc2a7fa70e7c861312ff4ee41d5e23beb7fc0afd',
    text: '''
case book-detective-06-29
title The Hidden Key in the Gym
setting school
area A Yard
area B Library
area C Gym
area D Classroom
area E Canteen
area F Hall
kind i block bin
kind o block bookcase
kind v block volleyball net
kind d block desk
kind c sit chair
kind l block long table
kind t block table
grid School 7 7
F.. F.. Fc. F.. C.. C.. C..
F.. E.. E.. Fc. Cv2 C.. C..
E.. E.. Dc. Dd. Cv2 C.. C..
E.. El3 El3 C.. Cv2 C.. C..
E.. Ec. E.. Ai. A.. Ai. A..
E.. Ec. E.. B.. B.. B.. A..
E.. Et. B.. Bo1 Bo1 B.. A..
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Finn m
silent V Vlad m
clue A offset E * 2
clue A with F
clue B is border
clue B is beside i
clue C dir D 1 1
clue D is in B
clue E is line row c
clue F is on c
extra A is row 2
extra C is line col i
extra C is areacorner
extra D is line col o
extra E is line col c
extra E is col 2
extra F is line col l
extra F is col 3
solution A=1:2:4 B=1:5:7 C=1:7:6 D=1:6:5 E=1:3:2 F=1:1:3 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 30,
    id: 'book-detective-06-30',
    tier: 'hard',
    size: '7x7',
    sha256: 'c1d701396df76d165606a39a376b4ccb48cb786578b48d9d7cb2e3615bbea9b8',
    text: '''
case book-detective-06-30
title The Hidden Piggy Bank in the Gym
setting school
area A Canteen
area B Library
area C Yard
area D Classroom
area E Hall
area F Gym
kind t block table
kind c sit chair
kind o block bookcase
kind q block bookshelf
kind d block desk
kind h block hedge
kind a block clothes rack
kind m sit mat
grid School 7 7
E.. E.. E.. E.. E.. B.. B..
E.. E.. E.. E.. Bd. B.. B..
Eq. Ea3 Ea3 E.. Bc. Bc. B..
F.. E.. Fm. Fm. B.. Bq. Bo1
F.. F.. F.. F.. B.. B.. Bo1
Ac. Dd. Ch2 Ch2 B.. B.. Bq.
At. Dc. C.. C.. B.. B.. B..
open School 5 5 W door
open School 6 1 N door
open School 7 1 E door
open School 6 3 W door
open School 7 5 W door
person A Anna f
person B Ben m
person C Carl m
person D Dana f hat
person E Eva f
person F Finn m hat,glasses,scarf
silent V Vlad m
clue A notwith E
clue B is not on c
clue C offset D 1 *
clue D dir B -1 -1
clue D is front door
clue E is beside q
clue F is beside d
extra A is in B|F
extra A is in A|F
extra B is in A|B
extra B is corner
extra C is not border
extra C is line row c
extra D is in C|F
extra E is line col q
extra E is line col c
extra F is in B|C
solution A=1:4:3 B=1:7:7 C=1:6:6 D=1:5:4 E=1:2:1 F=1:3:5 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 31,
    id: 'book-detective-07-31',
    tier: 'normal',
    size: '6x6',
    sha256: '069dfc14cbdee74116af8247d02d8c3b37725be924d9ef90f1f0baa4f03b625a',
    text: '''
case book-detective-07-31
title The Secret Ruby in the Second Class
setting train
area A Sleeper
area B Engine
area C Dining Car
area D Luggage Car
area E Second Class
kind x sit bunk berth
kind i block control desk
kind t block table
kind z block luggage rack
kind c sit seat
grid Train 6 6
Bi. C.. C.. C.. A.. Ax1
B.. C.. Ct. Ct. A.. Ax1
B.. C.. E.. Ec. E.. A..
B.. C.. Dz. D.. D.. D..
B.. C.. D.. D.. D.. D..
D.. D.. D.. D.. Dz. D..
open Train 1 3 N window
open Train 6 3 S window
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Vanda f
clue A is not in D
clue B only on c
clue C offset E 1 *
clue C only beside x
clue D offset A 1 *
clue D is front window
clue E is line row x
extra A is in B
extra C is col 5
extra E is col 2
solution A=1:5:1 B=1:3:4 C=1:2:5 D=1:6:3 E=1:1:2 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 32,
    id: 'book-detective-07-32',
    tier: 'normal',
    size: '6x6',
    sha256: '27f40f5283f6de60250d9de77aedb94c011cd65e2ccff36dbec437315614a576',
    text: '''
case book-detective-07-32
title The Secret Wallet in the Luggage Car
setting train
area A Dining Car
area B Second Class
area C First Class
area D Engine
area E Luggage Car
kind t block table
kind y sit seat pair table
kind z block luggage rack
kind c sit seat
kind i block control desk
kind q block control console
kind l block suitcase
grid Train 6 6
Di. D.. Dq2 E.. El. Cc.
D.. D.. Dq2 E.. E.. C..
D.. D.. D.. At. A.. C..
Dq3 Dq3 D.. B.. B.. B..
D.. D.. Dc. B.. By1 By1
D.. D.. D.. Bz. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dan m
person E Eva f
silent V Vanda f
clue A only beside i
clue B offset E * 2
clue B is row 5
clue C is line row z
clue C is line col c
clue D only on c
clue E is not beside c
extra B is line row c
extra E is row 3
extra E only beside q
solution A=1:2:1 B=1:5:4 C=1:6:3 D=1:1:6 E=1:3:2 V=1:4:5
''',
  ),
  FrozenBookCase(
    number: 33,
    id: 'book-detective-07-33',
    tier: 'normal',
    size: '7x7',
    sha256: '20e4b61909b63d2f03294434b6c353f3d3e7262c716dfe2d2370ac501f37008f',
    text: '''
case book-detective-07-33
title The Secret Necklace in the First Class
setting train
area A Luggage Car
area B Engine
area C Dining Car
area D Second Class
area E Sleeper
area F First Class
kind l block suitcase
kind i block control desk
kind q block control console
kind t block table
kind g block long table
kind c sit seat
kind x sit bunk berth
kind h block clothes rack
grid Train 7 7
C.. C.. A.. A.. Al. Al. A..
C.. C.. C.. C.. A.. Dc. D..
C.. Ct. Cg2 Cg2 B.. B.. D..
E.. E.. B.. B.. Bi. B.. B..
E.. E.. F.. F.. F.. B.. B..
E.. E.. E.. Fc. F.. Bq1 Bq1
Ex3 Ex3 E.. F.. Fh4 Fh4 B..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eli m
person F Finn m
silent V Vera f
clue A alone
clue B with F
clue C is row 1
clue D is line col g
clue D is areacorner
clue E is line row x
clue E is corner
clue F is on c
extra A is in D
extra A is row 2
extra B is not border
extra B is line col i
extra C is in C
extra D is col 3
solution A=1:2:6 B=1:5:5 C=1:1:2 D=1:4:3 E=1:7:7 F=1:6:4 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 34,
    id: 'book-detective-07-34',
    tier: 'normal',
    size: '7x7',
    sha256: '414c7aaf6c98c4bb057027493468342007967d7cdd67be224a361a226621d949',
    text: '''
case book-detective-07-34
title The Secret Crown in the Luggage Car
setting train
area A First Class
area B Dining Car
area C Engine
area D Luggage Car
area E Second Class
area F Sleeper
kind y sit seat pair table
kind t block table
kind c sit seat
kind g block long table
kind f block serving trolley
kind i block control desk
kind l block suitcase
kind x sit bunk berth
grid Train 7 7
A.. B.. B.. Fx3 Fx3 F.. F..
A.. B.. B.. B.. B.. E.. E..
A.. Bf. Bg2 Bg2 B.. B.. Ec.
A.. C.. C.. A.. Bf. B.. B..
A.. Ci. C.. At. Ac. Ac. A..
A.. A.. A.. A.. D.. Ay1 Ay1
A.. At. A.. D.. D.. Dl. A..
open Train 2 5 N door
open Train 2 7 N door
open Train 3 3 S door
open Train 5 4 W door
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Faye f
silent V Vera f
clue A is line col c
clue A is not in D
clue B is front door
clue C is beside g
clue D is on y
clue E offset B * 3
clue E is not in F
clue F is beside i
extra A is in F
extra B is col 3
extra C is line col g
extra E is line col y
solution A=1:1:5 B=1:5:3 C=1:2:4 D=1:6:7 E=1:3:6 F=1:4:2 V=1:7:1
''',
  ),
  FrozenBookCase(
    number: 35,
    id: 'book-detective-07-35',
    tier: 'hard',
    size: '7x7',
    sha256: '734c0853e1667ef1c70778158843b81c6b64c00631ae8fb05a03b50a07869a53',
    text: '''
case book-detective-07-35
title The Secret Pocket Watch in the Luggage Car
setting train
area A Second Class
area B First Class
area C Sleeper
area D Dining Car
area E Luggage Car
area F Engine
kind c sit seat
kind y sit seat pair table
kind l block suitcase
kind x sit bunk berth
kind r block dining table
kind z block luggage rack
kind n sit mail sacks
kind i block control desk
grid Train 7 7
Cx2 Cx2 C.. C.. D.. D.. D..
Al. C.. C.. C.. Dr. Dr. D..
Ac. A.. C.. C.. Ez. E.. D..
A.. A.. E.. E.. E.. E.. Fi.
A.. Ay1 Ay1 En3 En3 F.. Fi.
A.. Ac. A.. A.. F.. F.. Bc.
A.. A.. A.. F.. F.. F.. B..
person A Adam m hat,scarf
person B Bea f hat,scarf
person C Carl m scarf
person D Dan m hat,glasses,scarf
person E Eli m
person F Faye f
silent V Victor m
clue A notwith F
clue A is in E|F
clue B is line col y
clue B is not border
clue C dir A 1 0
clue D only on c
clue D is in B|D
clue E notwith C
clue E is row 7
clue E is beside c
clue F others hat 1
clue * count 1 on n
extra A is in E
extra B is in C|D
extra C is in A|E
extra C is in D|E
extra F is in C
extra F is border
solution A=1:3:6 B=1:2:3 C=1:5:5 D=1:6:7 E=1:7:2 F=1:1:4 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 36,
    id: 'book-detective-08-36',
    tier: 'normal',
    size: '6x6',
    sha256: 'a42ddaaf7747c2de5b98ae88a94f9ab6ef330455f07fb730d2491400df0d0ef0',
    text: '''
case book-detective-08-36
title The Secret Painting in the Hold
setting ship
area A Deck
area B Hold
area C Bridge
area D Galley
area E Bow
kind k block crate
kind x block ship wheel
kind e block corner counter
kind n sit long bench
grid Ship 6 6
B.. E.. En2 En2 En2 E..
B.. B.. C.. C.. E.. E..
B.. B.. C.. C.. E.. E..
Bk. De1 C.. C.. Cx. Cx.
De1 De1 D.. C.. C.. A..
D.. D.. D.. D.. A.. Ak.
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Vera f
clue A is beside e
clue B dir D 0 1
clue B alone
clue C is line row x
clue C is not beside x
clue D is beside k
clue E is line col k
extra A is line row k
extra B only on n
extra E is line col x
extra E is areacorner
solution A=1:6:2 B=1:1:5 C=1:4:3 D=1:3:1 E=1:5:6 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 37,
    id: 'book-detective-08-37',
    tier: 'normal',
    size: '6x6',
    sha256: 'a37bb0cda279d0974ca055c928d3611b899649c6386b8adbeecc2bdbc7f63c85',
    text: '''
case book-detective-08-37
title The Secret Gold Coin in the Bridge
setting ship
area A Bridge
area B Hold
area C Deck
area D Bow
area E Cabin
kind x block ship wheel
kind k block crate
kind n sit long bench
kind p sit rope coil
kind b sit bed
grid Ship 6 6
Ax. A.. A.. A.. A.. A..
D.. A.. A.. A.. A.. C..
D.. Dp. Ax. C.. C.. C..
D.. Dp. D.. C.. C.. Cn1
D.. D.. E.. C.. C.. Cn1
Bk. B.. E.. Eb2 Eb2 Cn1
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vera f
clue A is col 4
clue B with D
clue C is beside x
clue D offset B 3 *
clue E is on p
extra A is line col b
extra A is in A
extra B is line row p
extra B is line row x
extra D is areacorner
extra D is line row b
solution A=1:1:4 B=1:3:5 C=1:2:3 D=1:6:6 E=1:4:2 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 38,
    id: 'book-detective-08-38',
    tier: 'normal',
    size: '7x7',
    sha256: '4f0daf04541d95f58126aa30d9aa1ec236836cba556456966533062889e0afcc',
    text: '''
case book-detective-08-38
title The Secret Diamond Ring in the Bridge
setting ship
area A Galley
area B Hold
area C Deck
area D Bow
area E Cabin
area F Bridge
kind e block corner counter
kind t block table
kind c sit chair
kind l block barrel
kind p sit rope coil
kind y sit deckchair
kind b sit bed
kind r sit rug
kind x block ship wheel
grid Ship 7 7
A.. A.. A.. A.. Ac. D.. D..
A.. A.. Ae1 Ae1 At. D.. Dp.
F.. A.. Ae1 A.. B.. D.. D..
F.. E.. E.. Er. Bl. D.. Cp.
Fx. E.. Eb2 Eb2 D.. Dy. C..
Fx. E.. Dy. D.. D.. D.. D..
F.. E.. E.. D.. D.. Dp. D..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
person F Faye f
silent V Vanda f
clue A alone
clue A is line col e
clue B is beside c
clue C dir E 1 -1
clue D is beside p
clue E is line col t
clue F with D
clue F is row 5
extra A is line row p
extra C only beside x
extra D is line col p
extra D is line row e
extra E is line row y
extra F is line row b
solution A=1:4:3 B=1:1:4 C=1:7:1 D=1:3:7 E=1:6:5 F=1:5:6 V=1:2:2
''',
  ),
  FrozenBookCase(
    number: 39,
    id: 'book-detective-08-39',
    tier: 'normal',
    size: '7x7',
    sha256: 'c4a416d3210dd602434f7a8b5a011208b5e342e6485df9b8e76be8b422578d44',
    text: '''
case book-detective-08-39
title The Secret Key in the Cabin
setting ship
area A Bow
area B Galley
area C Deck
area D Hold
area E Cabin
area F Bridge
kind p sit rope coil
kind e block corner counter
kind l block barrel
kind y sit deckchair
kind j block cargo pallet
kind b sit bed
kind x block ship wheel
grid Ship 7 7
B.. B.. B.. B.. E.. Eb3 E..
B.. B.. Be1 Be1 E.. Eb3 E..
B.. C.. C.. Be1 Fx. F.. F..
C.. C.. C.. C.. C.. F.. F..
Cy. C.. Cl. D.. Dj2 A.. Ap.
D.. D.. D.. D.. Dj2 D.. D..
D.. D.. Dl. D.. D.. D.. Dl.
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eva f
person F Faye f
silent V Vera f
clue A is line col l
clue A is in D
clue B dir F 0 1
clue B is row 2
clue C is not border
clue C alone
clue D is line row b
clue E is beside p
clue F dir C 1 -1
clue F is line col e
extra B is beside b
extra C is line col x
extra D is border
extra D is in B
extra F is beside l
solution A=1:6:3 B=1:2:7 C=1:4:5 D=1:1:2 E=1:5:6 F=1:7:4 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 40,
    id: 'book-detective-08-40',
    tier: 'hard',
    size: '7x7',
    sha256: 'def3b2e5bbc1989d40b4fc3687321c9819701e81b85b7d53800c023e3aa48d12',
    text: '''
case book-detective-08-40
title The Secret Piggy Bank in the Deck
setting ship
area A Hold
area B Cabin
area C Bow
area D Galley
area E Deck
area F Bridge
kind l block barrel
kind b sit bed
kind t block table
kind c sit chair
kind r sit rug
kind e block corner counter
kind k block crate
kind x block ship wheel
grid Ship 7 7
Ek. E.. E.. D.. D.. De2 De2
C.. C.. Al. A.. D.. D.. De2
C.. Cl. B.. D.. D.. D.. Dc.
C.. Cl. B.. F.. Fx. B.. D..
B.. Bc. B.. B.. B.. Br. B..
B.. Bt. B.. B.. B.. B.. Bt.
B.. Bb1 Bb1 B.. B.. Br. Bc.
person A Adam m scarf
person B Ben m hat
person C Carl m
person D Dana f
person E Eva f
person F Faye f
silent V Vicky f
clue A only beside t
clue B is line col x
clue C is row 6
clue D is row 1
clue E is beside c
clue E is line row x
clue F is not beside l
clue * count 1 on b
extra A is line col l
extra A is line col t
extra B is in B|C
extra B is line row c
extra C is not border
extra D is areacorner
extra F is line row e
extra F is in C|D
solution A=1:7:2 B=1:5:5 C=1:6:4 D=1:1:3 E=1:4:7 F=1:2:1 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 41,
    id: 'book-detective-09-41',
    tier: 'hard',
    size: '7x7',
    sha256: '937315f98d735001903fba8650a3bf204dd528a8098bd90a8c9537cf0d6bcc61',
    text: '''
case book-detective-09-41
title The Forgotten Ruby in the Fire Ring
setting camp
area A Field
area B Woods
area C Tents
area D Kitchen
area E Fire Ring
area F Lake
kind o block long table
kind t block table
kind e block tree
kind d block fence
kind n sit tent
kind i block log pile
kind r block kitchen worktop
kind f block campfire
kind x sit swim ring
grid Camp 7 7
B.. B.. B.. Ef. F.. F.. F..
Bd2 Bd2 Bd2 E.. E.. F.. F..
B.. B.. Be. A.. C.. Fx. C..
B.. B.. A.. A.. C.. C.. C..
Dr4 D.. At. A.. C.. Ci3 C..
Dr4 D.. A.. Ao1 C.. Ci3 C..
D.. D.. A.. Ao1 C.. Ci3 Cn.
person A Anna f hat,glasses
person B Bea f
person C Carl m
person D Dana f
person E Eva f hat
person F Faye f
silent V Val m
clue A is not beside i
clue B offset F 1 *
clue B with C
clue C is in A|E
clue D is line row x
clue E is col 5
clue E is not border
clue F is line row t
extra A is in B|F
extra A is in D|F
extra B is in A|B
extra C is line col o
extra C is in A|F
extra D is in C|E
extra E is areacorner
extra F is in A|D
solution A=1:1:6 B=1:6:3 C=1:4:4 D=1:3:7 E=1:2:5 F=1:5:2 V=1:7:1
''',
  ),
  FrozenBookCase(
    number: 42,
    id: 'book-detective-09-42',
    tier: 'hard',
    size: '7x7',
    sha256: '546bd176f9c6aaed46571f92ead1bfcca6cc35318c6aaf2598002e674a3410b2',
    text: '''
case book-detective-09-42
title The Forgotten Wallet in the Kitchen
setting camp
area A Woods
area B Kitchen
area C Field
area D Fire Ring
area E Lake
area F Tents
kind y block pine tree
kind r block kitchen worktop
kind z block hedge
kind 0 sit camp chair
kind f block campfire
kind a sit boat
kind b sit canoe
kind w block duck
kind n sit tent
grid Camp 7 7
C.. C.. C.. C.. C.. Br1 B..
C.. Cz2 C0. C.. C.. Br1 B..
C.. Cz2 Cz2 E.. E.. E.. E..
C.. C.. Ew. Ew. E.. E.. E..
C.. C.. E.. E.. E.. Eb4 Eb4
F.. A.. Ay. A.. E.. E.. E..
Fn. Df. D.. A.. E.. Ea3 Ea3
person A Adam m hat
person B Bea f
person C Carl m
person D Dana f hat
person E Eva f scarf
person F Finn m hat,glasses,scarf
silent V Vicky f
clue A is in C|F
clue A alone
clue B only beside r
clue C offset B -1 *
clue D is line row z
clue D is col 5
clue E is not in E
clue F is in A|D
clue * group scarf not border
clue * count 0 on b
extra A is in A|F
extra C is beside 0
extra E is in C
extra E is line col f
extra F is in A
extra F is line col w
solution A=1:7:1 B=1:2:7 C=1:1:3 D=1:3:5 E=1:5:2 F=1:6:4 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 43,
    id: 'book-detective-09-43',
    tier: 'hard',
    size: '8x8',
    sha256: '0e0eb5d5604e400ccd5cdc3da6aeae5700a1a1799e436c57a54d59142cbd3057',
    text: '''
case book-detective-09-43
title The Forgotten Necklace in the Kitchen
setting camp
area A Field
area B Lake
area C Woods
area D Tents
area E Fire Ring
area F Kitchen
kind 0 sit camp chair
kind s block reeds
kind w block duck
kind e block tree
kind k block rock
kind n sit tent
kind f block campfire
kind p sit picnic blanket
kind r block kitchen worktop
kind c sit chair
grid Camp 8 8
Ce. C.. Ck. Fr3 B.. B.. B.. B..
C.. C.. C.. Fr3 B.. B.. B.. B..
C.. C.. C.. F.. F.. B.. Bs1 Bs1
Ce. C.. Ef. F.. F.. Fc. Bw. Bs1
A0. E.. E.. F.. F.. F.. B.. B..
A.. E.. E.. E.. E.. F.. B.. Bw.
D.. D.. E.. Ep2 E.. E.. E.. B..
Dn. D.. E.. Ep2 E.. E.. E.. E..
person A Anna f hat
person B Bea f hat
person C Cora f hat
person D Dana f
person E Eva f
person F Finn m
person G Gina f
silent V Vince m
clue A is col 2
clue A is not beside k
clue B offset E 3 *
clue C is in D|F
clue D is line row s
clue E is in F
clue E alonewith F G
clue F offset G 1 *
clue G is col 5
extra A is not border
extra B only beside w
extra B is border
extra C is line col 0
extra D is in C
extra D is areacorner
extra E is line col p
extra F is row 6
extra F is in B|F
extra G is in A|F
solution A=1:2:2 B=1:7:8 C=1:8:1 D=1:3:3 E=1:4:4 F=1:6:6 G=1:5:5 V=1:1:7
''',
  ),
  FrozenBookCase(
    number: 44,
    id: 'book-detective-09-44',
    tier: 'hard',
    size: '8x8',
    sha256: 'ff1a52d1851f9db0208e1050d32d5cadc1f550b71d73e74fe790dbb3ebf3c8b3',
    text: '''
case book-detective-09-44
title The Forgotten Crown in the Field
setting camp
area A Tents
area B Fire Ring
area C Lake
area D Kitchen
area E Woods
area F Field
kind n sit tent
kind p sit picnic blanket
kind 0 sit camp chair
kind f block campfire
kind k block rock
kind h sit raft
kind r block kitchen worktop
kind y block pine tree
grid Camp 8 8
D.. Dr4 D.. A.. A.. A.. F0. F..
D.. Dr4 A.. An. A.. C.. C.. F..
A.. A.. A.. A.. A.. C.. C.. C..
A.. A.. A.. Ap1 Ap1 C.. Ch3 Ch3
B.. A.. A.. An. A0. A.. C.. C..
B.. B.. Bf. B.. B.. B.. E.. Ey.
B.. B.. B.. B.. B.. B.. E.. E..
Bp2 Bp2 B.. B.. Bk. B.. E.. E..
person A Anna f hat
person B Bea f hat
person C Carl m hat,scarf
person D Dan m hat,glasses
person E Eva f hat
person F Finn m hat,glasses
person G Gus m hat,glasses,scarf
silent V Victor m
clue A is in B|F
clue B only beside k
clue C dir A 1 0
clue D is on h
clue D others m 1
clue E is in D|E
clue F dir E -1 1
clue F is line col n
clue G is not border
clue G is row 3
clue * count 1 on p
extra A is in B|E
extra A is row 6
extra B is line col p
extra C is border
extra C is in B
extra E is beside r
extra E is col 1
extra F is in A|C
extra G is in C|D
solution A=1:6:6 B=1:7:5 C=1:8:2 D=1:4:8 E=1:2:1 F=1:1:4 G=1:3:7 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 45,
    id: 'book-detective-09-45',
    tier: 'expert',
    size: '8x8',
    sha256: '0bc152a001a88047fa303f4531629caf2acda8728a36ecead0081539e306e585',
    text: '''
case book-detective-09-45
title The Forgotten Pocket Watch in the Kitchen
setting camp
area A Lake
area B Tents
area C Fire Ring
area D Kitchen
area E Field
area F Woods
kind a sit boat
kind x sit swim ring
kind n sit tent
kind i block log pile
kind f block campfire
kind r block kitchen worktop
kind c sit chair
kind v block volleyball net
kind y block pine tree
grid Camp 8 8
Ev4 E.. Dc. D.. D.. D.. D.. D..
Ev4 E.. E.. E.. D.. Dr3 D.. D..
Ev4 E.. F.. Fy. D.. Dr3 D.. A..
E.. Fy. F.. F.. A.. Ax. A.. A..
Bi2 B.. F.. A.. A.. A.. A.. Ax.
Bi2 B.. B.. Aa1 Aa1 A.. A.. C..
Bi2 B.. B.. A.. C.. C.. C.. C..
B.. Bn. B.. B.. Cf. C.. C.. C..
person A Adam m glasses
person B Ben m hat
person C Cora f hat,scarf
person D Dana f glasses
person E Eva f hat
person F Finn m
person G Gina f glasses
silent V Vera f
clue A offset E * -2
clue A dist F 8
clue B is in B|C
clue B is line col r
clue C is row 3
clue D is line col f
clue E alonewith C D
clue F is not in E
clue G is line col v
clue * count 1 on x
extra A is beside i
extra C is in B|D
extra D is in D
extra D is beside r
extra E is not sees v
extra E is not sees i
extra F is in A|C
extra F is in A|B
solution A=1:7:2 B=1:8:6 C=1:3:7 D=1:2:5 E=1:1:4 F=1:5:8 G=1:4:1 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 46,
    id: 'book-detective-10-46',
    tier: 'hard',
    size: '7x7',
    sha256: 'de3eaaf47003382f42ebd1383ff2db5347f8f8d0010221f9616ad83e31406670',
    text: '''
case book-detective-10-46
title The Forgotten Painting in the Garden
setting hotel
area A Pool
area B Lobby
area C Garden
area D Attic
area E Bar
area F Kitchen
kind v sit diving board
kind c sit chair
kind o sit sofa
kind h block hedge
kind b sit bed
kind a sit long rug
kind 4 block bar counter
kind 0 block kitchen worktop
grid Hotel 7 7
E46 E.. D.. D.. D.. D.. D..
E46 E.. E.. B.. D.. Db4 Db4
E.. B.. E.. B.. Da5 Da5 Da5
B.. Bo2 Bo2 B.. D.. D.. D..
B.. B.. B.. B.. D.. D.. A..
F.. F07 Bc. Ch3 Ch3 C.. Av1
F.. F07 F.. C.. C.. A.. Av1
person A Adam m glasses
person B Bea f hat
person C Cora f hat
person D Dan m hat,glasses,scarf
person E Eva f hat,glasses,scarf
person F Finn m glasses
silent V Val m
clue A is line row c
clue A notwith D
clue B dir A -1 0
clue C is line row 4
clue C is col 6
clue D is beside 0
clue E offset B * 2
clue E others hat 2
clue F is row 5
clue F is line col h
clue * count 0 on a
extra A is in A|C
extra B is in B|D
extra B is in D
extra D is row 7
extra E is line col a
solution A=1:6:7 B=1:1:3 C=1:2:6 D=1:7:1 E=1:4:5 F=1:5:4 V=1:3:2
''',
  ),
  FrozenBookCase(
    number: 47,
    id: 'book-detective-10-47',
    tier: 'hard',
    size: '7x7',
    sha256: '1902f6ffdafc059f5a04053b3e6a4200cc88dbac248cc65376b8e9f9cbeb5b19',
    text: '''
case book-detective-10-47
title The Forgotten Gold Coin in the Lobby
setting hotel
area A Pool
area B Bar
area C Kitchen
area D Lobby
area E Garden
area F Suite
kind u sit swim ring
kind z block beach ball
kind 4 block bar counter
kind 0 block kitchen worktop
kind c sit chair
kind p block plant
kind i sit picnic blanket
kind b sit bed
grid Hotel 7 7
B.. B.. Ei3 Ei3 E.. Ep. E..
B41 B.. E.. E.. E.. E.. Ep.
B41 B.. Dc. E.. C02 A.. A..
B.. B.. D.. C.. C02 A.. A..
B.. C.. C.. C.. A.. Au. Fb4
A.. A.. A.. Au. A.. F.. Fb4
Az. A.. Az. F.. F.. F.. F..
person A Anna f hat
person B Ben m hat,glasses
person C Carl m
person D Dana f
person E Eva f
person F Finn m scarf
silent V Vicky f
clue A is beside 0
clue B only on b
clue C is not beside p
clue D is col 2
clue E is in D|F
clue E notwith B
clue F only beside z
extra C is in E
extra C is row 2
extra D is in B
extra D is line row p
extra E is areacorner
extra F is line row b
solution A=1:4:4 B=1:5:7 C=1:2:5 D=1:1:2 E=1:3:3 F=1:6:1 V=1:7:6
''',
  ),
  FrozenBookCase(
    number: 48,
    id: 'book-detective-10-48',
    tier: 'hard',
    size: '8x8',
    sha256: 'f6ce51c40355ea1ed62700e23ef9aa38e2cf7969815e1dc84f8e859dca1d607e',
    text: '''
case book-detective-10-48
title The Forgotten Diamond Ring in the Garden
setting hotel
area A Garden
area B Attic
area C Kitchen
area D Bar
area E Lobby
area F Suite
area G Pool
kind 1 block rose bush
kind i sit picnic blanket
kind b sit bed
kind r block corner counter
kind 4 block bar counter
kind c sit chair
kind p block plant
kind u sit swim ring
grid Hotel 8 8
F.. A.. A.. A.. Ai1 Ai1 Gu. G..
Fp. A.. A1. A.. A.. D.. G.. G..
F.. F.. F.. F.. A.. Dc. D.. G..
F.. Fb5 Fb5 E.. Ep. D.. D.. D..
C.. C.. E.. E.. B.. D.. D.. D44
C.. C.. E.. Ep. Bb2 D.. D.. D44
Cr3 C.. B.. B.. Bb2 B.. D.. Dc.
Cr3 Cr3 B.. B.. B.. B.. D.. D..
person A Adam m hat,glasses
person B Ben m hat,glasses
person C Cora f scarf
person D Dan m glasses
person E Eva f hat,glasses
person F Faye f scarf
person G Gina f glasses,scarf
silent V Vince m
clue A offset E * 3
clue A is line row p
clue B others any 1
clue B is beside c
clue C is row 8
clue D is line col u
clue E is beside r
clue F only beside p
clue G offset B -1 *
clue * group scarf border
extra A is in B|C
extra B is line col c
extra C is in A|B
extra C is line col p
extra D is in C|D
extra D is not border
extra F is in B|F
extra G is corner
extra G is line row u
solution A=1:6:5 B=1:2:6 C=1:8:4 D=1:5:7 E=1:7:2 F=1:3:1 G=1:1:8 V=1:4:3
''',
  ),
  FrozenBookCase(
    number: 49,
    id: 'book-detective-10-49',
    tier: 'hard',
    size: '8x8',
    sha256: '7c5cebe51677455efdeeb004fa2681cdfd0d77c601f69cf5df453b6fcc65edb4',
    text: '''
case book-detective-10-49
title The Forgotten Key in the Lobby
setting hotel
area A Kitchen
area B Garden
area C Pool
area D Lobby
area E Bar
area F Suite
area G Attic
kind r block corner counter
kind p block plant
kind h block hedge
kind s sit air mattress
kind 4 block bar counter
kind c sit chair
kind b sit bed
grid Hotel 8 8
G.. G.. A.. A.. A.. A.. A.. Ar1
G.. G.. A.. A.. A.. A.. Ar1 Ar1
G.. Gb6 G.. F.. Fb5 Fb5 F.. Fp.
G.. Gb6 F.. F.. F.. F.. F.. F..
D.. D.. Dp. F.. C.. Cs3 Cs3 C..
B.. B.. Bh2 Bh2 E.. E44 E44 E..
B.. B.. B.. E.. E.. E.. Ec. E..
Bp. B.. B.. E.. E.. E.. E.. E..
person A Anna f hat
person B Bea f scarf
person C Cora f
person D Dana f hat,scarf
person E Eva f glasses
person F Finn m glasses
person G Gus m
silent V Victor m
clue A is line row c
clue B is line col p
clue C only beside 4
clue D dir F 0 -1
clue D is col 6
clue E dir D 0 1
clue F alonewith B
clue G alonewith D
clue * group hat border
extra A is in A|B
extra B is in F|G
extra B is in C|F
extra C is line row h
extra D is in A
extra E is areacorner
extra E is in C|D
extra F is in E|F
extra F is in F
extra G is in A|C
extra G is in A|G
solution A=1:7:1 B=1:4:3 C=1:6:5 D=1:1:6 E=1:5:8 F=1:3:7 G=1:2:4 V=1:8:2
''',
  ),
  FrozenBookCase(
    number: 50,
    id: 'book-detective-10-50',
    tier: 'expert',
    size: '8x8',
    sha256: 'f2ec253458485734eb1d9df54ebe22b0d9d4db3c57bcd3d9946062dce635d8ba',
    text: '''
case book-detective-10-50
title The Forgotten Piggy Bank in the Suite
setting hotel
area A Kitchen
area B Attic
area C Bar
area D Suite
area E Garden
area F Lobby
area G Pool
kind 0 block kitchen worktop
kind t block table
kind c sit chair
kind b sit bed
kind 4 block bar counter
kind h block hedge
kind o sit sofa
kind u sit swim ring
grid Hotel 8 8
D.. D.. D.. C.. C.. C.. C43 C..
D.. D.. C44 C44 C.. C.. C43 C..
D.. D.. D.. B.. B.. B.. B.. C..
Db5 D.. E.. F.. Bb2 Bb2 A.. C..
Db5 E.. Eh6 Fo7 Fo7 F.. A.. A..
Gu. Gu. Eh6 E.. At. A.. A.. A..
G.. G.. E.. E.. Ac. A01 A.. A..
G.. G.. G.. G.. G.. A01 A.. A..
person A Adam m
person B Bea f hat
person C Carl m hat,glasses
person D Dana f
person E Eva f glasses
person F Finn m
person G Gina f glasses,scarf
silent V Vera f
clue A is line col h
clue A is in C|E
clue B is col 8
clue C is line col 0
clue D is in A|E
clue E is row 1
clue F is line col 4
clue F with G
clue G offset C 2 *
clue G dir E 0 1
clue * more G C
extra B is not sees t
extra B is sees 4
extra C is not sees o
extra C is in B
extra D is line row o
extra D is in A|C
extra E is in D|F
extra E is areacorner
extra F is in D|G
extra G is not sees 4
solution A=1:7:3 B=1:2:8 C=1:4:6 D=1:5:7 E=1:1:1 F=1:8:4 G=1:6:2 V=1:3:5
''',
  ),
  FrozenBookCase(
    number: 51,
    id: 'book-detective-11-51',
    tier: 'expert',
    size: '8x8',
    sha256: 'acbb0a0a1cc3c463bf2266a85aa24def621edaf9f77e00bfa30e05f485741cdf',
    text: '''
case book-detective-11-51
title The Old Ruby in the Cafe
setting park
area A Rose Garden
area B Pond
area C Playground
area D Lawn
area E Cafe
area F Path
kind y block rose bush
kind l sit long bench
kind b sit boat
kind x block rock
kind v block duck
kind s sit slide
kind n sit bench
kind z block corner cafe counter
kind a block fence
grid Park 8 8
F.. F.. Dn. D.. D.. D.. Cs3 Cs3
F.. F.. F.. D.. D.. C.. C.. C..
Fa5 Fa5 Fa5 F.. Dn. C.. Cn. C..
Ez4 Ez4 F.. Bb2 Bb2 B.. C.. C..
Ez4 E.. B.. B.. B.. B.. B.. A..
E.. E.. B.. Bv. Bx. Ay. A.. A..
E.. E.. Al1 Al1 Al1 A.. A.. A..
E.. E.. A.. A.. A.. A.. A.. Ay.
person A Adam m hat,scarf
person B Ben m hat,scarf
person C Cora f hat,scarf
person D Dana f
person E Eva f hat
person F Finn m
person G Gina f hat
silent V Vicky f
clue A offset D * 3
clue A is beside n
clue B is beside y
clue B is row 7
clue C dir A 1 1
clue C is areacorner
clue C is not beside n
clue D others f 0
clue E dir F -1 1
clue E is in F
clue F others any 1
clue G only beside l
extra A is in A|D
extra D is beside z
extra E is col 3
extra F is in A|E
extra F is in B|E
extra G is line col l
extra G is line col n
solution A=1:1:4 B=1:7:8 C=1:2:6 D=1:6:1 E=1:4:3 F=1:5:2 G=1:8:5 V=1:3:7
''',
  ),
  FrozenBookCase(
    number: 52,
    id: 'book-detective-11-52',
    tier: 'expert',
    size: '8x8',
    sha256: 'fc0b05a27c2b7881ad8514a521da6eb5287b4f94d838909df34d43cba050a088',
    text: '''
case book-detective-11-52
title The Old Wallet in the Path
setting park
rule notouch
area A Playground
area B Cafe
area C Lawn
area D Path
area E Rose Garden
area F Pond
kind w sit swing
kind z block corner cafe counter
kind t block table
kind c sit chair
kind p sit picnic blanket
kind e block tree
kind u block bush
kind y block rose bush
kind h block hedge
kind f block fountain
kind d sit raft
grid Park 8 8
A.. A.. Aw. D.. Du. D.. D.. C..
A.. A.. A.. D.. D.. C.. C.. C..
A.. A.. Aw. B.. Du. C.. Ce. Ce.
B.. Bz1 Bz1 B.. C.. C.. Cp2 C..
B.. B.. Bz1 B.. B.. C.. Cp2 E..
F.. Bc. Bt. E.. Ef. Eh3 Eh3 E..
F.. Fd4 B.. Ey. E.. Eh3 E.. E..
F.. Fd4 E.. E.. Ey. E.. E.. E..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eva f
person F Finn m
person G Gina f
silent V Victor m
clue A is line row u
clue B is in E|F
clue C dir G 1 0
clue D dist F 7
clue D dist A 4
clue E is beside e
clue F is on w
clue G is in E
clue G is line col y
extra A is line row w
extra A is in B|C
extra B is row 6
extra B is in B|E
extra C is not sees c
extra C is line col z
extra D is sees p
extra E is line col e
extra E is line col h
extra G is line row y
solution A=1:3:4 B=1:6:8 C=1:8:2 D=1:5:6 E=1:2:7 F=1:1:3 G=1:7:5 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 53,
    id: 'book-detective-11-53',
    tier: 'expert',
    size: '7x7',
    sha256: '883d9129cf6f5172c3d055bd9a812a7d71cd840e41efb5336a83effe8e1dad96',
    text: '''
case book-detective-11-53
title The Old Necklace in the Playground
setting park
rule liar
area A Cafe
area B Pond
area C Rose Garden
area D Lawn
area E Path
area F Playground
kind t block table
kind c sit chair
kind v block duck
kind q block reeds
kind y block rose bush
kind f block fountain
kind n sit bench
kind w sit swing
grid Park 7 7
D.. F.. Fw. F.. C.. C.. Cy.
Dn. F.. F.. Cy. C.. C.. B..
En. E.. E.. C.. Cf. C.. B..
At. A.. En. C.. B.. B.. B..
Ac. A.. E.. C.. B.. Bq1 B..
A.. A.. E.. B.. Bq1 Bq1 B..
A.. Bv. B.. B.. B.. Bv. B..
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
person F Finn m
silent V Vera f
clue A is line col y
clue B is not sees y
clue B is row 2
clue B is not border
clue C is in F
clue D dist A 3
clue D is line row f
clue E is not in A
clue E is line col n
clue F is on w
solution A=1:5:7 B=1:2:2 C=1:1:4 D=1:3:6 E=1:6:3 F=1:7:1 V=1:4:5
''',
  ),
  FrozenBookCase(
    number: 54,
    id: 'book-detective-11-54',
    tier: 'expert',
    size: '9x9',
    sha256: '9cd21843d693af5ac4902dc65ac7989c1abaf6bfeb8221f8926a945414bbbedf',
    text: '''
case book-detective-11-54
title The Old Crown in the Playground
setting park
area A Cafe
area B Pond
area C Path
area D Lawn
area E Rose Garden
area F Playground
kind t block table
kind c sit chair
kind k block counter
kind x block rock
kind v block duck
kind m block flower bed
kind h block hedge
kind y block rose bush
kind w sit swing
kind l sit long bench
grid Park 9 9
C.. C.. B.. B.. B.. D.. D.. D.. D..
C.. C.. B.. B.. Bv. Dh3 Dh3 D.. D..
C.. B.. B.. B.. Bx. D.. F.. F.. Fw.
C.. C.. B.. B.. F.. F.. F.. F.. F..
C.. C.. B.. F.. F.. Fl5 Fl5 Fl5 A..
Cm2 Cm2 Bx. F.. F.. F.. F.. A.. Ak1
Cm2 C.. E.. E.. F.. F.. A.. A.. Ak1
Ey. E.. E.. Em4 E.. At. Ac. A.. A..
E.. E.. Em4 Em4 E.. E.. A.. A.. A..
open Park 9 9 E window
person A Adam m
person B Bea f
person C Carl m hat,glasses
person D Dana f
person E Eli m glasses
person F Finn m scarf
person G Gina f
person H Hana f hat
silent V Vlad m
clue A dir C -1 -1
clue B dist G 5
clue C others m 1
clue C is line col c
clue D is in B|E
clue D is not sees y
clue E is col 2
clue F is beside h
clue F is line row w
clue G is row 4
clue G is in F
clue H is in A|B
clue H is in A|E
extra A is in C|F
extra A is sees l
extra B is line col l
extra B is not sees w
extra C is not sees h
extra D is line col x
extra E is in A|C
extra E is not sees m
extra G is not sees l
extra H is line row c
solution A=1:5:4 B=1:2:8 C=1:6:7 D=1:7:3 E=1:1:2 F=1:3:6 G=1:4:5 H=1:8:9 V=1:9:1
''',
  ),
  FrozenBookCase(
    number: 55,
    id: 'book-detective-11-55',
    tier: 'expert',
    size: '9x9',
    sha256: '1d3e99a3a2ea3ef5e5c2908c00b6d7d2307afd4e6e16c363eb6446a6458dfc13',
    text: '''
case book-detective-11-55
title The Old Pocket Watch in the Cafe
setting park
area A Path
area B Lawn
area C Cafe
area D Rose Garden
area E Pond
area F Playground
kind l sit long bench
kind u block bush
kind n sit bench
kind z block corner cafe counter
kind k block counter
kind c sit chair
kind y block rose bush
kind d sit raft
kind x block rock
kind s sit slide
grid Park 9 9
E.. Ex. E.. E.. E.. E.. Fl6 Fl6 Fl6
C.. C.. C.. Ed4 Ed4 E.. F.. F.. Fn.
Ck3 C.. Cc. C.. E.. E.. Fs5 Fs5 F..
Ck3 C.. C.. C.. F.. F.. F.. F.. F..
C.. C.. C.. Cc. C.. C.. F.. F.. F..
Cz2 Cz2 C.. C.. F.. F.. F.. F.. Fn.
Cz2 D.. D.. C.. A.. A.. A.. A.. A..
Dy. D.. B.. B.. A.. Al1 Al1 Al1 Au.
D.. Dy. Bn. B.. A.. A.. A.. A.. Au.
person A Anna f
person B Ben m scarf
person C Cora f hat
person D Dana f hat,scarf
person E Eva f scarf
person F Faye f hat,glasses,scarf
person G Gus m
person H Hana f scarf
silent V Vlad m
clue A is line col y
clue B is on l
clue C only beside z
clue C only beside k
clue D dist C 8
clue D alonewith B
clue E others f 2
clue E dir A 1 0
clue F offset C -1 *
clue G is beside d
clue H is not beside s
clue * count 1 on s
extra A is not sees k
extra A is in C|D
extra B is row 8
extra D is beside l
extra E is col 4
extra F is not sees d
extra F is sees n
extra G is col 5
extra H is in B|C
extra H is line col c
solution A=1:2:2 B=1:8:6 C=1:5:1 D=1:7:7 E=1:6:4 F=1:4:9 G=1:1:5 H=1:9:3 V=1:3:8
''',
  ),
  FrozenBookCase(
    number: 56,
    id: 'book-detective-12-56',
    tier: 'expert',
    size: '8x8',
    sha256: '2a941993c1b82cdd7a75393e1257b3ca452cd4ee1041f3f6aadde2bb56abb29f',
    text: '''
case book-detective-12-56
title The Old Painting in the Dino Room
setting museum
area A Gallery
area B Garden
area C Hall
area D Gift Shop
area E Dino Room
area F Cafe
kind v block vase
kind u block statue
kind p block plant
kind d block display case
kind o block skeleton
kind l sit long bench
kind y block corner cafe counter
grid Museum 8 8
E.. E.. E.. C.. C.. Bp. B.. Av.
E.. El2 Eo. C.. Cp. C.. A.. A..
E.. El2 E.. C.. C.. Cp. A.. A..
E.. El2 D.. D.. D.. Dv. A.. A..
D.. D.. D.. D.. D.. D.. A.. Av.
F.. F.. F.. D.. Dd1 D.. A.. A..
F.. F.. Fy3 D.. Dd1 A.. A.. A..
F.. Fy3 Fy3 D.. Dv. D.. A.. Au.
open Museum 2 4 W door
open Museum 1 6 S door
open Museum 3 7 W door
open Museum 5 2 S door
open Museum 1 4 N window
open Museum 8 8 E window
open Museum 8 4 S window
open Museum 8 1 S window
person A Anna f glasses,scarf
person B Bea f hat
person C Cora f hat,glasses,scarf
person D Dan m
person E Eva f hat
person F Faye f
person G Gina f
silent V Viola f
clue A others f 0
clue B dir D -1 0
clue C is row 6
clue D only beside v
clue D is front window
clue E notwith B
clue F dist B 11
clue G is sees l
clue G offset E * -3
clue G alonewith F
extra A is in C|E
extra A is in C
extra B is beside u
extra C is in D|F
extra C is in B|F
extra E is not sees u
extra E is in D|E
extra F is not sees d
extra F is line row p
solution A=1:2:6 B=1:7:8 C=1:6:3 D=1:8:4 E=1:5:5 F=1:3:1 G=1:1:2 V=1:4:7
''',
  ),
  FrozenBookCase(
    number: 57,
    id: 'book-detective-12-57',
    tier: 'expert',
    size: '8x8',
    sha256: 'ef94f411d2847dd5c794019e50cb5a96d56b49e54430a3a4c3bbd4e7ce5c98b2',
    text: '''
case book-detective-12-57
title The Old Gold Coin in the Gallery
setting museum
rule notouch
area A Hall
area B Gallery
area C Gift Shop
area D Garden
area E Dino Room
area F Cafe
kind p block plant
kind v block vase
kind e sit corner bench
kind d block display case
kind h block hedge
kind o block skeleton
kind g block long table
kind c sit chair
kind t block table
grid Museum 8 8
D.. D.. F.. F.. F.. F.. F.. F..
Dh4 Dh4 F.. F.. F.. F.. F.. F..
F.. F.. F.. B.. B.. C.. F.. F..
Ft. F.. Fc. B.. Bv. C.. C.. C..
Fc. Fg5 Fg5 B.. B.. C.. Cd3 Cd3
E.. Eo. B.. B.. B.. C.. Cp. C..
E.. E.. B.. Be1 Bv. C.. C.. C..
A.. A.. Ap. Be1 Be1 C.. Cd2 Cd2
open Museum 4 4 W door
open Museum 6 2 N door
open Museum 7 3 W door
open Museum 1 6 N window
open Museum 5 8 E window
open Museum 6 1 W window
open Museum 8 2 S window
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eva f
person F Finn m
person G Gina f
silent V Vera f
clue A is line col o
clue B is border
clue C dir D 0 1
clue D is sees d
clue E is in A
clue F diag D
clue F others f 1
clue F is row 5
clue G is not beside c
extra A is in F
extra B is not sees g
extra B is not sees h
extra C is not sees d
extra C is not sees p
extra D is sees p
extra G is not sees o
extra G is in B|C
solution A=1:4:2 B=1:1:4 C=1:2:8 D=1:7:7 E=1:8:1 F=1:5:5 G=1:6:3 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 58,
    id: 'book-detective-12-58',
    tier: 'expert',
    size: '7x7',
    sha256: 'c5e2c7f026f022a2d3b057c243eb8acded8022fd428c9c82239812502f80f377',
    text: '''
case book-detective-12-58
title The Old Diamond Ring in the Garden
setting museum
rule liar
area A Hall
area B Dino Room
area C Gallery
area D Gift Shop
area E Garden
area F Cafe
kind p block plant
kind d block display case
kind o block skeleton
kind v block vase
kind h block hedge
kind t block table
kind c sit chair
grid Museum 7 7
C.. Cv. A.. A.. A.. E.. E..
D.. B.. A.. A.. A.. E.. Eh3
D.. Bo. A.. Ad1 E.. E.. Eh3
D.. D.. A.. Ad1 F.. F.. E..
D.. D.. A.. A.. F.. F.. Ft.
Dd2 Dd2 A.. F.. F.. F.. Fc.
D.. A.. Ap. Ap. F.. Ft. Fc.
open Museum 1 3 W door
open Museum 2 2 N door
open Museum 3 3 W door
open Museum 4 7 W door
open Museum 1 1 W window
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Vicky f
clue A dir E 1 1
clue B with D
clue B is row 4
clue C is in E
clue C is not sees h
clue D is on c
clue D is in A
clue E is in B|F
clue E is not sees o
clue E is areacorner
clue F is line row h
solution A=1:7:7 B=1:4:3 C=1:1:6 D=1:2:5 E=1:6:4 F=1:3:1 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 59,
    id: 'book-detective-12-59',
    tier: 'expert',
    size: '9x9',
    sha256: 'ba55813eeead4fa6ade00c4cf9c23f16d4da4dd2aa34de56b55e5b3c26988dcd',
    text: '''
case book-detective-12-59
title The Old Key in the Hall
setting museum
area A Gift Shop
area B Garden
area C Cafe
area D Hall
area E Gallery
area F Dino Room
kind d block display case
kind v block vase
kind p block plant
kind g block long table
kind c sit chair
kind l sit long bench
kind u block statue
kind a sit long rug
kind o block skeleton
grid Museum 9 9
E.. E.. E.. E.. A.. A.. A.. A.. A..
E.. E.. E.. A.. A.. A.. A.. Ad2 Ad2
E.. E.. E.. E.. A.. Ad1 Ad1 A.. A..
Ed6 Eu. E.. Ed5 F.. F.. A.. Av. A..
Ed6 E.. E.. Ed5 F.. Fo. D.. Dl4 D..
E.. E.. E.. E.. E.. C.. Cg3 Dl4 D..
E.. E.. E.. E.. Ev. Cc. Cg3 Dl4 D..
E.. E.. Ea7 Ea7 Ea7 Ev. C.. D.. D..
E.. E.. E.. B.. B.. B.. Bp. D.. D..
open Museum 1 5 W door
open Museum 3 5 S door
open Museum 4 4 E door
open Museum 4 7 S door
open Museum 5 7 W door
open Museum 6 6 N door
open Museum 9 7 E door
open Museum 4 1 W window
open Museum 9 9 E window
person A Adam m
person B Ben m hat,glasses
person C Carl m glasses,scarf
person D Dana f
person E Eli m
person F Faye f hat
person G Gus m scarf
person H Hugo m scarf
silent V Vlad m
clue A is areacorner
clue A others f 1
clue B is line row v
clue C dist D 7
clue C is in E
clue D is not sees v
clue D is sees d
clue E is sees g
clue F is line row g
clue G is line col c
clue H is corner
clue H with D
extra A is beside l
extra B is in A|E
extra B is line row u
extra C is line col u
extra D is line row l
extra E is not sees c
extra F is not sees g
extra F is not sees a
extra G is in A
extra H is in B|E
solution A=1:5:9 B=1:4:3 C=1:1:2 D=1:6:4 E=1:8:7 F=1:7:8 G=1:2:6 H=1:9:1 V=1:3:5
''',
  ),
  FrozenBookCase(
    number: 60,
    id: 'book-detective-12-60',
    tier: 'expert',
    size: '9x9',
    sha256: '822a5c2a3645cfb6fc5c39faf633b6494246bbff3bb723140e287840bb7bf0da',
    text: '''
case book-detective-12-60
title The Old Piggy Bank in the Cafe
setting museum
area A Dino Room
area B Garden
area C Hall
area D Gallery
area E Cafe
area F Gift Shop
kind o block skeleton
kind h block hedge
kind d block display case
kind u block statue
kind p block plant
kind l sit long bench
kind t block table
kind c sit chair
kind b block bookcase
grid Museum 9 9
D.. Dl4 D.. D.. D.. C.. C.. C.. B..
D.. Dl4 D.. Dl3 Dl3 Dl3 Cp. C.. Bh1
D.. Dl4 D.. D.. D.. D.. C.. Cd2 Bh1
Fb7 D.. D.. D.. D.. C.. C.. Cd2 B..
Fb7 F.. D.. Du. C.. Cp. C.. C.. B..
Fd5 Fd5 D.. D.. F.. Cu. C.. Et. Ec.
F.. F.. F.. Fb6 Fb6 C.. A.. Ao. A..
F.. F.. F.. F.. Fp. F.. A.. A.. A..
F.. F.. F.. F.. F.. F.. A.. A.. A..
open Museum 3 7 W door
open Museum 5 9 W door
open Museum 7 7 N door
open Museum 8 7 W door
open Museum 9 4 S window
person A Anna f hat,scarf
person B Ben m hat,glasses
person C Carl m glasses,scarf
person D Dan m
person E Eli m hat,glasses
person F Finn m glasses,scarf
person G Gina f hat,scarf
person H Hana f hat,scarf
silent V Vince m
clue A alonewith B C
clue A is beside d
clue B is line col p
clue C diag B
clue D is line col t
clue E dir D 0 1
clue F is on l
clue F is row 1
clue G is line row t
clue G notwith F
clue H is not sees u
extra A is in A|F
extra B is in F
extra B is line col b
extra C is not sees d
extra C is beside b
extra D is in C|D
extra D is sees p
extra E is in A|B
extra E is line row p
extra G only beside u
extra H is in A|C
extra H is in C
solution A=1:7:1 B=1:9:5 C=1:8:4 D=1:2:8 E=1:5:9 F=1:1:2 G=1:6:7 H=1:4:6 V=1:3:3
''',
  ),
];
