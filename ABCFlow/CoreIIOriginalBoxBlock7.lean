/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock6
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state71 : Doubleton 2 := { KAMCoreIIC0.Family.state71 with
  parameters := parameters
  remainderBox := ![⟨(-722785177 : ℚ) / 576460752303423488, (90348145 : ℚ) / 72057594037927936⟩, ⟨(-42379761 : ℚ) / 288230376151711744, (42379761 : ℚ) / 288230376151711744⟩, ⟨(-131923761 : ℚ) / 1152921504606846976, (65961885 : ℚ) / 576460752303423488⟩] }
def step70 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step70 with
  input := state70
  output := state71 }
theorem step70_valid : step70.Valid := by
  refine ⟨KAMCoreIIC0.Family.step70_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step70_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step70_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step70_accepted : step70.Accepted :=
  ⟨KAMCoreIIC0.Family.step70_accepted.1,step70_valid,KAMCoreIIC0.Family.step70_accepted.2.2⟩
theorem transfer70_valid : DoubletonTangentSemantic.CenterBounds step70
    KAMCoreIIPrecise.transfer70 := KAMCoreIIPrecise.transfer70_valid

def tangent70_0 : DoubletonTangent 2 where
  step := step70
  inputBox := ![⟨(22228494462647383967 : ℚ) / 1152921504606846976, (2778739919361837819 : ℚ) / 144115188075855872⟩, ⟨(-160839065010696325 : ℚ) / 288230376151711744, (-642871140363503219 : ℚ) / 1152921504606846976⟩, ⟨(-229627759119719 : ℚ) / 1152921504606846976, (28703469889931 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(22738761164533435679 : ℚ) / 1152921504606846976, (11370140611792868271 : ℚ) / 576460752303423488⟩, ⟨(-310380297648396821 : ℚ) / 576460752303423488, (-620237365578854959 : ℚ) / 1152921504606846976⟩, ⟨(-260331836241223 : ℚ) / 1152921504606846976, (130165918120469 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer70
  offsetRadius := (10903416331725 : ℚ) / 1152921504606846976
  inputRadius := (14869417763836180465 : ℚ) / 576460752303423488
theorem tangent70_0_valid : DoubletonTangentSemantic.ResidualValid tangent70_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent70_1 : DoubletonTangent 2 where
  step := step70
  inputBox := ![⟨(3716753688700636583 : ℚ) / 1152921504606846976, (1858709703012378953 : ℚ) / 576460752303423488⟩, ⟨(439088025129424223 : ℚ) / 576460752303423488, (878287799348095679 : ℚ) / 1152921504606846976⟩, ⟨(76024378832553219 : ℚ) / 1152921504606846976, (76116006737872863 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1893215150031748697 : ℚ) / 576460752303423488, (3787122266134389079 : ℚ) / 1152921504606846976⟩, ⟨(105834612943261075 : ℚ) / 144115188075855872, (105849281729223359 : ℚ) / 144115188075855872⟩, ⟨(38312797446373875 : ℚ) / 576460752303423488, (38363909077159079 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer70
  offsetRadius := (10903416331725 : ℚ) / 1152921504606846976
  inputRadius := (5080267435566170827 : ℚ) / 1152921504606846976
theorem tangent70_1_valid : DoubletonTangentSemantic.ResidualValid tangent70_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state72 : Doubleton 2 := { KAMCoreIIC0.Family.state72 with
  parameters := parameters
  remainderBox := ![⟨(-1482514149 : ℚ) / 1152921504606846976, (741257057 : ℚ) / 576460752303423488⟩, ⟨(-175076223 : ℚ) / 1152921504606846976, (175076223 : ℚ) / 1152921504606846976⟩, ⟨(-144185301 : ℚ) / 1152921504606846976, (72092655 : ℚ) / 576460752303423488⟩] }
def step71 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step71 with
  input := state71
  output := state72 }
theorem step71_valid : step71.Valid := by
  refine ⟨KAMCoreIIC0.Family.step71_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step71_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step71_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step71_accepted : step71.Accepted :=
  ⟨KAMCoreIIC0.Family.step71_accepted.1,step71_valid,KAMCoreIIC0.Family.step71_accepted.2.2⟩
theorem transfer71_valid : DoubletonTangentSemantic.CenterBounds step71
    KAMCoreIIPrecise.transfer71 := KAMCoreIIPrecise.transfer71_valid

def tangent71_0 : DoubletonTangent 2 where
  step := step71
  inputBox := ![⟨(22738761164533435679 : ℚ) / 1152921504606846976, (11370140611792868271 : ℚ) / 576460752303423488⟩, ⟨(-310380297648396821 : ℚ) / 576460752303423488, (-620237365578854959 : ℚ) / 1152921504606846976⟩, ⟨(-260331836241223 : ℚ) / 1152921504606846976, (130165918120469 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(23118687350048409479 : ℚ) / 1152921504606846976, (11560148103968075961 : ℚ) / 576460752303423488⟩, ⟨(-74856629468294635 : ℚ) / 144115188075855872, (-598290524811412499 : ℚ) / 1152921504606846976⟩, ⟨(-291748350028983 : ℚ) / 1152921504606846976, (291748350028899 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer71
  offsetRadius := (11137699366301 : ℚ) / 1152921504606846976
  inputRadius := (15197536432953489379 : ℚ) / 576460752303423488
theorem tangent71_0_valid : DoubletonTangentSemantic.ResidualValid tangent71_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent71_1 : DoubletonTangent 2 where
  step := step71
  inputBox := ![⟨(1893215150031748697 : ℚ) / 576460752303423488, (3787122266134389079 : ℚ) / 1152921504606846976⟩, ⟨(105834612943261075 : ℚ) / 144115188075855872, (105849281729223359 : ℚ) / 144115188075855872⟩, ⟨(38312797446373875 : ℚ) / 576460752303423488, (38363909077159079 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(239816158809320567 : ℚ) / 72057594037927936, (3837773069333230253 : ℚ) / 1152921504606846976⟩, ⟨(407933909068729323 : ℚ) / 576460752303423488, (407995497233617657 : ℚ) / 576460752303423488⟩, ⟨(76874084464527129 : ℚ) / 1152921504606846976, (76987027379590353 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer71
  offsetRadius := (11137699366301 : ℚ) / 1152921504606846976
  inputRadius := (1290875928005720657 : ℚ) / 288230376151711744
theorem tangent71_1_valid : DoubletonTangentSemantic.ResidualValid tangent71_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state73 : Doubleton 2 := { KAMCoreIIC0.Family.state73 with
  parameters := parameters
  remainderBox := ![⟨(-377659977 : ℚ) / 288230376151711744, (755319937 : ℚ) / 576460752303423488⟩, ⟨(-181295181 : ℚ) / 1152921504606846976, (181295181 : ℚ) / 1152921504606846976⟩, ⟨(-77956837 : ℚ) / 576460752303423488, (77956841 : ℚ) / 576460752303423488⟩] }
def step72 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step72 with
  input := state72
  output := state73 }
theorem step72_valid : step72.Valid := by
  refine ⟨KAMCoreIIC0.Family.step72_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step72_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step72_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step72_accepted : step72.Accepted :=
  ⟨KAMCoreIIC0.Family.step72_accepted.1,step72_valid,KAMCoreIIC0.Family.step72_accepted.2.2⟩
theorem transfer72_valid : DoubletonTangentSemantic.CenterBounds step72
    KAMCoreIIPrecise.transfer72 := KAMCoreIIPrecise.transfer72_valid

def tangent72_0 : DoubletonTangent 2 where
  step := step72
  inputBox := ![⟨(23118687350048409479 : ℚ) / 1152921504606846976, (11560148103968075961 : ℚ) / 576460752303423488⟩, ⟨(-74856629468294635 : ℚ) / 144115188075855872, (-598290524811412499 : ℚ) / 1152921504606846976⟩, ⟨(-291748350028983 : ℚ) / 1152921504606846976, (291748350028899 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5839612962097249979 : ℚ) / 288230376151711744, (23360141669166269309 : ℚ) / 1152921504606846976⟩, ⟨(-577826615150537089 : ℚ) / 1152921504606846976, (-577221703738841761 : ℚ) / 1152921504606846976⟩, ⟨(-40309859895715 : ℚ) / 144115188075855872, (161239439582987 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer72
  offsetRadius := (11301357350619 : ℚ) / 1152921504606846976
  inputRadius := (30855716032806746297 : ℚ) / 1152921504606846976
theorem tangent72_0_valid : DoubletonTangentSemantic.ResidualValid tangent72_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent72_1 : DoubletonTangent 2 where
  step := step72
  inputBox := ![⟨(239816158809320567 : ℚ) / 72057594037927936, (3837773069333230253 : ℚ) / 1152921504606846976⟩, ⟨(407933909068729323 : ℚ) / 576460752303423488, (407995497233617657 : ℚ) / 576460752303423488⟩, ⟨(76874084464527129 : ℚ) / 1152921504606846976, (76987027379590353 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1933693619407892489 : ℚ) / 576460752303423488, (3868120234752579877 : ℚ) / 1152921504606846976⟩, ⟨(786160701292331161 : ℚ) / 1152921504606846976, (393145126222044127 : ℚ) / 576460752303423488⟩, ⟨(76672937278776671 : ℚ) / 1152921504606846976, (38398120419955579 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer72
  offsetRadius := (11301357350619 : ℚ) / 1152921504606846976
  inputRadius := (5219631226013778081 : ℚ) / 1152921504606846976
theorem tangent72_1_valid : DoubletonTangentSemantic.ResidualValid tangent72_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state74 : Doubleton 2 := { KAMCoreIIC0.Family.state74 with
  parameters := parameters
  remainderBox := ![⟨(-1529442865 : ℚ) / 1152921504606846976, (764721415 : ℚ) / 576460752303423488⟩, ⟨(-187698825 : ℚ) / 1152921504606846976, (23462353 : ℚ) / 144115188075855872⟩, ⟨(-83310069 : ℚ) / 576460752303423488, (41655037 : ℚ) / 288230376151711744⟩] }
def step73 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step73 with
  input := state73
  output := state74 }
theorem step73_valid : step73.Valid := by
  refine ⟨KAMCoreIIC0.Family.step73_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step73_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step73_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step73_accepted : step73.Accepted :=
  ⟨KAMCoreIIC0.Family.step73_accepted.1,step73_valid,KAMCoreIIC0.Family.step73_accepted.2.2⟩
theorem transfer73_valid : DoubletonTangentSemantic.CenterBounds step73
    KAMCoreIIPrecise.transfer73 := KAMCoreIIPrecise.transfer73_valid

def tangent73_0 : DoubletonTangent 2 where
  step := step73
  inputBox := ![⟨(5839612962097249979 : ℚ) / 288230376151711744, (23360141669166269309 : ℚ) / 1152921504606846976⟩, ⟨(-577826615150537089 : ℚ) / 1152921504606846976, (-577221703738841761 : ℚ) / 1152921504606846976⟩, ⟨(-40309859895715 : ℚ) / 144115188075855872, (161239439582987 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(23453305282259350555 : ℚ) / 1152921504606846976, (23455066480359278609 : ℚ) / 1152921504606846976⟩, ⟨(-557886691288490999 : ℚ) / 1152921504606846976, (-278619318505957403 : ℚ) / 576460752303423488⟩, ⟨(-351132829076053 : ℚ) / 1152921504606846976, (175566414538289 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer73
  offsetRadius := (5694283010789 : ℚ) / 576460752303423488
  inputRadius := (1944025405207697613 : ℚ) / 72057594037927936
theorem tangent73_0_valid : DoubletonTangentSemantic.ResidualValid tangent73_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent73_1 : DoubletonTangent 2 where
  step := step73
  inputBox := ![⟨(1933693619407892489 : ℚ) / 576460752303423488, (3868120234752579877 : ℚ) / 1152921504606846976⟩, ⟨(786160701292331161 : ℚ) / 1152921504606846976, (393145126222044127 : ℚ) / 576460752303423488⟩, ⟨(76672937278776671 : ℚ) / 1152921504606846976, (38398120419955579 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(969256195246014383 : ℚ) / 288230376151711744, (969442944403063179 : ℚ) / 288230376151711744⟩, ⟨(757995396722290727 : ℚ) / 1152921504606846976, (758131460439371797 : ℚ) / 1152921504606846976⟩, ⟨(9498237897416029 : ℚ) / 144115188075855872, (76118743928216989 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer73
  offsetRadius := (5694283010789 : ℚ) / 576460752303423488
  inputRadius := (1311613341419185385 : ℚ) / 288230376151711744
theorem tangent73_1_valid : DoubletonTangentSemantic.ResidualValid tangent73_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state75 : Doubleton 2 := { KAMCoreIIC0.Family.state75 with
  parameters := parameters
  remainderBox := ![⟨(-384636705 : ℚ) / 288230376151711744, (48079587 : ℚ) / 36028797018963968⟩, ⟨(-193839029 : ℚ) / 1152921504606846976, (48459757 : ℚ) / 288230376151711744⟩, ⟨(-175930197 : ℚ) / 1152921504606846976, (175930207 : ℚ) / 1152921504606846976⟩] }
def step74 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step74 with
  input := state74
  output := state75 }
theorem step74_valid : step74.Valid := by
  refine ⟨KAMCoreIIC0.Family.step74_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step74_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step74_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step74_accepted : step74.Accepted :=
  ⟨KAMCoreIIC0.Family.step74_accepted.1,step74_valid,KAMCoreIIC0.Family.step74_accepted.2.2⟩
theorem transfer74_valid : DoubletonTangentSemantic.CenterBounds step74
    KAMCoreIIPrecise.transfer74 := KAMCoreIIPrecise.transfer74_valid

def tangent74_0 : DoubletonTangent 2 where
  step := step74
  inputBox := ![⟨(23453305282259350555 : ℚ) / 1152921504606846976, (23455066480359278609 : ℚ) / 1152921504606846976⟩, ⟨(-557886691288490999 : ℚ) / 1152921504606846976, (-278619318505957403 : ℚ) / 576460752303423488⟩, ⟨(-351132829076053 : ℚ) / 1152921504606846976, (175566414538289 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(23404027491725920135 : ℚ) / 1152921504606846976, (11702924111848229673 : ℚ) / 576460752303423488⟩, ⟨(-134812209743052411 : ℚ) / 288230376151711744, (-269279727876302291 : ℚ) / 576460752303423488⟩, ⟨(-188294337578063 : ℚ) / 576460752303423488, (376588675156673 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer74
  offsetRadius := (5698137966699 : ℚ) / 576460752303423488
  inputRadius := (31132371185398906041 : ℚ) / 1152921504606846976
theorem tangent74_0_valid : DoubletonTangentSemantic.ResidualValid tangent74_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent74_1 : DoubletonTangent 2 where
  step := step74
  inputBox := ![⟨(969256195246014383 : ℚ) / 288230376151711744, (969442944403063179 : ℚ) / 288230376151711744⟩, ⟨(757995396722290727 : ℚ) / 1152921504606846976, (758131460439371797 : ℚ) / 1152921504606846976⟩, ⟨(9498237897416029 : ℚ) / 144115188075855872, (76118743928216989 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1933255789812080693 : ℚ) / 576460752303423488, (3867267743412422227 : ℚ) / 1152921504606846976⟩, ⟨(91475819501581905 : ℚ) / 144115188075855872, (365974417816161403 : ℚ) / 576460752303423488⟩, ⟨(74847325777405083 : ℚ) / 1152921504606846976, (74988523281147767 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer74
  offsetRadius := (5698137966699 : ℚ) / 576460752303423488
  inputRadius := (1310759843076364709 : ℚ) / 288230376151711744
theorem tangent74_1_valid : DoubletonTangentSemantic.ResidualValid tangent74_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state76 : Doubleton 2 := { KAMCoreIIC0.Family.state76 with
  parameters := parameters
  remainderBox := ![⟨(-769430193 : ℚ) / 576460752303423488, (769430175 : ℚ) / 576460752303423488⟩, ⟨(-99650777 : ℚ) / 576460752303423488, (199301551 : ℚ) / 1152921504606846976⟩, ⟨(-45909317 : ℚ) / 288230376151711744, (91818639 : ℚ) / 576460752303423488⟩] }
def step75 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step75 with
  input := state75
  output := state76 }
theorem step75_valid : step75.Valid := by
  refine ⟨KAMCoreIIC0.Family.step75_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step75_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step75_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step75_accepted : step75.Accepted :=
  ⟨KAMCoreIIC0.Family.step75_accepted.1,step75_valid,KAMCoreIIC0.Family.step75_accepted.2.2⟩
theorem transfer75_valid : DoubletonTangentSemantic.CenterBounds step75
    KAMCoreIIPrecise.transfer75 := KAMCoreIIPrecise.transfer75_valid

def tangent75_0 : DoubletonTangent 2 where
  step := step75
  inputBox := ![⟨(23404027491725920135 : ℚ) / 1152921504606846976, (11702924111848229673 : ℚ) / 576460752303423488⟩, ⟨(-134812209743052411 : ℚ) / 288230376151711744, (-269279727876302291 : ℚ) / 576460752303423488⟩, ⟨(-188294337578063 : ℚ) / 576460752303423488, (376588675156673 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(23216874559189163029 : ℚ) / 1152921504606846976, (23218744278387108555 : ℚ) / 1152921504606846976⟩, ⟨(-522133303664917625 : ℚ) / 1152921504606846976, (-521406665338706149 : ℚ) / 1152921504606846976⟩, ⟨(-1555438252343 : ℚ) / 4503599627370496, (49774024075017 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer75
  offsetRadius := (5662282274509 : ℚ) / 576460752303423488
  inputRadius := (15469684614485350683 : ℚ) / 576460752303423488
theorem tangent75_0_valid : DoubletonTangentSemantic.ResidualValid tangent75_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent75_1 : DoubletonTangent 2 where
  step := step75
  inputBox := ![⟨(1933255789812080693 : ℚ) / 576460752303423488, (3867267743412422227 : ℚ) / 1152921504606846976⟩, ⟨(91475819501581905 : ℚ) / 144115188075855872, (365974417816161403 : ℚ) / 576460752303423488⟩, ⟨(74847325777405083 : ℚ) / 1152921504606846976, (74988523281147767 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3837310169233477995 : ℚ) / 1152921504606846976, (1919035566357440927 : ℚ) / 576460752303423488⟩, ⟨(22124805344042317 : ℚ) / 36028797018963968, (177035398702136407 : ℚ) / 288230376151711744⟩, ⟨(36677035797844027 : ℚ) / 576460752303423488, (36751129481079309 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer75
  offsetRadius := (5662282274509 : ℚ) / 576460752303423488
  inputRadius := (651233504664059969 : ℚ) / 144115188075855872
theorem tangent75_1_valid : DoubletonTangentSemantic.ResidualValid tangent75_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state77 : Doubleton 2 := { KAMCoreIIC0.Family.state77 with
  parameters := parameters
  remainderBox := ![⟨(-1531979191 : ℚ) / 1152921504606846976, (765989577 : ℚ) / 576460752303423488⟩, ⟨(-50955537 : ℚ) / 288230376151711744, (101911073 : ℚ) / 576460752303423488⟩, ⟨(-94912091 : ℚ) / 576460752303423488, (189824191 : ℚ) / 1152921504606846976⟩] }
def step76 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step76 with
  input := state76
  output := state77 }
theorem step76_valid : step76.Valid := by
  refine ⟨KAMCoreIIC0.Family.step76_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step76_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step76_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step76_accepted : step76.Accepted :=
  ⟨KAMCoreIIC0.Family.step76_accepted.1,step76_valid,KAMCoreIIC0.Family.step76_accepted.2.2⟩
theorem transfer76_valid : DoubletonTangentSemantic.CenterBounds step76
    KAMCoreIIPrecise.transfer76 := KAMCoreIIPrecise.transfer76_valid

def tangent76_0 : DoubletonTangent 2 where
  step := step76
  inputBox := ![⟨(23216874559189163029 : ℚ) / 1152921504606846976, (23218744278387108555 : ℚ) / 1152921504606846976⟩, ⟨(-522133303664917625 : ℚ) / 1152921504606846976, (-521406665338706149 : ℚ) / 1152921504606846976⟩, ⟨(-1555438252343 : ℚ) / 4503599627370496, (49774024075017 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(11451511148937839521 : ℚ) / 576460752303423488, (5726233488463769541 : ℚ) / 288230376151711744⟩, ⟨(-506757705268943495 : ℚ) / 1152921504606846976, (-505999453489177253 : ℚ) / 1152921504606846976⟩, ⟨(-415824543046919 : ℚ) / 1152921504606846976, (103956135761745 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer76
  offsetRadius := (11176685187509 : ℚ) / 1152921504606846976
  inputRadius := (1908365182603174003 : ℚ) / 72057594037927936
theorem tangent76_0_valid : DoubletonTangentSemantic.ResidualValid tangent76_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent76_1 : DoubletonTangent 2 where
  step := step76
  inputBox := ![⟨(3837310169233477995 : ℚ) / 1152921504606846976, (1919035566357440927 : ℚ) / 576460752303423488⟩, ⟨(22124805344042317 : ℚ) / 36028797018963968, (177035398702136407 : ℚ) / 288230376151711744⟩, ⟨(36677035797844027 : ℚ) / 576460752303423488, (36751129481079309 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(947928523017885735 : ℚ) / 288230376151711744, (3792476455946166895 : ℚ) / 1152921504606846976⟩, ⟨(686902009903596795 : ℚ) / 1152921504606846976, (343527228412038323 : ℚ) / 576460752303423488⟩, ⟨(35821383794333847 : ℚ) / 576460752303423488, (17949144558861357 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer76
  offsetRadius := (11176685187509 : ℚ) / 1152921504606846976
  inputRadius := (2574417884518820343 : ℚ) / 576460752303423488
theorem tangent76_1_valid : DoubletonTangentSemantic.ResidualValid tangent76_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state78 : Doubleton 2 := { KAMCoreIIC0.Family.state78 with
  parameters := parameters
  remainderBox := ![⟨(-1518879355 : ℚ) / 1152921504606846976, (759439659 : ℚ) / 576460752303423488⟩, ⟨(-209867957 : ℚ) / 1152921504606846976, (52466989 : ℚ) / 288230376151711744⟩, ⟨(-195506865 : ℚ) / 1152921504606846976, (97753437 : ℚ) / 576460752303423488⟩] }
def step77 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step77 with
  input := state77
  output := state78 }
theorem step77_valid : step77.Valid := by
  refine ⟨KAMCoreIIC0.Family.step77_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step77_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step77_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step77_accepted : step77.Accepted :=
  ⟨KAMCoreIIC0.Family.step77_accepted.1,step77_valid,KAMCoreIIC0.Family.step77_accepted.2.2⟩
theorem transfer77_valid : DoubletonTangentSemantic.CenterBounds step77
    KAMCoreIIPrecise.transfer77 := KAMCoreIIPrecise.transfer77_valid

def tangent77_0 : DoubletonTangent 2 where
  step := step77
  inputBox := ![⟨(11451511148937839521 : ℚ) / 576460752303423488, (5726233488463769541 : ℚ) / 288230376151711744⟩, ⟨(-506757705268943495 : ℚ) / 1152921504606846976, (-505999453489177253 : ℚ) / 1152921504606846976⟩, ⟨(-415824543046919 : ℚ) / 1152921504606846976, (103956135761745 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(2809699005549325685 : ℚ) / 144115188075855872, (22479539327989577753 : ℚ) / 1152921504606846976⟩, ⟨(-497480529729674005 : ℚ) / 1152921504606846976, (-496686890570470803 : ℚ) / 1152921504606846976⟩, ⟨(-107952640858163 : ℚ) / 288230376151711744, (215905281716259 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer77
  offsetRadius := (2739709471337 : ℚ) / 288230376151711744
  inputRadius := (3741537615796684621 : ℚ) / 144115188075855872
theorem tangent77_0_valid : DoubletonTangentSemantic.ResidualValid tangent77_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent77_1 : DoubletonTangent 2 where
  step := step77
  inputBox := ![⟨(947928523017885735 : ℚ) / 288230376151711744, (3792476455946166895 : ℚ) / 1152921504606846976⟩, ⟨(686902009903596795 : ℚ) / 1152921504606846976, (343527228412038323 : ℚ) / 576460752303423488⟩, ⟨(35821383794333847 : ℚ) / 576460752303423488, (17949144558861357 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3732688602073134635 : ℚ) / 1152921504606846976, (1866724706003727763 : ℚ) / 576460752303423488⟩, ⟨(674440694602586625 : ℚ) / 1152921504606846976, (674598711168282717 : ℚ) / 1152921504606846976⟩, ⟨(34930671720896607 : ℚ) / 576460752303423488, (2188132389739985 : ℚ) / 36028797018963968⟩]
  transfer := KAMCoreIIPrecise.transfer77
  offsetRadius := (2739709471337 : ℚ) / 288230376151711744
  inputRadius := (2531568502221928827 : ℚ) / 576460752303423488
theorem tangent77_1_valid : DoubletonTangentSemantic.ResidualValid tangent77_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state79 : Doubleton 2 := { KAMCoreIIC0.Family.state79 with
  parameters := parameters
  remainderBox := ![⟨(-1500854349 : ℚ) / 1152921504606846976, (187606789 : ℚ) / 144115188075855872⟩, ⟨(-13769311 : ℚ) / 72057594037927936, (220308977 : ℚ) / 1152921504606846976⟩, ⟨(-100418099 : ℚ) / 576460752303423488, (100418103 : ℚ) / 576460752303423488⟩] }
def step78 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step78 with
  input := state78
  output := state79 }
theorem step78_valid : step78.Valid := by
  refine ⟨KAMCoreIIC0.Family.step78_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step78_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step78_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step78_accepted : step78.Accepted :=
  ⟨KAMCoreIIC0.Family.step78_accepted.1,step78_valid,KAMCoreIIC0.Family.step78_accepted.2.2⟩
theorem transfer78_valid : DoubletonTangentSemantic.CenterBounds step78
    KAMCoreIIPrecise.transfer78 := KAMCoreIIPrecise.transfer78_valid

def tangent78_0 : DoubletonTangent 2 where
  step := step78
  inputBox := ![⟨(2809699005549325685 : ℚ) / 144115188075855872, (22479539327989577753 : ℚ) / 1152921504606846976⟩, ⟨(-497480529729674005 : ℚ) / 1152921504606846976, (-496686890570470803 : ℚ) / 1152921504606846976⟩, ⟨(-107952640858163 : ℚ) / 288230376151711744, (215905281716259 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(21958403093260298215 : ℚ) / 1152921504606846976, (21960380966324324051 : ℚ) / 1152921504606846976⟩, ⟨(-497753232046569359 : ℚ) / 1152921504606846976, (-121315582537471 : ℚ) / 281474976710656⟩, ⟨(-111590289356849 : ℚ) / 288230376151711744, (446361157427251 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer78
  offsetRadius := (333741033615 : ℚ) / 36028797018963968
  inputRadius := (14579033288375659423 : ℚ) / 576460752303423488
theorem tangent78_0_valid : DoubletonTangentSemantic.ResidualValid tangent78_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent78_1 : DoubletonTangent 2 where
  step := step78
  inputBox := ![⟨(3732688602073134635 : ℚ) / 1152921504606846976, (1866724706003727763 : ℚ) / 576460752303423488⟩, ⟨(674440694602586625 : ℚ) / 1152921504606846976, (674598711168282717 : ℚ) / 1152921504606846976⟩, ⟨(34930671720896607 : ℚ) / 576460752303423488, (2188132389739985 : ℚ) / 36028797018963968⟩]
  outputBox := ![⟨(3663664803285111619 : ℚ) / 1152921504606846976, (3664421691536015305 : ℚ) / 1152921504606846976⟩, ⟨(675270182280170835 : ℚ) / 1152921504606846976, (675436961015245291 : ℚ) / 1152921504606846976⟩, ⟨(17036469173406073 : ℚ) / 288230376151711744, (34154710695712153 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer78
  offsetRadius := (333741033615 : ℚ) / 36028797018963968
  inputRadius := (2478519727646634577 : ℚ) / 576460752303423488
theorem tangent78_1_valid : DoubletonTangentSemantic.ResidualValid tangent78_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state80 : Doubleton 2 := { KAMCoreIIC0.Family.state80 with
  parameters := parameters
  remainderBox := ![⟨(-739632717 : ℚ) / 576460752303423488, (739632699 : ℚ) / 576460752303423488⟩, ⟨(-114715539 : ℚ) / 576460752303423488, (28678885 : ℚ) / 144115188075855872⟩, ⟨(-205987205 : ℚ) / 1152921504606846976, (51496803 : ℚ) / 288230376151711744⟩] }
def step79 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step79 with
  input := state79
  output := state80 }
theorem step79_valid : step79.Valid := by
  refine ⟨KAMCoreIIC0.Family.step79_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step79_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step79_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step79_accepted : step79.Accepted :=
  ⟨KAMCoreIIC0.Family.step79_accepted.1,step79_valid,KAMCoreIIC0.Family.step79_accepted.2.2⟩
theorem transfer79_valid : DoubletonTangentSemantic.CenterBounds step79
    KAMCoreIIPrecise.transfer79 := KAMCoreIIPrecise.transfer79_valid

def tangent79_0 : DoubletonTangent 2 where
  step := step79
  inputBox := ![⟨(21958403093260298215 : ℚ) / 1152921504606846976, (21960380966324324051 : ℚ) / 1152921504606846976⟩, ⟨(-497753232046569359 : ℚ) / 1152921504606846976, (-121315582537471 : ℚ) / 281474976710656⟩, ⟨(-111590289356849 : ℚ) / 288230376151711744, (446361157427251 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(10682317798299321399 : ℚ) / 576460752303423488, (10683320431607653449 : ℚ) / 576460752303423488⟩, ⟨(-494187063903611551 : ℚ) / 1152921504606846976, (-493297475135277567 : ℚ) / 1152921504606846976⟩, ⟨(-114949358831615 : ℚ) / 288230376151711744, (57474679415795 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer79
  offsetRadius := (2587445937307 : ℚ) / 288230376151711744
  inputRadius := (882480703629068719 : ℚ) / 36028797018963968
theorem tangent79_0_valid : DoubletonTangentSemantic.ResidualValid tangent79_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent79_1 : DoubletonTangent 2 where
  step := step79
  inputBox := ![⟨(3663664803285111619 : ℚ) / 1152921504606846976, (3664421691536015305 : ℚ) / 1152921504606846976⟩, ⟨(675270182280170835 : ℚ) / 1152921504606846976, (675436961015245291 : ℚ) / 1152921504606846976⟩, ⟨(17036469173406073 : ℚ) / 288230376151711744, (34154710695712153 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3588314944049296437 : ℚ) / 1152921504606846976, (3589066254151453265 : ℚ) / 1152921504606846976⟩, ⟨(671202366304644423 : ℚ) / 1152921504606846976, (671376814449114807 : ℚ) / 1152921504606846976⟩, ⟨(66605780429622529 : ℚ) / 1152921504606846976, (66773685879455395 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer79
  offsetRadius := (2587445937307 : ℚ) / 288230376151711744
  inputRadius := (2417770534729578759 : ℚ) / 576460752303423488
theorem tangent79_1_valid : DoubletonTangentSemantic.ResidualValid tangent79_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
