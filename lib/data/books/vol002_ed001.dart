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
    id: 'book-cat-02-06',
    tier: 'tutorial',
    size: '4x4',
    sha256: '0a2c7b638011ebf52b68d8b54b61e20c8ceba7ce8a756af25b7f16d383e2e61b',
    text: '''
case book-cat-02-06
title The Missing Collar Bell in the Field
setting farm_cat
area A Field
area B Yard
area C Orchard
kind h sit hay bale
kind u block trough
kind x sit apple tree
grid Farm 4 4
A.. A.. Cx. C..
A.. A.. Cx. C..
Ah. B.. C.. C..
B.. Bu1 Bu1 C..
person A Anna f
person B Bea f
person C Cora f
silent V Vicky f
clue A is in B
clue B is row 4
clue C is beside h
solution A=1:3:2 B=1:4:4 C=1:2:1 V=1:1:3
''',
  ),
  FrozenBookCase(
    number: 7,
    id: 'book-cat-02-07',
    tier: 'tutorial',
    size: '4x4',
    sha256: '608cdb690a3d484d09d3d37e65a2d5f8c0d1ab0c34b472e3fcb0046182a2c186',
    text: '''
case book-cat-02-07
title The Missing Feather Toy in the Yard
setting farm_cat
area A Field
area B Orchard
area C Yard
kind u block trough
kind x sit apple tree
kind h sit hay bale
grid Farm 4 4
Ch. C.. B.. B..
A.. Au1 Bx. B..
A.. Au1 B.. B..
A.. A.. Bx. B..
person A Anna f
person B Bea f
person C Carl m
silent V Viola f
clue A is in A
clue B is beside x
clue B is col 4
clue C is col 1
clue C is in C
extra A is row 4
solution A=1:4:2 B=1:2:4 C=1:1:1 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 8,
    id: 'book-cat-02-08',
    tier: 'tutorial',
    size: '4x4',
    sha256: '7de6d42935fd3703bf1b842eee0538e3663105a782e81bf4cf061e02be4ad51a',
    text: '''
case book-cat-02-08
title The Missing Cat Treat Bag in the Barn
setting farm_cat
area A House
area B Orchard
area C Barn
kind w block wardrobe
kind x sit apple tree
kind p sit picnic blanket
kind u block trough
climb w
grid Farm 4 4
C.. C.. Aw1 Aw1
Cu3 Cu3 A.. A..
B.. Bx. B.. B..
B.. Bp2 Bp2 B..
person A Adam m
person B Ben m
person C Cora f
silent V Victor m
clue A is beside w
clue A is col 3
clue B is on p
clue C is in A
extra C is col 4
solution A=1:2:3 B=1:4:2 C=1:1:4 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 9,
    id: 'book-cat-02-09',
    tier: 'tutorial',
    size: '4x4',
    sha256: 'b7572335d42fda27978b0de3225a17cb3277758009ddda34507adfc6eafec002',
    text: '''
case book-cat-02-09
title The Lost Sardine Tin in the House
setting farm_cat
area A Yard
area B House
area C Orchard
kind u block trough
kind h sit hay bale
kind b sit bed
kind x sit apple tree
grid Farm 4 4
C.. C.. B.. B..
C.. Cx. Bb2 Bb2
A.. A.. Ah. A..
A.. A.. Au1 Au1
person A Anna f
person B Bea f
person C Cora f
silent V Vlad m
clue A is on b
clue A is col 4
clue B is row 4
clue C is beside x
solution A=1:2:4 B=1:4:1 C=1:1:2 V=1:3:3
''',
  ),
  FrozenBookCase(
    number: 10,
    id: 'book-cat-02-10',
    tier: 'easy',
    size: '5x5',
    sha256: 'bffc01e143638f737008f82a5200a216a97e3b5624cec79bdeb42d88de9032c7',
    text: '''
case book-cat-02-10
title The Missing Sock in the House
setting farm_cat
area A Field
area B House
area C Yard
area D Pond
closed D
kind n sit wagon
kind c sit chair
kind g block pig
kind k sit rock
kind d sit boat
grid Farm 5 5
A.. D.. Dd2 Dd2 Bc.
A.. An1 D.. D.. B..
A.. An1 D.. D.. B..
A.. Cg. D.. D.. Dk.
A.. C.. C.. Dk. D..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
silent V Val m
clue A is on k
clue B is col 3
clue C is on n
clue D is in B
clue D is row 3
solution A=1:5:4 B=1:1:3 C=1:2:2 D=1:3:5 V=1:4:1
''',
  ),
  FrozenBookCase(
    number: 11,
    id: 'book-cat-03-11',
    tier: 'easy',
    size: '5x5',
    sha256: '0fca579b413f1aa2e168ceb62ceb79f17533dd11f4c7db1dc28b2878ab8bc7ca',
    text: '''
case book-cat-03-11
title The Lost Mouse in the Lawn
setting park
area A Path
area B Lawn
area C Rose Garden
area D Cafe
kind u block bush
kind m block flower bed
kind y block rose bush
kind t block table
kind c sit chair
climb t
grid Park 5 5
Dt. Dc. B.. B.. Bm1
D.. D.. D.. Bm1 Bm1
D.. D.. D.. B.. C..
D.. Dc. Dt. B.. C..
A.. Au. A.. B.. Cy.
person A Adam m
person B Ben m
person C Cora f
person D Dana f
silent V Vicky f
clue A is corner
clue B is in B
clue C is beside y
clue D is on c
extra B is col 4
extra B is beside m
solution A=1:5:1 B=1:3:4 C=1:4:5 D=1:1:2 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 12,
    id: 'book-cat-03-12',
    tier: 'easy',
    size: '5x5',
    sha256: 'bc97ae1dcbd119843837634f5d859378d0306e60163b105dc8046e05f20f476f',
    text: '''
case book-cat-03-12
title The Lost Kitten in the Lawn
setting park
area A Lawn
area B Path
area C Playground
area D Cafe
kind n sit bench
kind u block bush
kind g sit seesaw
kind w sit swing
kind o block long table
kind c sit chair
climb o
grid Park 5 5
Dc. Do2 Do2 Bu. B..
An. D.. D.. B.. B..
A.. Cw. Bu. B.. B..
C.. C.. C.. B.. B..
Cg1 Cg1 C.. C.. B..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
silent V Vanda f
clue A is beside n
clue B is corner
clue C is in C
clue D is beside c
extra B is col 5
extra C is col 3
solution A=1:3:1 B=1:5:5 C=1:4:3 D=1:1:2 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 13,
    id: 'book-cat-03-13',
    tier: 'easy',
    size: '6x6',
    sha256: '7d4d66a350bb06706159097a7c2920f1163e2f40f9ea00511f9f45adf68b1d53',
    text: '''
case book-cat-03-13
title The Lost Fish in the Rose Garden
setting park
area A Playground
area B Lawn
area C Pond
area D Rose Garden
area E Path
closed C
kind s sit slide
kind e sit tree
kind x sit rock
kind y block rose bush
kind f block fountain
kind n sit bench
grid Park 6 6
C.. C.. A.. A.. A.. A..
C.. D.. Dy. A.. As1 As1
C.. Cx. D.. Dy. D.. Df.
C.. Cx. D.. D.. D.. D..
B.. B.. B.. D.. E.. En.
B.. Be. Be. En. E.. E..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
person E Eli m
silent V Vlad m
clue A is on x
clue A is row 4
clue B is beside y
clue C is row 1
clue C is beside s
clue D is in B
clue E is beside e
clue E is corner
extra B is row 3
extra D is row 5
solution A=1:4:2 B=1:3:5 C=1:1:6 D=1:5:3 E=1:6:1 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 14,
    id: 'book-cat-03-14',
    tier: 'easy',
    size: '6x6',
    sha256: '3c3d8c48bacc555133f138611d8b41fbdd997bd1363b647c03afdf8b56fbb1ec',
    text: '''
case book-cat-03-14
title The Lost Ball of Wool in the Rose Garden
setting park
area A Rose Garden
area B Cafe
area C Path
area D Playground
area E Lawn
kind y block rose bush
kind k block counter
kind t block table
kind c sit chair
kind u block bush
kind s sit slide
climb k t
grid Park 6 6
D.. D.. Ds2 D.. Ay. A..
D.. D.. Ds2 A.. A.. A..
D.. C.. Ay. A.. A.. A..
D.. Cu. A.. B.. B.. B..
C.. C.. A.. A.. B.. Bc.
Eu. E.. E.. Bk1 Bk1 Bt.
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eva f
silent V Victor m
clue A is on k
clue B is on s
clue C is in D
clue C is corner
clue D is in C
clue E is beside y
extra D is beside u
solution A=1:6:5 B=1:2:3 C=1:1:1 D=1:5:2 E=1:3:4 V=1:4:6
''',
  ),
  FrozenBookCase(
    number: 15,
    id: 'book-cat-03-15',
    tier: 'normal',
    size: '6x6',
    sha256: '670a0c552c20197daced3f28cebe1e27402dcd668760dd0da153ab746c6cee0b',
    text: '''
case book-cat-03-15
title The Lost Toy Bird in the Lawn
setting park
area A Path
area B Lawn
area C Rose Garden
area D Pond
area E Cafe
closed D
kind n sit bench
kind y block rose bush
kind h block hedge
kind b sit boat
kind k block counter
climb k
grid Park 6 6
C.. C.. C.. C.. C.. Bn.
D.. Ch1 Ch1 Cy. C.. B..
D.. D.. E.. A.. An. An.
Db2 Db2 E.. A.. A.. A..
D.. D.. Ek3 Ek3 E.. E..
D.. D.. D.. D.. E.. E..
person A Anna f
person B Bea f
person C Cora f
person D Dana f
person E Eva f
silent V Vanda f
clue A dir C -1 1
clue B is not border
clue C dir B 1 0
clue C is not on b
clue D is line col y
clue E is col 6
extra A is beside y
extra B is line col h
extra B is row 4
extra C only on k
extra D is in A
extra E is line col n
extra E is in E
solution A=1:2:5 B=1:4:2 C=1:5:3 D=1:3:4 E=1:6:6 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 16,
    id: 'book-cat-04-16',
    tier: 'easy',
    size: '5x5',
    sha256: '2f9d0d97099dcd27952cc5103817350fc1ba3af478930cc797e3933af670c20d',
    text: '''
case book-cat-04-16
title The Lost Collar Bell in the Street
setting city
area A Street
area B Park
area C Shop
area D Cafe
kind m block lamp
kind h block hedge
kind d block clothes rack
kind x block corner cafe counter
kind c sit chair
climb x
grid City 5 5
C.. Cd2 Cd2 D.. D..
C.. C.. C.. D.. Dx3
A.. Bh1 D.. Dx3 Dx3
A.. Bh1 D.. D.. Dc.
Am. B.. B.. D.. D..
person A Adam m
person B Bea f
person C Cora f
person D Dana f
silent V Val m
clue A is on x
clue A is col 4
clue B is beside h
clue C is in A
clue D is beside d
extra D is row 2
solution A=1:3:4 B=1:5:2 C=1:4:1 D=1:2:3 V=1:1:5
''',
  ),
  FrozenBookCase(
    number: 17,
    id: 'book-cat-04-17',
    tier: 'easy',
    size: '5x5',
    sha256: 'd683b5ff034bb85a0b959262be9d7fea1c7a764b56dc74ce6f65b9cc412a45b1',
    text: '''
case book-cat-04-17
title The Lost Feather Toy in the Park
setting city
area A Cafe
area B Park
area C Square
area D Street
kind x block corner cafe counter
kind h block hedge
kind m block lamp
kind a sit car
climb x
grid City 5 5
A.. A.. A.. A.. Cm.
Ax1 Ax1 A.. C.. C..
Ax1 D.. A.. C.. B..
A.. D.. D.. Bh2 B..
A.. Da3 Da3 Bh2 B..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
silent V Vicky f
clue A is beside h
clue B is on a
clue C is in C
clue D is on x
clue D is col 2
extra C is col 4
solution A=1:4:5 B=1:5:3 C=1:3:4 D=1:2:2 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 18,
    id: 'book-cat-04-18',
    tier: 'easy',
    size: '6x6',
    sha256: '139686292fae64780d0f579cb066f906c531a58a7189be01246561ffb438439c',
    text: '''
case book-cat-04-18
title The Lost Cat Treat Bag in the Street
setting city
area A Park
area B Street
area C Cafe
area D Bank
area E Shop
kind h block hedge
kind m block lamp
kind o block long table
kind c sit chair
kind y block bank teller counter
kind s block shelf
kind q block service counter
climb o y s q
grid City 6 6
Co2 Cc. C.. C.. E.. E..
Co2 A.. Es. E.. E.. E..
A.. A.. B.. Bm. E.. Es.
A.. A.. Am. D.. E.. E..
A.. A.. A.. D.. Eq4 E..
Ah1 Ah1 Dy3 Dy3 Eq4 E..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
silent V Vince m
clue A is beside m
clue A is row 3
clue B is row 2
clue B is beside s
clue C is beside h
clue D is on y
clue E is beside c
solution A=1:3:3 B=1:2:6 C=1:5:2 D=1:6:4 E=1:1:1 V=1:4:5
''',
  ),
  FrozenBookCase(
    number: 19,
    id: 'book-cat-04-19',
    tier: 'easy',
    size: '6x6',
    sha256: '0b22692736a0eaa17d46b8b79501dc43e71db33063f7bc025ed11782673d9104',
    text: '''
case book-cat-04-19
title The Lost Sardine Tin in the Bank
setting city
area A Park
area B Cafe
area C Shop
area D Square
area E Bank
kind e sit tree
kind k block counter
kind c sit chair
kind d block clothes rack
kind n sit bench
kind y block bank teller counter
climb k y
grid City 6 6
B.. D.. D.. D.. Dn. D..
B.. Bk1 D.. D.. Dn. A..
B.. Bk1 Cd2 E.. Ae. A..
B.. B.. Cd2 E.. E.. E..
B.. Bc. C.. C.. Ey3 Ey3
B.. B.. C.. C.. E.. E..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vera f
clue A is on n
clue A is row 1
clue B is beside y
clue C is on k
clue C is row 3
clue D is beside c
clue E is in C
clue E is col 3
extra B is col 6
solution A=1:1:5 B=1:4:6 C=1:3:2 D=1:5:1 E=1:6:3 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 20,
    id: 'book-cat-04-20',
    tier: 'normal',
    size: '6x6',
    sha256: 'cd38d2ffeb0671aa1ebc87d4497dc587a0766779684e14c4ff066422907ce850',
    text: '''
case book-cat-04-20
title The Lost Sock in the Cafe
setting city
area A Bank
area B Cafe
area C Street
area D Square
area E Park
kind y block bank teller counter
kind o block long table
kind c sit chair
kind a sit car
kind n sit bench
kind e sit tree
climb y o
grid City 6 6
E.. E.. E.. E.. Ee. E..
A.. E.. E.. Ee. E.. E..
A.. D.. D.. Dn. B.. E..
Ay1 C.. D.. Dn. B.. Bc.
Ay1 C.. D.. B.. Bo2 Bo2
Ca3 Ca3 C.. B.. B.. B..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Val m
clue A is corner
clue B offset D * 2
clue B is line row a
clue C is on y
clue D is line row n
clue D is in C
clue E is beside n
extra A is line col c
extra B is in B
extra E is row 3
solution A=1:1:6 B=1:6:4 C=1:5:1 D=1:4:2 E=1:3:3 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 21,
    id: 'book-cat-05-21',
    tier: 'easy',
    size: '5x5',
    sha256: '98113e602d711ae17273206870c4dae0c512d9c99fe64fe1d6dacfbfeb2e1ea9',
    text: '''
case book-cat-05-21
title The Hidden Mouse in the Yard
setting school
area A Canteen
area B Yard
area C Classroom
area D Library
kind l block long table
kind c sit chair
kind f sit fence
kind k block blackboard
kind o block bookcase
climb l o
grid School 5 5
A.. A.. Al1 Do4 D..
A.. Ac. Al1 Do4 D..
A.. A.. A.. B.. B..
Ck3 Ck3 B.. B.. B..
C.. C.. Bf2 Bf2 Bf2
person A Adam m
person B Ben m
person C Carl m
person D Dana f
silent V Vicky f
clue A is on f
clue A is corner
clue B is beside f
clue C is in D
clue D is on c
extra C is row 1
solution A=1:5:5 B=1:4:3 C=1:1:4 D=1:2:2 V=1:3:1
''',
  ),
  FrozenBookCase(
    number: 22,
    id: 'book-cat-05-22',
    tier: 'easy',
    size: '5x5',
    sha256: '74c5f6a22fc2b72b8820c5db665dddb42a0e8708ab81f41030c8e7d6d9fdfc78',
    text: '''
case book-cat-05-22
title The Hidden Kitten in the Canteen
setting school
area A Classroom
area B Gym
area C Yard
area D Canteen
kind k block blackboard
kind v block volleyball net
kind n sit bench
kind t block table
kind c sit chair
climb t
grid School 5 5
Ak1 D.. Dt. D.. B..
Ak1 D.. Dc. D.. B..
A.. A.. A.. B.. Bv2
A.. A.. B.. B.. Bv2
C.. Cn. B.. B.. Bv2
person A Adam m
person B Bea f
person C Cora f
person D Dan m
silent V Vera f
clue A is beside k
clue B is on n
clue C is beside t
clue C is col 4
clue D is row 4
extra D is in B
solution A=1:3:1 B=1:5:2 C=1:1:4 D=1:4:3 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 23,
    id: 'book-cat-05-23',
    tier: 'easy',
    size: '6x6',
    sha256: '25c597b1ddb25f7a2c25e881b08b4d1f34f77664ad450c113adf23a0a32c926e',
    text: '''
case book-cat-05-23
title The Hidden Fish in the Gym
setting school
area A Hall
area B Classroom
area C Library
area D Canteen
area E Gym
kind a block clothes rack
kind j block corner desk
kind c sit chair
kind q block bookshelf
kind t block table
kind l block long table
kind m sit mat
climb j q t l
grid School 6 6
B.. B.. Bc. Bj2 Bj2 Cq.
B.. B.. B.. Aa1 Bj2 C..
E.. E.. A.. Aa1 A.. A..
Em. E.. D.. D.. D.. Dl3
D.. D.. D.. Dt. Dc. Dl3
D.. D.. D.. Dc. D.. D..
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eva f
silent V Val m
clue A is in D
clue A is col 2
clue B is on l
clue C is beside m
clue D is col 4
clue E is row 4
clue E is beside c
solution A=1:6:2 B=1:5:6 C=1:3:1 D=1:1:4 E=1:4:5 V=1:2:3
''',
  ),
  FrozenBookCase(
    number: 24,
    id: 'book-cat-05-24',
    tier: 'easy',
    size: '6x6',
    sha256: '538e8df8f9f9e2f09a4f976950f184f71c26cf935c553b300ec0774defd0043f',
    text: '''
case book-cat-05-24
title The Hidden Ball of Wool in the Gym
setting school
area A Canteen
area B Library
area C Yard
area D Classroom
area E Gym
kind t block table
kind c sit chair
kind q block bookshelf
kind n sit bench
kind k block blackboard
kind m sit mat
climb t q
grid School 6 6
E.. E.. Em. A.. A.. A..
Dk1 E.. E.. A.. A.. A..
Dk1 D.. D.. D.. At. Ac.
Bq. B.. B.. C.. Ac. At.
B.. Bq. B.. C.. C.. A..
B.. B.. B.. Cn. C.. A..
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Vera f
clue A is in A
clue B is corner
clue C is beside k
clue D is beside c
clue E is row 2
clue E is beside t
extra A is row 1
extra B is col 1
extra D is on t
solution A=1:1:4 B=1:6:1 C=1:3:2 D=1:4:6 E=1:2:5 V=1:5:3
''',
  ),
  FrozenBookCase(
    number: 25,
    id: 'book-cat-05-25',
    tier: 'normal',
    size: '6x6',
    sha256: '8e463bc0bfb798f7e52436d7df884411effc3dd584590a83ec85d4419ee4f193',
    text: '''
case book-cat-05-25
title The Hidden Toy Bird in the Yard
setting school
area A Classroom
area B Yard
area C Gym
area D Hall
area E Library
kind d block desk
kind c sit chair
kind n sit bench
kind m sit mat
kind r sit long rug
kind o block bookcase
climb d o
grid School 6 6
E.. Eo2 D.. A.. A.. A..
E.. Eo2 D.. A.. Ac. Ad.
E.. D.. D.. B.. B.. Bn.
Ec. D.. Dr1 D.. B.. B..
E.. D.. Dr1 C.. C.. C..
E.. D.. Dr1 C.. Cm. Cm.
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eva f
silent V Vicky f
clue A dir C 0 1
clue A with B
clue B offset D * -2
clue B is beside r
clue C is row 4
clue D is on c
clue E is line row m
extra A is in D
extra B is not border
extra C is line row r
extra C is border
solution A=1:5:2 B=1:3:3 C=1:4:1 D=1:2:5 E=1:6:4 V=1:1:6
''',
  ),
  FrozenBookCase(
    number: 26,
    id: 'book-cat-06-26',
    tier: 'normal',
    size: '6x6',
    sha256: 'cc0e9b57b82f6434f541afee3534bec07c5cb939169be7737232464b554bcb48',
    text: '''
case book-cat-06-26
title The Hidden Collar Bell in the Bridge
setting ship
area A Galley
area B Deck
area C Bridge
area D Cabin
area E Hold
kind e block corner counter
kind t block table
kind c sit chair
kind k block crate
kind x block ship wheel
kind b sit bed
kind l sit barrel
climb e t k
grid Ship 6 6
E.. El. El. Ac. At. A..
B.. E.. E.. A.. A.. A..
B.. E.. A.. A.. A.. Ae1
Bk. Bk. A.. A.. Ae1 Ae1
B.. C.. C.. D.. D.. Db2
Cx. C.. C.. D.. D.. Db2
person A Adam m
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Victor m
clue A only beside x
clue B offset D * -2
clue B only on l
clue C is line col k
clue D is beside e
clue E is on b
extra C is border
extra C is col 1
extra D is line row e
solution A=1:6:2 B=1:1:3 C=1:2:1 D=1:3:5 E=1:5:6 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 27,
    id: 'book-cat-06-27',
    tier: 'normal',
    size: '6x6',
    sha256: 'd197a13d0934614d0ff86dc97934754eb4e1d383f65aac4da570e161f280336b',
    text: '''
case book-cat-06-27
title The Hidden Feather Toy in the Bridge
setting ship
area A Bow
area B Hold
area C Galley
area D Cabin
area E Bridge
kind l sit barrel
kind j sit cargo pallet
kind e block corner counter
kind b sit bed
kind x block ship wheel
climb e
grid Ship 6 6
Ex. E.. E.. E.. Ce2 Ce2
B.. B.. B.. C.. Ce2 C..
B.. B.. C.. C.. C.. C..
A.. B.. B.. Bj1 Bj1 C..
Al. A.. D.. D.. B.. C..
Al. A.. Db3 Db3 Bl. Bl.
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Viola f
clue A only beside j
clue B only beside l
clue C offset A * -2
clue C is row 3
clue D only on b
clue E is areacorner
clue E is col 6
extra B is not border
extra C is in B
extra E is corner
solution A=1:4:3 B=1:5:2 C=1:3:1 D=1:6:4 E=1:1:6 V=1:2:5
''',
  ),
  FrozenBookCase(
    number: 28,
    id: 'book-cat-06-28',
    tier: 'normal',
    size: '7x7',
    sha256: '960933ef6bba777ea25ef07abeb3e8ff12aa76684e167dfdc404db9bb86203a0',
    text: '''
case book-cat-06-28
title The Hidden Cat Treat Bag in the Bow
setting ship
area A Bridge
area B Bow
area C Galley
area D Deck
area E Cabin
area F Hold
kind x block ship wheel
kind a block anchor winch
kind p sit rope coil
kind i block kitchen worktop
kind l sit barrel
kind b sit bed
kind r sit rug
kind k block crate
climb i k
grid Ship 7 7
E.. E.. F.. F.. F.. F.. F..
E.. E.. F.. Fk. F.. Fk. F..
E.. Eb2 E.. A.. Dl. D.. D..
E.. Eb2 E.. A.. D.. C.. Ci1
Er. Er. E.. Ax. C.. C.. Ci1
E.. E.. Bp. Bp. B.. B.. C..
B.. B.. Ba. B.. B.. B.. C..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eva f
person F Finn m
silent V Viola f
clue A is on l
clue B only beside i
clue C dir E -1 1
clue C is line col k
clue D is on b
clue E is corner
clue F is in B
extra B is line row i
extra C is in F
extra E is line row a
extra F only beside a
solution A=1:3:5 B=1:5:6 C=1:1:4 D=1:4:2 E=1:7:1 F=1:6:3 V=1:2:7
''',
  ),
  FrozenBookCase(
    number: 29,
    id: 'book-cat-06-29',
    tier: 'normal',
    size: '7x7',
    sha256: '65487959b7166f303bb7997fbaf666f73f2038ede6b9b1e600f60697316480ff',
    text: '''
case book-cat-06-29
title The Hidden Sardine Tin in the Cabin
setting ship
area A Bow
area B Deck
area C Bridge
area D Hold
area E Galley
area F Cabin
kind l sit barrel
kind k block crate
kind x block ship wheel
kind m block cargo net
kind i block kitchen worktop
kind b sit bed
kind c sit chair
climb k i
grid Ship 7 7
B.. B.. C.. C.. Cx. C.. C..
Bk. B.. F.. F.. C.. C.. Cx.
A.. Al. F.. Fb3 Fb3 Fc. F..
E.. A.. F.. F.. D.. D.. D..
E.. E.. Fc. F.. D.. D.. D..
Ei2 E.. Dm1 Dm1 Dm1 D.. D..
Ei2 D.. D.. D.. Dk. Dk. D..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Victor m
clue A is line col c
clue B is on i
clue C is beside c
clue C alone
clue D offset B 1 *
clue D is not beside k
clue E is col 5
clue F dir E -1 0
clue F only beside l
extra A is line row k
extra A is row 2
extra C is row 3
extra D is beside m
extra E is line col k
extra E is line row c
solution A=1:2:6 B=1:6:1 C=1:3:7 D=1:7:3 E=1:5:5 F=1:4:2 V=1:1:4
''',
  ),
  FrozenBookCase(
    number: 30,
    id: 'book-cat-06-30',
    tier: 'hard',
    size: '7x7',
    sha256: '30e0a957e1cabb9052100da88135a4f097b4c5a2e422b9c8a6272fc95dc10341',
    text: '''
case book-cat-06-30
title The Hidden Sock in the Cabin
setting ship
area A Deck
area B Bow
area C Galley
area D Cabin
area E Hold
area F Bridge
kind l sit barrel
kind n sit long bench
kind i block kitchen worktop
kind b sit bed
kind s block corner desk
kind c sit chair
kind x block ship wheel
climb i s
grid Ship 7 7
Fx. F.. C.. C.. D.. Dc. Ds4
F.. F.. C.. C.. D.. Ds4 Ds4
A.. A.. Ci2 Ci2 D.. D.. D..
Al. A.. E.. E.. Db3 D.. D..
Al. El. E.. E.. Db3 D.. D..
E.. E.. Bn1 Bn1 Bn1 D.. D..
El. B.. B.. B.. B.. B.. B..
open Ship 3 2 E door
open Ship 3 3 S door
person A Anna f
person B Bea f hat
person C Cora f hat
person D Dana f
person E Eva f
person F Finn m
silent V Vanda f
clue A dir E 1 1
clue B only beside c
clue C is beside b
clue D is front door
clue E is row 5
clue F is in A|B
clue F is line col n
extra A is in D|E
extra A is line row n
extra B only on s
extra C is line col c
extra D is row 3
extra E is areacorner
extra E is in A|E
solution A=1:6:2 B=1:1:7 C=1:4:6 D=1:3:3 E=1:5:1 F=1:7:5 V=1:2:4
''',
  ),
  FrozenBookCase(
    number: 31,
    id: 'book-cat-07-31',
    tier: 'normal',
    size: '6x6',
    sha256: '44234c2f29aed8a834a5d85cbc5e150f9ce2f3a0a1fb7b0508fc34a58771e9e2',
    text: '''
case book-cat-07-31
title The Secret Mouse in the Rocks
setting beach
area A Sand
area B Rocks
area C Cafe
area D Sea
area E Dunes
closed D
kind s sit surfboard
kind k sit rock
kind 2 block corner cafe counter
kind y sit dune
kind i sit picnic blanket
climb 2
grid Beach 6 6
E.. E.. B.. Bk. D.. A..
E.. E.. E.. Dk. D.. A..
E.. Ei3 D.. D.. D.. As1
E.. Ei3 D.. Dk. A.. As1
E.. Ey. C.. C.. C22 C..
E.. E.. C.. C.. C22 C22
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
silent V Val m
clue A offset D * 1
clue A is on k
clue B is in E
clue C is not border
clue C is beside y
clue D is row 5
clue E is row 1
extra A is in D
extra B is line row s
extra B only beside i
extra D is in C
extra D is line row 2
extra E is corner
solution A=1:2:4 B=1:3:1 C=1:4:2 D=1:5:3 E=1:1:6 V=1:6:5
''',
  ),
  FrozenBookCase(
    number: 32,
    id: 'book-cat-07-32',
    tier: 'normal',
    size: '6x6',
    sha256: '040c49832eedc26bdfd9bf283a87ed47e16bd4149de0c63903d6032ba03e1d54',
    text: '''
case book-cat-07-32
title The Secret Kitten in the Sand
setting beach
area A Sea
area B Rocks
area C Cafe
area D Dunes
area E Sand
closed A
kind s sit surfboard
kind j block beach ball
kind k sit rock
kind 2 block corner cafe counter
kind y sit dune
kind i sit picnic blanket
kind w sit towel
climb 2
grid Beach 6 6
C22 C22 C.. A.. Aj. D..
C.. C22 C.. A.. A.. Dy.
C.. C.. C.. A.. As1 A..
E.. E.. E.. A.. As1 A..
Ew. E.. E.. E.. E.. B..
Ei3 Ei3 E.. Bk. B.. B..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
silent V Victor m
clue A is beside 2
clue B only on s
clue C is col 3
clue D is row 5
clue E is not border
clue E alone
extra A is row 2
extra C is line row 2
extra D is border
extra E is line col i
solution A=1:2:1 B=1:3:5 C=1:1:3 D=1:5:6 E=1:4:2 V=1:6:4
''',
  ),
  FrozenBookCase(
    number: 33,
    id: 'book-cat-07-33',
    tier: 'normal',
    size: '7x7',
    sha256: 'c75b1367033a8503fda20c1d430daa44454546015bcbfd0872c2c8230b8bc3e6',
    text: '''
case book-cat-07-33
title The Secret Fish in the Cafe
setting beach
area A Sand
area B Pier
area C Cafe
area D Dunes
area E Sea
area F Rocks
closed E
kind i sit picnic blanket
kind 3 sit deckchair
kind 1 sit barrel
kind n block counter
kind c sit chair
kind y sit dune
kind s sit surfboard
kind k sit rock
kind g block rock pool
climb n
grid Beach 7 7
C.. C.. B.. Dy. D.. D.. A..
C.. C.. B.. Ai1 Ai1 A.. A..
Cc. C.. B.. B3. F.. Fk. F..
C.. Cn2 Cn2 B3. F.. F.. F..
B.. B.. B.. B.. B.. E.. Fg4
E.. B.. B1. B.. E.. E.. Fg4
E.. E.. E.. Es3 Es3 F.. F..
person A Adam m
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Faye f
silent V Vlad m
clue A dir B 1 1
clue A is not border
clue B is not beside 3
clue C is line col i
clue D dir B -1 1
clue D is in C
clue E only beside y
clue F is beside 1
extra A is beside k
extra B is col 1
extra B is line row 3
extra C is areacorner
extra C is in B
extra D is col 2
extra F is line col n
solution A=1:4:6 B=1:3:1 C=1:6:4 D=1:2:2 E=1:1:5 F=1:5:3 V=1:7:7
''',
  ),
  FrozenBookCase(
    number: 34,
    id: 'book-cat-07-34',
    tier: 'normal',
    size: '7x7',
    sha256: 'bd57f1aa538a2a169dbb6fa78739177ce9c9c362fb8377dad39d9823542ff859',
    text: '''
case book-cat-07-34
title The Secret Ball of Wool in the Dunes
setting beach
area A Sand
area B Cafe
area C Rocks
area D Sea
area E Pier
area F Dunes
closed D
kind i sit picnic blanket
kind d sit sunbed
kind p block palm
kind 2 block corner cafe counter
kind x sit big rock
kind b sit boat
kind 1 sit barrel
kind y sit dune
climb 2
grid Beach 7 7
B.. B22 B.. B.. Db4 Db4 E..
C.. B22 B22 D.. D.. D.. E1.
C.. B.. B.. Fy. F.. D.. D..
C.. C.. C.. F.. F.. Fi5 Fi5
C.. Cx3 Cx3 F.. F.. A.. A..
Ap. A.. A.. A.. F.. A.. A..
A.. A.. A.. Ad. Ai1 Ai1 A..
person A Anna f
person B Ben m
person C Carl m
person D Dana f
person E Eli m
person F Finn m
silent V Vicky f
clue A only beside d
clue B is beside y
clue C offset F 3 *
clue D is line col 1
clue E only on x
clue F only on 2
extra C is col 6
extra C is on i
extra D is corner
extra F is col 2
solution A=1:6:4 B=1:3:5 C=1:4:6 D=1:7:7 E=1:5:3 F=1:1:2 V=1:2:1
''',
  ),
  FrozenBookCase(
    number: 35,
    id: 'book-cat-07-35',
    tier: 'hard',
    size: '7x7',
    sha256: '7c82cbd3cdf7676d2e4b9289ec34ba91af344de92c13e5dbad408c8010c8f682',
    text: '''
case book-cat-07-35
title The Secret Toy Bird in the Pier
setting beach
area A Rocks
area B Sea
area C Sand
area D Pier
area E Cafe
area F Dunes
closed B
kind k sit rock
kind i sit picnic blanket
kind x sit big rock
kind 3 sit deckchair
kind 2 block corner cafe counter
kind y sit dune
climb 2
grid Beach 7 7
E.. E.. E.. D3. D.. D.. D..
E.. E.. B.. Bx2 D3. D.. C..
E.. E.. E24 Bx2 B.. C.. C..
E.. E24 E24 B.. B.. Ci3 Ci3
Ak. E.. A.. B.. A.. Fy. F..
Ak. A.. Ai1 Ai1 A.. F.. F..
A.. A.. A.. A.. A.. A.. A..
person A Adam m
person B Ben m hat
person C Cora f hat
person D Dan m hat,glasses
person E Eli m
person F Faye f hat
silent V Vera f
clue A dir B -1 0
clue B dir A 0 1
clue B is in B
clue C is line col i
clue D is in A|D
clue D is col 6
clue E is line row x
clue F is beside y
clue * count 1 on k
extra A is in B|E
extra A is in A|E
extra C is on 2
extra D is border
extra E is in D
solution A=1:1:2 B=1:3:4 C=1:4:3 D=1:7:6 E=1:2:5 F=1:5:7 V=1:6:1
''',
  ),
  FrozenBookCase(
    number: 36,
    id: 'book-cat-08-36',
    tier: 'normal',
    size: '6x6',
    sha256: 'c59fbf276f589863e05f76754dbbb971c7e28b2490bc3c149dd209d68798237d',
    text: '''
case book-cat-08-36
title The Secret Collar Bell in the Potting Shed
setting flowers
area A Tea Garden
area B Tulip Beds
area C Flower Rows
area D Canal
area E Potting Shed
closed D
kind q block long table
kind h sit chair
kind g block flower bed
kind a block cart
kind 2 block flower stall
kind y block canoe
kind p block plant
climb q 2
grid Flower_Market 6 6
Ah. A.. A.. B.. B.. B..
Aq1 Aq1 A.. A.. Bg2 Bg2
Ep. C.. C.. C2. B.. Bg2
E.. C.. C.. C.. Ca. B..
C2. Ca. C.. Dy3 D.. D..
C.. C.. C.. Dy3 D.. D..
person A Adam m
person B Ben m
person C Carl m
person D Dana f
person E Eli m
silent V Vera f
clue A offset E -1 *
clue A is in B
clue B dir C -1 -1
clue B is on q
clue C is not in C
clue D with A
clue E is line col q
extra A is line col g
extra C is line row g
extra C is line col a
extra D is col 4
extra D is line col 2
extra E only beside a
extra E is line row a
solution A=1:4:6 B=1:2:2 C=1:3:5 D=1:1:4 E=1:5:1 V=1:6:3
''',
  ),
  FrozenBookCase(
    number: 37,
    id: 'book-cat-08-37',
    tier: 'normal',
    size: '6x6',
    sha256: 'a42d1e3a830c63efad0290691e836cd5be23eb3d1af161fbd50ad51a496ddc1a',
    text: '''
case book-cat-08-37
title The Secret Feather Toy in the Flower Rows
setting flowers
area A Flower Rows
area B Greenhouse
area C Canal Side
area D Canal
area E Tulip Beds
closed D
kind 2 block flower stall
kind p block plant
kind l block lamp
kind i block bicycle
kind x sit rock
kind g block flower bed
climb 2
grid Flower_Market 6 6
E.. E.. Eg1 Eg1 A2. A..
E.. E.. Eg1 C.. B.. B..
E.. E.. E.. C.. Bp. B..
E.. Ci. C.. C.. Ci. C..
E.. C.. C.. Cl. D.. D..
Cl. C.. D.. Dx. D.. D..
person A Adam m
person B Bea f
person C Cora f
person D Dan m
person E Eli m
silent V Val m
clue A is not beside l
clue B only beside 2
clue C offset A * -1
clue C with D
clue D dir A 0 -1
clue E is beside g
extra A is line row g
extra A is line col p
extra C is line col g
extra D is areacorner
extra D is line col i
extra E is not border
solution A=1:2:5 B=1:1:6 C=1:4:4 D=1:6:2 E=1:3:3 V=1:5:1
''',
  ),
  FrozenBookCase(
    number: 38,
    id: 'book-cat-08-38',
    tier: 'normal',
    size: '7x7',
    sha256: '4d6adf1a2afb467f87d0c631a75943ee062f073cdf88b198c182e2a71b864440',
    text: '''
case book-cat-08-38
title The Secret Cat Treat Bag in the Greenhouse
setting flowers
area A Tea Garden
area B Canal Side
area C Canal
area D Flower Rows
area E Tulip Beds
area F Greenhouse
closed C
kind t block table
kind h sit chair
kind f block planter
kind l block lamp
kind w block duck
kind c block crate
kind g block flower bed
kind 2 block flower stall
climb t c 2
grid Flower_Market 7 7
E.. Eg3 Eg3 D.. Df2 D.. D..
E.. Eg3 D.. D.. Df2 D.. D..
E.. E.. B.. B.. Fg4 Fg4 Dc.
E.. E.. B.. B.. Fg4 F.. D..
E2. E.. Bf1 B.. At. F.. F..
C.. Cw. Bf1 Bl. Ah. F.. F..
C.. C.. B.. B.. A.. A.. F..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
person F Finn m
silent V Vicky f
clue A dir B -1 -1
clue A is line col 2
clue B is in D
clue C only beside c
clue D only beside 2
clue E is col 3
clue E is border
clue F is on h
extra A is line row f
extra B is beside f
extra B is row 2
solution A=1:1:1 B=1:2:6 C=1:4:7 D=1:5:2 E=1:7:3 F=1:6:5 V=1:3:4
''',
  ),
  FrozenBookCase(
    number: 39,
    id: 'book-cat-08-39',
    tier: 'normal',
    size: '7x7',
    sha256: '0be23adbd53ef13887245de083f9b901c287cce252460aef4d704a99633623ed',
    text: '''
case book-cat-08-39
title The Old Sardine Tin in the Greenhouse
setting flowers
area A Canal Side
area B Greenhouse
area C Potting Shed
area D Canal
area E Flower Rows
area F Tea Garden
closed D
kind i block bicycle
kind p block plant
kind f block planter
kind y block canoe
kind x sit rock
kind a block cart
kind t block table
kind h sit chair
kind u block hedge
climb t
grid Flower_Market 7 7
F.. F.. D.. D.. D.. Dx. D..
F.. Fu4 Dx. D.. D.. D.. Bp.
F.. Fu4 Dy2 Dy2 D.. D.. B..
Fh. Ft. E.. C.. D.. D.. D..
F.. F.. Ea. C.. C.. C.. D..
F.. F.. E.. E.. C.. Cf1 Cf1
Ai. A.. Ef3 Ef3 E.. E.. C..
person A Anna f
person B Bea f
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Vanda f
clue A is in E
clue B offset F 3 *
clue B is col 5
clue C dir A 1 1
clue D with B
clue E is line col f
clue F is line row p
extra A is beside f
extra A is row 6
extra B is not border
extra C is line col x
extra C is areacorner
extra D is line col y
extra D is line row h
extra E is border
extra E is line col p
solution A=1:6:3 B=1:5:5 C=1:7:6 D=1:4:4 E=1:3:7 F=1:2:1 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 40,
    id: 'book-cat-08-40',
    tier: 'hard',
    size: '7x7',
    sha256: '454f8b103829eaf40c0995860b1313da69870e4046c65338c63332293776045e',
    text: '''
case book-cat-08-40
title The Secret Sock in the Flower Rows
setting flowers
area A Tea Garden
area B Canal
area C Canal Side
area D Potting Shed
area E Flower Rows
area F Greenhouse
closed B
kind t block table
kind h sit chair
kind w block duck
kind b sit bench
kind l block lamp
kind p block plant
kind e sit basket
kind a block cart
kind j sit wagon
kind f block planter
kind o sit stool
climb t
grid Flower_Market 7 7
B.. B.. B.. Bw. C.. C.. Cb.
Dp. De. D.. C.. Cl. C.. C..
D.. D.. D.. Dp. C.. Cb. C..
D.. D.. D.. D.. F.. F.. C..
De. D.. Ej1 Ej1 Ft. Fo. A..
D.. Ea. E.. E.. F.. F.. Ah.
E.. E.. E.. E.. Ff2 Ff2 At.
person A Adam m glasses
person B Ben m hat,scarf
person C Cora f
person D Dana f hat
person E Eva f hat
person F Finn m hat,scarf
silent V Val m
clue A alonewith B
clue B is areacorner
clue C only beside p
clue C is col 1
clue D is row 1
clue E is line col e
clue F is on t
clue F is in E|F
clue * count 0 on b
extra A is not border
extra A is in A|E
extra B is in B|E
extra B is border
extra D is line row b
extra E is in C|D
extra E is line col a
solution A=1:6:3 B=1:7:4 C=1:3:1 D=1:1:6 E=1:4:2 F=1:5:5 V=1:2:7
''',
  ),
  FrozenBookCase(
    number: 41,
    id: 'book-cat-09-41',
    tier: 'hard',
    size: '7x7',
    sha256: 'a11d652c30424c2843099923258374ba34bab87bb7609e6d5158a799893f1c10',
    text: '''
case book-cat-09-41
title The Forgotten Mouse in the Bakery
setting paris
area A Terrace
area B Boulevard
area C Bakery
area D Bistro
area E Plaza
area F Kiosk Corner
kind h sit chair
kind 0 block planter
kind t sit tree
kind v block counter
kind a block table
kind e sit statue
kind k block kiosk
climb v a k
grid Paris 7 7
Ee. E.. F.. Bt. C.. Cv2 C..
Fk. F.. F.. B.. C.. Cv2 C..
F.. F.. F.. B.. C.. D.. D..
A01 F.. B.. B.. Bt. Da. Dh.
A01 A.. A.. D.. D.. Dv3 Dv3
A.. A.. A.. Ah. D.. D.. D..
A.. A.. A.. A.. Ah. D.. D..
person A Adam m
person B Bea f
person C Carl m hat,scarf
person D Dana f glasses,scarf
person E Eli m hat,scarf
person F Finn m
silent V Vera f
clue A is beside h
clue B is row 3
clue C is line row k
clue D is col 3
clue E dir A 1 -1
clue E is in D
clue F is not beside v
clue F is in C
extra A is line row 0
extra B is in D|F
extra B is in A|F
extra C is not border
extra C is line col h
extra D is in A
extra D is line row h
extra E is areacorner
extra F is on v
solution A=1:5:7 B=1:3:1 C=1:2:4 D=1:7:3 E=1:6:5 F=1:1:6 V=1:4:2
''',
  ),
  FrozenBookCase(
    number: 42,
    id: 'book-cat-09-42',
    tier: 'hard',
    size: '7x7',
    sha256: '90f36253db720aa76c1ebb41d4d08eec019e235040a7e56eda21cb6caba6e243',
    text: '''
case book-cat-09-42
title The Forgotten Kitten in the Bookshop
setting paris
area A Bistro
area B Bakery
area C Kiosk Corner
area D Bookshop
area E Terrace
area F Plaza
kind a block table
kind h sit chair
kind x block corner counter
kind q sit basket
kind k block kiosk
kind d block bookshelf
kind n sit long bench
kind f block fountain
climb a x k d
grid Paris 7 7
F.. Ff. Ck. C.. C.. A.. A..
F.. F.. D.. Dd. B.. A.. Ah.
F.. B.. B.. B.. B.. A.. Aa.
E.. B.. E.. Bx1 Bx1 A.. A..
En2 E.. E.. E.. Bx1 B.. A..
En2 E.. E.. B.. B.. B.. A..
En2 E.. Bq. B.. B.. Ah. Aa.
open Paris 5 7 E window
open Paris 7 5 S window
person A Anna f hat,glasses,scarf
person B Bea f glasses
person C Cora f hat,glasses,scarf
person D Dan m
person E Eva f hat
person F Finn m hat
silent V Vicky f
clue A only on n
clue B is not on n
clue C is on x
clue D is beside k
clue E is front window
clue F others glasses 1
clue F is on q
extra B is line col f
extra B is line row h
extra C is col 5
solution A=1:6:1 B=1:2:2 C=1:4:5 D=1:1:4 E=1:5:7 F=1:7:3 V=1:3:6
''',
  ),
  FrozenBookCase(
    number: 43,
    id: 'book-cat-09-43',
    tier: 'hard',
    size: '8x8',
    sha256: '784b93bbae3d80f33e02e168849fcff8d95b807253e1c060f75ee58194ac6ce2',
    text: '''
case book-cat-09-43
title The Forgotten Fish in the Terrace
setting paris
area A Bakery
area B Boulevard
area C Bookshop
area D Bistro
area E Kiosk Corner
area F Terrace
area G Plaza
kind v block counter
kind c sit car
kind d block bookshelf
kind 6 block shop counter
kind g sit rug
kind y block long table
kind h sit chair
kind k block kiosk
kind o block hedge
kind 0 block planter
kind n sit long bench
climb v d 6 y k
grid Paris 8 8
A.. A.. F.. F06 F06 G.. D.. D..
A.. A.. F.. F.. G.. G.. Dh. D..
Av1 Av1 F.. G.. G.. G.. Dy4 D..
C.. C.. C.. Gn7 Gn7 Gn7 Dy4 D..
C.. C.. C.. Cg. G.. E.. E.. E..
C.. C.. C63 C.. E.. Eo5 Eo5 Ek.
C.. Cd. C63 Cd. C.. Bc2 Bc2 E..
C.. Cg. C.. C.. C.. C.. B.. B..
person A Adam m glasses
person B Ben m hat
person C Cora f
person D Dan m scarf
person E Eva f hat
person F Faye f hat,glasses,scarf
person G Gina f
silent V Vlad m
clue A dir B -1 1
clue A is beside 0
clue B is in C|D
clue C is row 6
clue D others any 2
clue D dir G -1 -1
clue E offset A 1 *
clue F is in F|G
clue G is line col d
clue G is line col v
clue * count 0 on g
extra B is row 8
extra B is beside g
extra C is in A|E
extra D is in C
extra E is not border
extra E is in D
extra F is line col o
extra F is areacorner
extra G is in B|C
solution A=1:2:4 B=1:8:3 C=1:6:5 D=1:4:1 E=1:3:7 F=1:1:6 G=1:5:2 V=1:7:8
''',
  ),
  FrozenBookCase(
    number: 44,
    id: 'book-cat-09-44',
    tier: 'hard',
    size: '8x8',
    sha256: '63ad25f5656397214ab8128f88a1effa209499d33ecbd7002a937a4cb5efc744',
    text: '''
case book-cat-09-44
title The Forgotten Ball of Wool in the Bakery
setting paris
area A Bakery
area B Boulevard
area C Terrace
area D Bistro
area E Plaza
area F Bookshop
area G Kiosk Corner
kind v block counter
kind h sit chair
kind t sit tree
kind n sit long bench
kind a block table
kind b sit bench
kind 2 block bookcase
kind k block kiosk
kind i block bin
climb v a 2 k
grid Paris 8 8
C.. Cn2 Cn2 Cn2 C.. C.. C.. B..
Gk. C.. Ch. Ca. G.. C.. B.. Bt.
G.. G.. G.. G.. G.. C.. F.. F..
G.. G.. G.. G.. G.. G.. F.. E..
G.. Gi. G.. G.. G.. F.. F.. Eb.
Av1 Av1 A.. Gi. G.. F23 Dh. Da.
Ah. A.. A.. A.. A.. F23 D.. D..
A.. A.. A.. A.. D.. D.. D.. D..
person A Adam m glasses
person B Bea f
person C Cora f hat
person D Dana f glasses
person E Eli m
person F Faye f glasses
person G Gus m scarf
silent V Vlad m
clue A is row 4
clue B only on v
clue C offset A * 3
clue C is not border
clue D is in C|E
clue E dir A 1 1
clue E is in C|G
clue F is line col v
clue F others any 1
clue G is line col n
clue * count 1 on n
extra A is in A|G
extra A is line col i
extra C is in A|D
extra D is in C|D
extra D is line col 2
extra E is in B|G
extra F is in A|C
extra G is in F|G
extra G is line col h
solution A=1:4:4 B=1:6:1 C=1:7:7 D=1:2:6 E=1:5:5 F=1:1:2 G=1:3:3 V=1:8:8
''',
  ),
  FrozenBookCase(
    number: 45,
    id: 'book-cat-09-45',
    tier: 'expert',
    size: '8x8',
    sha256: 'dde84d1edaeabe9f6ee71995ca6bbf4f1f7f1f4519cfbc4170dddb5d15cdb701',
    text: '''
case book-cat-09-45
title The Forgotten Toy Bird in the Bistro
setting paris
area A Boulevard
area B Bookshop
area C Bakery
area D Bistro
area E Kiosk Corner
area F Terrace
area G Plaza
kind m sit bus
kind d block bookshelf
kind x block corner counter
kind y block long table
kind h sit chair
kind k block kiosk
kind o block hedge
kind 0 block planter
kind 1 block flower bed
climb d x y k
grid Paris 8 8
B.. G.. G16 G16 G.. G.. C.. C..
B.. G.. G.. G16 E.. C.. C.. Cx2
B.. Bd. B.. G.. E.. E.. Cx2 Cx2
D.. Dh. D.. E.. Eo4 A.. C.. C..
D.. Dy3 E.. Ek. Eo4 A.. Am1 A..
D.. Dy3 E.. E.. E.. F.. Am1 A..
F.. F05 F05 Fh. F.. F.. Am1 A..
F.. Fh. F.. F.. F.. F.. F.. A..
open Paris 3 7 W door
person A Adam m hat
person B Ben m
person C Cora f
person D Dan m
person E Eli m glasses
person F Faye f hat,glasses,scarf
person G Gus m glasses
silent V Val m
clue A is areacorner
clue B offset E 2 *
clue B with C
clue C is not beside 1
clue D is row 8
clue D dir A 1 1
clue E is on h
clue F is sees 1
clue G others f 0
clue G offset C -3 *
clue G others hat 1
clue * count 0 on m
extra A is not sees h
extra A is not sees m
extra B is in A|E
extra C is line row o
extra C is in A|G
extra D is sees h
extra E is col 2
extra F is beside 1
extra F is border
solution A=1:3:3 B=1:6:8 C=1:5:6 D=1:8:7 E=1:4:2 F=1:1:5 G=1:2:1 V=1:7:4
''',
  ),
  FrozenBookCase(
    number: 46,
    id: 'book-cat-10-46',
    tier: 'hard',
    size: '7x7',
    sha256: 'bf83f6972f4dcfcd0bd23eba8474effdc32b3e38ac22bf636120aa0456d71846',
    text: '''
case book-cat-10-46
title The Forgotten Collar Bell in the Cellar
setting flats
area A Cellar
area B Laundry
area C Roof Terrace
area D Living Room
area E Courtyard
area F Stairwell
kind h block shelf
kind w block washer
kind z block wardrobe
kind p block plant
kind s sit sofa
kind r sit rug
kind a sit tree
kind b block bicycle
climb h w z
grid Apartment_Building 7 7
D.. D.. D.. D.. D.. D.. F..
D.. D.. D.. D.. Ds2 F.. F..
D.. D.. D.. Dr. Ds2 F.. Fb.
B.. B.. B.. B.. A.. Ah. A..
Ea. B.. B.. Bz1 Bz1 C.. C..
E.. E.. B.. Bw. B.. Cp. C..
E.. Ea. E.. B.. Cp. C.. C..
person A Adam m
person B Ben m scarf
person C Carl m hat,glasses,scarf
person D Dana f scarf
person E Eli m hat
person F Faye f hat
silent V Vera f
clue A is beside r
clue B only beside p
clue C others f 0
clue D is on z
clue D only beside w
clue E is in F
clue F offset B -3 *
clue F is line col a
clue * count 0 on s
clue * group f not border
extra A is row 3
extra B is border
extra C is beside a
extra C is line row w
extra E only beside b
extra F is in B|E
solution A=1:3:3 B=1:7:6 C=1:6:1 D=1:5:4 E=1:2:7 F=1:4:2 V=1:1:5
''',
  ),
  FrozenBookCase(
    number: 47,
    id: 'book-cat-10-47',
    tier: 'hard',
    size: '7x7',
    sha256: '4bf7e51f8caa32f4cf372a09b7d06a16ca59a8aae7d25605bbcd726a4ed32427',
    text: '''
case book-cat-10-47
title The Forgotten Feather Toy in the Cellar
setting flats
area A Stairwell
area B Roof Terrace
area C Cellar
area D Living Room
area E Bedroom
area F Courtyard
kind p block plant
kind 5 sit corner bench
kind l sit barrel
kind q sit long sofa
kind r sit rug
kind e sit bed
kind c sit chair
kind 4 block planter
grid Apartment_Building 7 7
E.. E.. Ec. E.. A.. A.. Ap.
C.. E.. E.. Ee3 D.. D.. Dq2
Cl. E.. E.. Ee3 D.. D.. Dq2
E.. E.. E.. F44 F.. Dr. Dq2
B.. B.. B.. F44 F.. F.. B..
B.. B.. B.. B.. B.. B.. B51
Bp. B.. B.. B.. Bp. B51 B51
person A Anna f scarf
person B Bea f hat,glasses,scarf
person C Cora f scarf
person D Dana f hat
person E Eva f hat,glasses,scarf
person F Faye f hat,scarf
silent V Vince m
clue A is in C|D
clue B is row 7
clue B with D
clue C dir A 1 -1
clue C is beside q
clue D is col 2
clue E is in B
clue F is line row 4
clue F is not border
extra A is in D|F
extra A only on q
extra B is line row 5
extra C is line col r
extra D is in B|C
extra E is beside p
extra E is line col p
extra F is in B|E
solution A=1:2:7 B=1:7:4 C=1:3:6 D=1:5:2 E=1:6:5 F=1:4:3 V=1:1:1
''',
  ),
  FrozenBookCase(
    number: 48,
    id: 'book-cat-10-48',
    tier: 'hard',
    size: '8x8',
    sha256: '1eeab12daca14aa7198bd21df9ebda57d19ff10becc990db5ceb1385d301e823',
    text: '''
case book-cat-10-48
title The Forgotten Cat Treat Bag in the Bedroom
setting flats
area A Living Room
area B Laundry
area C Courtyard
area D Roof Terrace
area E Stairwell
area F Cellar
area G Bedroom
kind s sit sofa
kind r sit rug
kind w block washer
kind b block bicycle
kind p block plant
kind g sit long bench
kind z block wardrobe
kind h block shelf
kind e sit bed
climb w z h
grid Apartment_Building 8 8
F.. Fh. F.. F.. D.. C.. Cb. C..
F.. Fz3 Fz3 G.. D.. C.. D.. Dp.
F.. F.. F.. Ge5 D.. D.. Dg2 D..
F.. Fz4 F.. Ge5 D.. D.. Dg2 Dp.
F.. Fz4 F.. G.. D.. D.. Dg2 D..
B.. B.. B.. As1 As1 Er. E.. E..
B.. B.. B.. A.. Ar. E.. Er. E..
Bw. B.. A.. A.. A.. E.. E.. E..
person A Adam m scarf
person B Bea f glasses
person C Carl m
person D Dan m hat
person E Eli m glasses
person F Faye f hat
person G Gina f glasses
silent V Vicky f
clue A dir G 1 0
clue A is line col b
clue B is row 2
clue C is corner
clue D is beside h
clue E is line row z
clue E only beside g
clue F is line row e
clue G is col 2
clue * group hat beside z
extra A is in E
extra B is in F|G
extra B is not border
extra C is in E|F
extra D is row 1
extra E is line row g
extra F is in A|F
extra F is border
extra G is in B|D
extra G is line row r
solution A=1:7:7 B=1:2:4 C=1:8:8 D=1:1:3 E=1:5:6 F=1:4:1 G=1:6:2 V=1:3:5
''',
  ),
  FrozenBookCase(
    number: 49,
    id: 'book-cat-10-49',
    tier: 'hard',
    size: '8x8',
    sha256: 'dfa38d9391e7ef8bfb17ead1ba6829954588d7a63bdc91937750388f1001d2ea',
    text: '''
case book-cat-10-49
title The Forgotten Sardine Tin in the Cellar
setting flats
area A Living Room
area B Cellar
area C Bedroom
area D Roof Terrace
area E Stairwell
area F Courtyard
area G Laundry
kind s sit sofa
kind r sit rug
kind d block crate
kind e sit bed
kind 4 block planter
kind c sit chair
kind g sit long bench
kind b block bicycle
kind i block bin
kind w block washer
kind 2 block cardboard box
kind 3 block clothes rack
climb d w 2
grid Apartment_Building 8 8
B.. Bd. B.. B.. B.. E.. A.. A..
B.. Bd. F.. E.. E.. E.. As1 As1
F.. Fi. F.. E.. E.. Eb. Eb. Ar.
Dc. D.. D43 E.. E.. Eg4 Eg4 Eg4
D.. D.. D43 Ce2 Ce2 C.. E.. E..
D.. D.. D.. G35 C.. G.. E.. E..
D.. G.. G.. G35 G.. G.. G.. G..
G.. G.. G.. Gw. G.. G.. G.. G2.
person A Anna f
person B Bea f glasses
person C Cora f
person D Dan m
person E Eva f hat,scarf
person F Faye f hat,glasses,scarf
person G Gus m
silent V Vanda f
clue A is on w
clue B is row 5
clue C is beside 3
clue D only beside r
clue E is line col 4
clue F is line row d
clue G others f 1
clue G is beside 4
extra B is in C|D
extra B is in B|D
extra C is not border
extra E is in A|F
extra F is in C|E
extra F is areacorner
extra G is col 2
solution A=1:8:4 B=1:5:1 C=1:7:5 D=1:2:8 E=1:3:3 F=1:1:6 G=1:4:2 V=1:6:7
''',
  ),
  FrozenBookCase(
    number: 50,
    id: 'book-cat-10-50',
    tier: 'expert',
    size: '8x8',
    sha256: 'ef5263b7e13fb74182baca7ec0055d5df28f4a6f592a26e21690a7921ff42bc5',
    text: '''
case book-cat-10-50
title The Forgotten Sock in the Bedroom
setting flats
area A Stairwell
area B Cellar
area C Bedroom
area D Living Room
area E Laundry
area F Courtyard
area G Roof Terrace
kind j sit steps
kind b block bicycle
kind r sit rug
kind z block wardrobe
kind e sit bed
kind s sit sofa
kind w block washer
kind i block bin
kind c sit chair
climb z w
grid Apartment_Building 8 8
A.. A.. A.. A.. C.. Ce3 Ce3 C..
Ar. A.. A.. C.. C.. C.. Ew. E..
A.. A.. A.. A.. C.. C.. E.. E..
A.. A.. A.. Ds4 Ds4 D.. E.. E..
A.. A.. A.. Dr. D.. Fi. F.. F..
Ab. A.. Aj1 G.. G.. G.. B.. Bz2
A.. A.. Aj1 G.. Gc. Gc. B.. Bz2
Ab. A.. Aj1 G.. G.. G.. B.. B..
person A Adam m scarf
person B Ben m scarf
person C Carl m
person D Dan m hat
person E Eva f
person F Faye f
person G Gus m
silent V Vera f
clue A is line row r
clue B offset G * -1
clue C is in D|F
clue D is beside z
clue E notwith B
clue F offset D -3 *
clue G dist C 7
clue G is in F|G
clue * count 1 on s
extra A is in A|B
extra A is sees r
extra B is not sees c
extra B is not sees e
extra C is row 5
extra C is in C|F
extra D is areacorner
extra E is not sees j
extra E is in D|G
extra F is line col b
extra F is beside r
extra G is line row b
solution A=1:2:2 B=1:1:3 C=1:5:8 D=1:6:7 E=1:4:5 F=1:3:1 G=1:8:4 V=1:7:6
''',
  ),
  FrozenBookCase(
    number: 51,
    id: 'book-cat-11-51',
    tier: 'expert',
    size: '8x8',
    sha256: '84fe6f9e68c0200f47dc5a846103342e135bf9d6c9c147ed397854a1e648cb22',
    text: '''
case book-cat-11-51
title The Old Mouse in the Hall
setting catcafe
area A Garden
area B Reading Nook
area C Play Room
area D Cafe Room
area E Kitchen
area F Hall
area G Nap Room
kind 0 sit tree
kind r block bookshelf
kind q sit long sofa
kind n sit rug
kind k sit cat tree
kind b block table
kind a sit chair
kind u block corner counter
kind y sit long bench
kind j sit cat bed
climb r b u
grid Cat_Cafe 8 8
A.. A.. A0. A.. A.. D.. Db. D..
C.. Ck2 A.. A0. D.. D.. Da. D..
C.. Ck2 B.. B.. Da. D.. D.. E..
C.. G.. G.. B.. Db. E.. E.. Eu3
G.. G.. Gj. Bq1 E.. E.. Eu3 Eu3
Gj. G.. B.. Bq1 E.. F.. F.. F..
B.. B.. Bn. Bq1 F.. F.. F.. F..
B.. Br. B.. Fn. Fy4 Fy4 Fy4 F..
open Cat_Cafe 1 2 S door
open Cat_Cafe 2 3 S door
open Cat_Cafe 3 2 S door
open Cat_Cafe 7 2 N door
open Cat_Cafe 3 4 E door
open Cat_Cafe 6 4 E door
open Cat_Cafe 3 8 E window
open Cat_Cafe 8 4 S window
person A Adam m hat,glasses,scarf
person B Bea f glasses,scarf
person C Cora f
person D Dana f glasses
person E Eli m scarf
person F Finn m glasses
person G Gina f
silent V Vicky f
clue A is not sees u
clue B is line col j
clue C is beside n
clue C alonewith B F
clue D diag G
clue E is in C|D
clue E is line row a
clue F offset G * 2
clue G only beside j
clue G dist D 8
extra A is not sees n
extra A is in A|E
extra B is not sees r
extra B is not sees j
extra C is line row r
extra D is not sees a
extra D is in A|D
extra E is sees a
extra F is in B|F
extra F is in B
extra G is line col r
solution A=1:6:5 B=1:7:1 C=1:8:3 D=1:1:6 E=1:2:8 F=1:3:4 G=1:5:2 V=1:4:7
''',
  ),
  FrozenBookCase(
    number: 52,
    id: 'book-cat-11-52',
    tier: 'expert',
    size: '8x8',
    sha256: 'e7f0fdc936f781546ef12432cf7e1d8afde58dc724b54bfd512e1f15f39a798e',
    text: '''
case book-cat-11-52
title The Old Kitten in the Nap Room
setting catcafe
rule notouch
area A Kitchen
area B Garden
area C Reading Nook
area D Play Room
area E Nap Room
area F Cafe Room
area G Hall
kind u block corner counter
kind 0 sit tree
kind r block bookshelf
kind k sit cat tree
kind j sit cat bed
kind h block scratching post
kind d block counter
kind i block cardboard box
kind n sit rug
climb u r d i
grid Cat_Cafe 8 8
E.. E.. G.. G.. G.. Gn. G.. G..
E.. E.. Gi. G.. G.. G.. Gi. G..
E.. Ej. Fd3 Fd3 F.. F.. F.. A..
Ej. E.. E.. F.. F.. F.. F.. A..
Dk2 D.. D.. D.. Fd4 Fd4 F.. A..
Dk2 D.. D.. Dj. C.. Cr. A.. A..
D.. D.. D.. D.. B.. Au1 Au1 A..
D.. Dh. D.. B0. B.. Au1 A.. A..
open Cat_Cafe 2 2 E door
open Cat_Cafe 3 7 N door
open Cat_Cafe 5 8 W door
open Cat_Cafe 5 3 N door
open Cat_Cafe 8 4 W door
open Cat_Cafe 7 6 W door
person A Anna f
person B Ben m
person C Cora f
person D Dan m
person E Eli m
person F Faye f
person G Gina f
silent V Vince m
clue A is front door
clue B diag D
clue B only beside j
clue C is areacorner
clue D notwith F
clue E dist G 12
clue E others f 1
clue F dir D -1 1
clue G is not in G
clue * group m border
extra A is row 2
extra A is in B|G
extra B is in E
extra C is in C
extra D is in A|E
extra D is not sees u
extra E is in D|G
extra F is in F|G
extra F is sees d
extra G is sees h
extra G only beside h
solution A=1:2:3 B=1:3:1 C=1:6:5 D=1:8:6 E=1:1:8 F=1:5:7 G=1:7:2 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 53,
    id: 'book-cat-11-53',
    tier: 'expert',
    size: '7x7',
    sha256: 'f5e39d81369f129cf6014ef7886216e1f1980f6f2f4f3b30434818b1f0c27cf8',
    text: '''
case book-cat-11-53
title The Little Fish in the Play Room
setting catcafe
rule liar
area A Kitchen
area B Garden
area C Cafe Room
area D Play Room
area E Hall
area F Reading Nook
kind v block kitchen worktop
kind w block plant
kind b block table
kind a sit chair
kind k sit cat tree
kind j sit cat bed
kind m sit long rug
kind n sit rug
kind s block bookcase
climb v b s
grid Cat_Cafe 7 7
E.. E.. E.. F.. F.. Fs4 Av1
E.. En. E.. E.. F.. Fs4 Av1
D.. D.. D.. E.. Em3 E.. A..
D.. D.. Dk2 E.. Em3 E.. A..
D.. Dj. Dk2 Cb. Em3 E.. A..
D.. D.. D.. Ca. C.. E.. En.
D.. D.. C.. C.. C.. Bw. B..
open Cat_Cafe 3 5 N door
open Cat_Cafe 5 7 W door
open Cat_Cafe 6 7 E window
open Cat_Cafe 1 7 E window
open Cat_Cafe 5 1 W window
open Cat_Cafe 7 3 S window
person A Adam m
person B Ben m
person C Cora f
person D Dana f
person E Eli m
person F Finn m
silent V Vanda f
clue A offset C -1 *
clue A is row 2
clue B is not in D
clue C is in A|B
clue D offset B -1 *
clue D is sees j
clue E only on k
clue F is in F
clue F is beside a
clue F is in B|C
solution A=1:2:5 B=1:6:6 C=1:3:7 D=1:5:1 E=1:4:3 F=1:7:4 V=1:1:2
''',
  ),
  FrozenBookCase(
    number: 54,
    id: 'book-cat-11-54',
    tier: 'expert',
    size: '9x9',
    sha256: '0de63ba03fca9ee1114e129f267db742b553609c1864995b6ab3e77fe418370d',
    text: '''
case book-cat-11-54
title The Old Ball of Wool in the Cafe Room
setting catcafe
area A Hall
area B Nap Room
area C Kitchen
area D Reading Nook
area E Cafe Room
area F Play Room
area G Garden
kind r block bookshelf
kind j sit cat bed
kind v block kitchen worktop
kind s block bookcase
kind d block counter
kind k sit cat tree
kind l sit cat tunnel
kind 3 block flower bed
kind 0 sit tree
kind w block plant
climb r v s d
grid Cat_Cafe 9 9
B.. B.. B.. Fl5 Ed3 E.. C.. C.. C..
B.. Bj. B.. Fl5 Ed3 Cv1 Cv1 C.. C..
B.. F.. F.. Fl5 E.. E.. Ar. A.. D..
Bj. F.. F.. F.. E.. E.. E.. E.. D..
F.. Fk6 Fk6 F.. F.. F.. D.. Ds2 Ds2
F.. F.. F.. Fk4 Fk4 F.. G.. D.. D..
F.. F.. F.. F.. F.. G.. G.. G.. D..
F.. F.. F.. F.. G.. G.. G.. G37 G..
F.. F.. F.. F.. G.. Gw. G37 G37 G0.
open Cat_Cafe 2 5 W door
open Cat_Cafe 2 6 S door
open Cat_Cafe 2 9 S door
open Cat_Cafe 3 8 E door
open Cat_Cafe 7 9 S door
open Cat_Cafe 5 7 W door
open Cat_Cafe 7 5 S door
open Cat_Cafe 1 6 N window
person A Anna f scarf
person B Ben m hat
person C Carl m hat
person D Dana f hat
person E Eva f hat
person F Finn m
person G Gus m glasses,scarf
person H Hugo m
silent V Val m
clue A is line col w
clue B dist G 10
clue C is on k
clue D is areacorner
clue D is not sees v
clue E is row 8
clue E others m 3
clue F is row 6
clue G is not sees d
clue G is on l
clue G dist A 4
clue H diag G
clue H is in C|E
extra A is not sees k
extra A is front door
extra B is not sees j
extra B is in F|G
extra C is not sees l
extra C is sees s
extra D is line col k
extra E is not sees w
extra F is in D|F
extra F is in E|F
extra H is in D|E
solution A=1:3:6 B=1:7:8 C=1:5:2 D=1:2:3 E=1:8:1 F=1:6:5 G=1:1:4 H=1:4:7 V=1:9:9
''',
  ),
  FrozenBookCase(
    number: 55,
    id: 'book-cat-11-55',
    tier: 'expert',
    size: '9x9',
    sha256: '31acfb652968e2e1c26f0dbba4be7ea4876403f9a4ec626393d7a2ea6e7b49fe',
    text: '''
case book-cat-11-55
title The Old Toy Bird in the Garden
setting catcafe
area A Garden
area B Kitchen
area C Reading Nook
area D Nap Room
area E Cafe Room
area F Hall
area G Play Room
kind 3 block flower bed
kind y sit long bench
kind z sit bench
kind u block corner counter
kind t block shelf
kind s block bookcase
kind j sit cat bed
kind b block table
kind a sit chair
kind w block plant
kind k sit cat tree
climb u t s b
grid Cat_Cafe 9 9
E.. A.. A.. A.. A31 A31 A.. A.. A..
Ea. Eb. A.. A.. Az. A31 A.. A.. B..
Dj. C.. A.. Ay2 Ay2 Ay2 A.. A.. B..
D.. Cs4 Az. A.. A.. A.. A.. A.. B..
C.. Cs4 A.. B.. B.. F.. F.. F.. B..
C.. C.. B.. B.. B.. Fw. Fw. F.. B..
C.. C.. B.. B.. B.. B.. B.. B.. B..
C.. G.. G.. G.. B.. B.. B.. Bt. Bu3
G.. Gk5 Gk5 G.. G.. Bt. B.. Bu3 Bu3
person A Anna f
person B Ben m glasses
person C Carl m
person D Dana f
person E Eva f hat,glasses
person F Finn m
person G Gina f
person H Hana f hat
silent V Vicky f
clue A is in B|D
clue B with C
clue C dir A -1 1
clue D is line col j
clue D is not beside k
clue D is areacorner
clue E is line row 3
clue F others f 0
clue G offset B 1 *
clue G only beside y
clue G is col 7
clue H only beside u
extra A is in B|G
extra A is beside t
extra B is not sees a
extra B is not sees k
extra C is in A|E
extra C is row 4
extra E is in A|D
extra E is sees 3
extra F is not sees s
extra F is line col 3
extra H is not sees t
solution A=1:8:6 B=1:2:3 C=1:4:8 D=1:5:1 E=1:1:4 F=1:9:5 G=1:3:7 H=1:7:9 V=1:6:2
''',
  ),
  FrozenBookCase(
    number: 56,
    id: 'book-cat-12-56',
    tier: 'expert',
    size: '8x8',
    sha256: 'be5d204a75ddd2199ca2ef51925c89f2af59b3c31d2c8642d77ff4e9299befa3',
    text: '''
case book-cat-12-56
title The Old Collar Bell in the Attic
setting rooftops
area A Bakery
area B Roofs
area C Alley
area D Balcony
area E Back Yard
area F Attic
kind y block corner counter
kind a block chimney
kind k block cardboard box
kind g block planter
kind f block bicycle
kind j block crate
kind n sit long rug
kind i block trunk
kind l block wardrobe
kind o sit window seat
climb y k j i l
grid Rooftops 8 8
C.. C.. A.. A.. A.. Df. D.. D..
C.. C.. A.. A.. Ay1 D.. D.. Dg2
C.. Ck. A.. Ay1 Ay1 B.. D.. Dg2
F.. Ck. F.. B.. Ba. B.. D.. F..
Fo5 F.. F.. F.. Ba. F.. Fl4 Fl4
Fo5 F.. F.. F.. F.. F.. F.. F..
Fi. F.. Fn3 Fn3 Fn3 F.. E.. F..
F.. Fi. F.. F.. F.. F.. Ej. F..
open Rooftops 2 5 E door
open Rooftops 4 7 S door
open Rooftops 8 7 E door
open Rooftops 7 8 E window
person A Adam m
person B Ben m
person C Carl m scarf
person D Dana f hat,glasses,scarf
person E Eva f
person F Finn m hat
person G Gina f
silent V Victor m
clue A with F
clue A is corner
clue B is row 2
clue C is not sees a
clue D is beside j
clue E is line col k
clue F is line col a
clue G is on o
extra A is in F
extra B is in A|D
extra B is in A|C
extra C is not sees y
extra C is not sees l
extra E is in C|E
extra F is in D|F
extra F only beside n
solution A=1:8:8 B=1:2:3 C=1:3:6 D=1:7:7 E=1:1:2 F=1:6:5 G=1:5:1 V=1:4:4
''',
  ),
  FrozenBookCase(
    number: 57,
    id: 'book-cat-12-57',
    tier: 'expert',
    size: '8x8',
    sha256: '21201af7c818a39d7588acd25b240333330c0d1deb14e7cc736a3af863737624',
    text: '''
case book-cat-12-57
title The Old Feather Toy in the Balcony
setting rooftops
rule notouch
area A Bakery
area B Alley
area C Back Yard
area D Roofs
area E Balcony
area F Attic
kind y block corner counter
kind k block cardboard box
kind p block bin
kind r sit fence
kind a block chimney
kind g block planter
kind b block plant
kind i block trunk
climb y k i
grid Rooftops 8 8
E.. E.. Eg3 E.. E.. Eg4 Eg4 Bk.
Eb. E.. Eg3 E.. E.. Bp. B.. B..
E.. Eb. A.. E.. B.. B.. B.. B..
E.. E.. A.. A.. B.. B.. B.. C..
E.. Ay1 Ay1 A.. B.. Bk. B.. C..
F.. D.. Ay1 A.. A.. B.. C.. C..
Fi. Da. D.. A.. A.. Bp. C.. C..
Da. D.. D.. C.. Cr2 Cr2 Cr2 C..
person A Anna f
person B Ben m
person C Cora f
person D Dana f
person E Eli m
person F Finn m
person G Gina f
silent V Vlad m
clue A is in D|E
clue A is areacorner
clue B dir D 0 -1
clue B is line row i
clue C is beside b
clue D with G
clue E others any 1
clue E is in E|F
clue E is not beside g
clue F notwith E
clue G only beside p
clue * count 1 on y
extra A is in D|F
extra B is in A|D
extra C is sees g
extra D is sees k
extra D is sees p
extra F is in C|D
extra F is not sees r
extra G is line row b
solution A=1:8:3 B=1:7:5 C=1:1:1 D=1:4:6 E=1:3:4 F=1:6:8 G=1:2:7 V=1:5:2
''',
  ),
  FrozenBookCase(
    number: 58,
    id: 'book-cat-12-58',
    tier: 'expert',
    size: '7x7',
    sha256: 'a18a8c148d3b21778b0a4d6c7fef629b0770242b5c310ee74d22f74994a4ce29',
    text: '''
case book-cat-12-58
title The Old Cat Treat Bag in the Balcony
setting rooftops
rule liar
area A Bakery
area B Alley
area C Attic
area D Balcony
area E Roofs
area F Back Yard
kind w block counter
kind j block crate
kind k block cardboard box
kind g block planter
kind f block bicycle
kind b block plant
kind a block chimney
climb w j k
grid Rooftops 7 7
D.. D.. D.. D.. E.. E.. E..
Df. D.. D.. D.. Ea. Ea. B..
D.. D.. D.. D.. E.. E.. Bj.
D.. D.. D.. D.. C.. Ck. B..
D.. D.. Dg2 Dg2 Db. C.. B..
F.. F.. Db. A.. Df. A.. B..
F.. F.. Ff. A.. Aw1 Aw1 Bj.
open Rooftops 4 5 S door
open Rooftops 5 7 W door
open Rooftops 6 4 W door
open Rooftops 6 6 N door
open Rooftops 6 6 E door
open Rooftops 7 4 W door
person A Anna f
person B Ben m
person C Carl m
person D Dan m
person E Eli m
person F Finn m
silent V Viola f
clue A is in E|F
clue B is in B
clue B is line row b
clue C is beside f
clue C is on w
clue C is line col f
clue D is sees f
clue E is line col b
clue E is line row f
clue F is row 1
solution A=1:3:6 B=1:5:7 C=1:7:5 D=1:4:1 E=1:2:3 F=1:1:2 V=1:6:4
''',
  ),
  FrozenBookCase(
    number: 59,
    id: 'book-cat-12-59',
    tier: 'expert',
    size: '9x9',
    sha256: 'ca0c3b9f1449cbca74c86fa8f0347d88eee2abd8c4db5a25307249c885c4f5df',
    text: '''
case book-cat-12-59
title The Old Sardine Tin in the Roofs
setting rooftops
area A Alley
area B Roofs
area C Back Yard
area D Attic
area E Balcony
area F Bakery
kind g block planter
kind a block chimney
kind c block skylight
kind f block bicycle
kind m block bookcase
kind j block crate
kind b block plant
kind y block corner counter
kind u block bread rack
kind t sit chair
climb m j y
grid Rooftops 9 9
E.. E.. A.. A.. A.. Ft. F.. F.. C..
E.. E.. Ag1 Ag1 A.. F.. F.. C.. C..
E.. E.. E.. A.. A.. F.. F.. C.. C..
Eb. E.. E.. A.. F.. Fy4 F.. B.. Cf.
E.. Eb. E.. F.. Fy4 Fy4 F.. B.. Cf.
D.. D.. D.. F.. F.. F.. F.. B.. Ba.
D.. D.. D.. D.. D.. Fu. Fu. B.. B..
D.. Dj. D.. Dj. B.. B.. Bc2 Bc2 B..
D.. D.. D.. Dm3 Dm3 B.. Ba. B.. B..
open Rooftops 7 8 W door
open Rooftops 6 3 N door
open Rooftops 1 7 N window
open Rooftops 9 5 S window
person A Anna f glasses
person B Bea f
person C Carl m
person D Dan m hat,glasses,scarf
person E Eva f scarf
person F Finn m hat
person G Gina f glasses,scarf
person H Hana f hat,glasses,scarf
silent V Vince m
clue A others hat 1
clue A is row 9
clue B is line col j
clue B is in A|D
clue B is not beside g
clue C offset H * -3
clue C is beside j
clue D is areacorner
clue D only beside b
clue E is sees a
clue F dir A -1 -1
clue G offset H * 3
clue G is line row g
clue H is in A|F
clue * count 0 on t
extra A only on m
extra C is line row j
extra E is beside a
extra E is sees c
extra F is not sees u
extra F is not sees g
extra G is not sees t
extra H is row 3
extra H is in B|F
solution A=1:9:5 B=1:4:4 C=1:8:3 D=1:5:1 E=1:6:8 F=1:7:2 G=1:2:9 H=1:3:6 V=1:1:7
''',
  ),
  FrozenBookCase(
    number: 60,
    id: 'book-cat-12-60',
    tier: 'expert',
    size: '9x9',
    sha256: '3b4e8fbd7fa745184e52e790a6af07e5b4c0924721d8df6d7ed5ccffd464a39f',
    text: '''
case book-cat-12-60
title The Old Sock in the Alley
setting rooftops
area A Back Yard
area B Attic
area C Balcony
area D Alley
area E Roofs
area F Bakery
kind j block crate
kind i block trunk
kind g block planter
kind b block plant
kind a block chimney
kind d block washing line
kind w block counter
kind t sit chair
kind v sit basket
kind s block table
climb j i w s
grid Rooftops 9 9
Bi. B.. Bj. B.. F.. F.. F.. F.. Fw4
B.. B.. B.. B.. F.. Ft. Fs. F.. Fw4
B.. Bj. B.. A.. F.. F.. F.. F.. F..
B.. B.. B.. A.. A.. F.. Fv. F.. Ft.
Cb. C.. B.. A.. Aj. F.. E.. E.. E..
C.. C.. Bi. Aj. A.. E.. E.. E.. E..
C.. C.. C.. Ea. E.. Ed3 E.. E.. E..
C.. C.. C.. C.. C.. Ed3 E.. D.. Dg2
C.. C.. Cg1 Cg1 C.. Ed3 E.. D.. Dg2
person A Adam m hat,scarf
person B Bea f
person C Cora f
person D Dan m hat,scarf
person E Eva f hat,glasses
person F Faye f glasses
person G Gina f scarf
person H Hugo m hat
silent V Vicky f
clue A is beside t
clue A only beside v
clue B notwith E
clue C dir G 1 0
clue C dir D -1 0
clue D is line col a
clue E is row 6
clue F is on s
clue G with C
clue H only beside i
clue * count 1 on j
extra B is not sees t
extra B is not sees d
extra C is not sees b
extra D is in B|C
extra D is not sees j
extra E is in B|E
extra E is in A|E
extra G only on i
extra H is line row j
solution A=1:4:8 B=1:9:5 C=1:3:2 D=1:8:4 E=1:6:6 F=1:2:7 G=1:1:1 H=1:5:3 V=1:7:9
''',
  ),
];
