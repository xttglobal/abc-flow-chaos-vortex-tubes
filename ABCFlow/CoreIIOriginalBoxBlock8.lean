/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock7
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state81 : Doubleton 2 := { KAMCoreIIC0.Family.state81 with
  parameters := parameters
  remainderBox := ![⟨(-363893655 : ℚ) / 288230376151711744, (1455574585 : ℚ) / 1152921504606846976⟩, ⟨(-31028013 : ℚ) / 144115188075855872, (248224105 : ℚ) / 1152921504606846976⟩, ⟨(-52792541 : ℚ) / 288230376151711744, (211170171 : ℚ) / 1152921504606846976⟩] }
def step80 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step80 with
  input := state80
  output := state81 }
theorem step80_valid : step80.Valid := by
  refine ⟨KAMCoreIIC0.Family.step80_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step80_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step80_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step80_accepted : step80.Accepted :=
  ⟨KAMCoreIIC0.Family.step80_accepted.1,step80_valid,KAMCoreIIC0.Family.step80_accepted.2.2⟩
theorem transfer80_valid : DoubletonTangentSemantic.CenterBounds step80
    KAMCoreIIPrecise.transfer80 := KAMCoreIIPrecise.transfer80_valid

def tangent80_0 : DoubletonTangent 2 where
  step := step80
  inputBox := ![⟨(10682317798299321399 : ℚ) / 576460752303423488, (10683320431607653449 : ℚ) / 576460752303423488⟩, ⟨(-494187063903611551 : ℚ) / 1152921504606846976, (-493297475135277567 : ℚ) / 1152921504606846976⟩, ⟨(-114949358831615 : ℚ) / 288230376151711744, (57474679415795 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(2589446280799858095 : ℚ) / 144115188075855872, (20717601985106259693 : ℚ) / 1152921504606846976⟩, ⟨(-127508257467551271 : ℚ) / 288230376151711744, (-63632720034307569 : ℚ) / 144115188075855872⟩, ⟨(-59065859785229 : ℚ) / 144115188075855872, (472526878281827 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer80
  offsetRadius := (4990312422333 : ℚ) / 576460752303423488
  inputRadius := (13603763846778380775 : ℚ) / 576460752303423488
theorem tangent80_0_valid : DoubletonTangentSemantic.ResidualValid tangent80_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent80_1 : DoubletonTangent 2 where
  step := step80
  inputBox := ![⟨(3588314944049296437 : ℚ) / 1152921504606846976, (3589066254151453265 : ℚ) / 1152921504606846976⟩, ⟨(671202366304644423 : ℚ) / 1152921504606846976, (671376814449114807 : ℚ) / 1152921504606846976⟩, ⟨(66605780429622529 : ℚ) / 1152921504606846976, (66773685879455395 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(438791591234198513 : ℚ) / 144115188075855872, (438884699049875373 : ℚ) / 144115188075855872⟩, ⟨(693796781738111259 : ℚ) / 1152921504606846976, (693986161646861685 : ℚ) / 1152921504606846976⟩, ⟨(32659524100277951 : ℚ) / 576460752303423488, (65491183682394587 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer80
  offsetRadius := (4990312422333 : ℚ) / 576460752303423488
  inputRadius := (4704036217929960551 : ℚ) / 1152921504606846976
theorem tangent80_1_valid : DoubletonTangentSemantic.ResidualValid tangent80_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state82 : Doubleton 2 := { KAMCoreIIC0.Family.state82 with
  parameters := parameters
  remainderBox := ![⟨(-1431288997 : ℚ) / 1152921504606846976, (1431288963 : ℚ) / 1152921504606846976⟩, ⟨(-284259387 : ℚ) / 1152921504606846976, (284259387 : ℚ) / 1152921504606846976⟩, ⟨(-216562379 : ℚ) / 1152921504606846976, (108281193 : ℚ) / 576460752303423488⟩] }
def step81 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step81 with
  input := state81
  output := state82 }
theorem step81_valid : step81.Valid := by
  refine ⟨KAMCoreIIC0.Family.step81_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step81_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step81_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step81_accepted : step81.Accepted :=
  ⟨KAMCoreIIC0.Family.step81_accepted.1,step81_valid,KAMCoreIIC0.Family.step81_accepted.2.2⟩
theorem transfer81_valid : DoubletonTangentSemantic.CenterBounds step81
    KAMCoreIIPrecise.transfer81 := KAMCoreIIPrecise.transfer81_valid

def tangent81_0 : DoubletonTangent 2 where
  step := step81
  inputBox := ![⟨(2589446280799858095 : ℚ) / 144115188075855872, (20717601985106259693 : ℚ) / 1152921504606846976⟩, ⟨(-127508257467551271 : ℚ) / 288230376151711744, (-63632720034307569 : ℚ) / 144115188075855872⟩, ⟨(-59065859785229 : ℚ) / 144115188075855872, (472526878281827 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(5007383243877484141 : ℚ) / 288230376151711744, (10015796414639138045 : ℚ) / 576460752303423488⟩, ⟨(-557735205311696039 : ℚ) / 1152921504606846976, (-556614873000866601 : ℚ) / 1152921504606846976⟩, ⟨(-484975611500483 : ℚ) / 1152921504606846976, (484975611500513 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer81
  offsetRadius := (4792087200151 : ℚ) / 576460752303423488
  inputRadius := (3261852203077390941 : ℚ) / 144115188075855872
theorem tangent81_0_valid : DoubletonTangentSemantic.ResidualValid tangent81_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent81_1 : DoubletonTangent 2 where
  step := step81
  inputBox := ![⟨(438791591234198513 : ℚ) / 144115188075855872, (438884699049875373 : ℚ) / 144115188075855872⟩, ⟨(693796781738111259 : ℚ) / 1152921504606846976, (693986161646861685 : ℚ) / 1152921504606846976⟩, ⟨(32659524100277951 : ℚ) / 576460752303423488, (65491183682394587 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3433236018856605331 : ℚ) / 1152921504606846976, (1716987190860571373 : ℚ) / 576460752303423488⟩, ⟨(190026505114309795 : ℚ) / 288230376151711744, (760323453527332995 : ℚ) / 1152921504606846976⟩, ⟨(64334338543134531 : ℚ) / 1152921504606846976, (1007980182729223 : ℚ) / 18014398509481984⟩]
  transfer := KAMCoreIIPrecise.transfer81
  offsetRadius := (4792087200151 : ℚ) / 576460752303423488
  inputRadius := (1141987302949461717 : ℚ) / 288230376151711744
theorem tangent81_1_valid : DoubletonTangentSemantic.ResidualValid tangent81_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state83 : Doubleton 2 := { KAMCoreIIC0.Family.state83 with
  parameters := parameters
  remainderBox := ![⟨(-1407814995 : ℚ) / 1152921504606846976, (1407814961 : ℚ) / 1152921504606846976⟩, ⟨(-40115627 : ℚ) / 144115188075855872, (40115627 : ℚ) / 144115188075855872⟩, ⟨(-222266871 : ℚ) / 1152921504606846976, (111133439 : ℚ) / 576460752303423488⟩] }
def step82 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step82 with
  input := state82
  output := state83 }
theorem step82_valid : step82.Valid := by
  refine ⟨KAMCoreIIC0.Family.step82_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step82_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step82_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step82_accepted : step82.Accepted :=
  ⟨KAMCoreIIC0.Family.step82_accepted.1,step82_valid,KAMCoreIIC0.Family.step82_accepted.2.2⟩
theorem transfer82_valid : DoubletonTangentSemantic.CenterBounds step82
    KAMCoreIIPrecise.transfer82 := KAMCoreIIPrecise.transfer82_valid

def tangent82_0 : DoubletonTangent 2 where
  step := step82
  inputBox := ![⟨(5007383243877484141 : ℚ) / 288230376151711744, (10015796414639138045 : ℚ) / 576460752303423488⟩, ⟨(-557735205311696039 : ℚ) / 1152921504606846976, (-556614873000866601 : ℚ) / 1152921504606846976⟩, ⟨(-484975611500483 : ℚ) / 1152921504606846976, (484975611500513 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(19323119025194068043 : ℚ) / 1152921504606846976, (9662605657239674993 : ℚ) / 576460752303423488⟩, ⟨(-150528487665554457 : ℚ) / 288230376151711744, (-150210486981525845 : ℚ) / 288230376151711744⟩, ⟨(-62192833555083 : ℚ) / 144115188075855872, (248771334220381 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer82
  offsetRadius := (9172090901069 : ℚ) / 1152921504606846976
  inputRadius := (24932863790441591061 : ℚ) / 1152921504606846976
theorem tangent82_0_valid : DoubletonTangentSemantic.ResidualValid tangent82_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent82_1 : DoubletonTangent 2 where
  step := step82
  inputBox := ![⟨(3433236018856605331 : ℚ) / 1152921504606846976, (1716987190860571373 : ℚ) / 576460752303423488⟩, ⟨(190026505114309795 : ℚ) / 288230376151711744, (760323453527332995 : ℚ) / 1152921504606846976⟩, ⟨(64334338543134531 : ℚ) / 1152921504606846976, (1007980182729223 : ℚ) / 18014398509481984⟩]
  outputBox := ![⟨(1680100354831389781 : ℚ) / 576460752303423488, (3360933321763477633 : ℚ) / 1152921504606846976⟩, ⟨(822327934102366715 : ℚ) / 1152921504606846976, (102821736586845033 : ℚ) / 144115188075855872⟩, ⟨(15919107069477957 : ℚ) / 288230376151711744, (63857249298779793 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer82
  offsetRadius := (9172090901069 : ℚ) / 1152921504606846976
  inputRadius := (4432407977963806537 : ℚ) / 1152921504606846976
theorem tangent82_1_valid : DoubletonTangentSemantic.ResidualValid tangent82_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state84 : Doubleton 2 := { KAMCoreIIC0.Family.state84 with
  parameters := parameters
  remainderBox := ![⟨(-1387179411 : ℚ) / 1152921504606846976, (346794845 : ℚ) / 288230376151711744⟩, ⟨(-357582825 : ℚ) / 1152921504606846976, (178791413 : ℚ) / 576460752303423488⟩, ⟨(-114219459 : ℚ) / 576460752303423488, (228438925 : ℚ) / 1152921504606846976⟩] }
def step83 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step83 with
  input := state83
  output := state84 }
theorem step83_valid : step83.Valid := by
  refine ⟨KAMCoreIIC0.Family.step83_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step83_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step83_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step83_accepted : step83.Accepted :=
  ⟨KAMCoreIIC0.Family.step83_accepted.1,step83_valid,KAMCoreIIC0.Family.step83_accepted.2.2⟩
theorem transfer83_valid : DoubletonTangentSemantic.CenterBounds step83
    KAMCoreIIPrecise.transfer83 := KAMCoreIIPrecise.transfer83_valid

def tangent83_0 : DoubletonTangent 2 where
  step := step83
  inputBox := ![⟨(19323119025194068043 : ℚ) / 1152921504606846976, (9662605657239674993 : ℚ) / 576460752303423488⟩, ⟨(-150528487665554457 : ℚ) / 288230376151711744, (-150210486981525845 : ℚ) / 288230376151711744⟩, ⟨(-62192833555083 : ℚ) / 144115188075855872, (248771334220381 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(18610715341351088111 : ℚ) / 1152921504606846976, (4653212552354554337 : ℚ) / 288230376151711744⟩, ⟨(-642496779275337053 : ℚ) / 1152921504606846976, (-320536746679861917 : ℚ) / 576460752303423488⟩, ⟨(-255286930663059 : ℚ) / 576460752303423488, (255286930663099 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer83
  offsetRadius := (8755238195913 : ℚ) / 1152921504606846976
  inputRadius := (11875594342099663059 : ℚ) / 576460752303423488
theorem tangent83_0_valid : DoubletonTangentSemantic.ResidualValid tangent83_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent83_1 : DoubletonTangent 2 where
  step := step83
  inputBox := ![⟨(1680100354831389781 : ℚ) / 576460752303423488, (3360933321763477633 : ℚ) / 1152921504606846976⟩, ⟨(822327934102366715 : ℚ) / 1152921504606846976, (102821736586845033 : ℚ) / 144115188075855872⟩, ⟨(15919107069477957 : ℚ) / 288230376151711744, (63857249298779793 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3293926769130844779 : ℚ) / 1152921504606846976, (3294655705705766975 : ℚ) / 1152921504606846976⟩, ⟨(27484419415443449 : ℚ) / 36028797018963968, (219943960842956059 : ℚ) / 288230376151711744⟩, ⟨(63352380807298073 : ℚ) / 1152921504606846976, (63537919477903325 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer83
  offsetRadius := (8755238195913 : ℚ) / 1152921504606846976
  inputRadius := (2150987783137722487 : ℚ) / 576460752303423488
theorem tangent83_1_valid : DoubletonTangentSemantic.ResidualValid tangent83_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state85 : Doubleton 2 := { KAMCoreIIC0.Family.state85 with
  parameters := parameters
  remainderBox := ![⟨(-1370645913 : ℚ) / 1152921504606846976, (1370645883 : ℚ) / 1152921504606846976⟩, ⟨(-393393423 : ℚ) / 1152921504606846976, (24587089 : ℚ) / 72057594037927936⟩, ⟨(-60944665 : ℚ) / 288230376151711744, (121889333 : ℚ) / 576460752303423488⟩] }
def step84 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step84 with
  input := state84
  output := state85 }
theorem step84_valid : step84.Valid := by
  refine ⟨KAMCoreIIC0.Family.step84_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step84_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step84_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step84_accepted : step84.Accepted :=
  ⟨KAMCoreIIC0.Family.step84_accepted.1,step84_valid,KAMCoreIIC0.Family.step84_accepted.2.2⟩
theorem transfer84_valid : DoubletonTangentSemantic.CenterBounds step84
    KAMCoreIIPrecise.transfer84 := KAMCoreIIPrecise.transfer84_valid

def tangent84_0 : DoubletonTangent 2 where
  step := step84
  inputBox := ![⟨(18610715341351088111 : ℚ) / 1152921504606846976, (4653212552354554337 : ℚ) / 288230376151711744⟩, ⟨(-642496779275337053 : ℚ) / 1152921504606846976, (-320536746679861917 : ℚ) / 576460752303423488⟩, ⟨(-255286930663059 : ℚ) / 576460752303423488, (255286930663099 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(17904304528745154219 : ℚ) / 1152921504606846976, (8953247733496848657 : ℚ) / 576460752303423488⟩, ⟨(-678143861390280325 : ℚ) / 1152921504606846976, (-42285816715093775 : ℚ) / 72057594037927936⟩, ⟨(-135883227629785 : ℚ) / 288230376151711744, (543532910519207 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer84
  offsetRadius := (8357296271891 : ℚ) / 1152921504606846976
  inputRadius := (22576245423178785147 : ℚ) / 1152921504606846976
theorem tangent84_0_valid : DoubletonTangentSemantic.ResidualValid tangent84_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent84_1 : DoubletonTangent 2 where
  step := step84
  inputBox := ![⟨(3293926769130844779 : ℚ) / 1152921504606846976, (3294655705705766975 : ℚ) / 1152921504606846976⟩, ⟨(27484419415443449 : ℚ) / 36028797018963968, (219943960842956059 : ℚ) / 288230376151711744⟩, ⟨(63352380807298073 : ℚ) / 1152921504606846976, (63537919477903325 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(404566780921936345 : ℚ) / 144115188075855872, (1618631204776607911 : ℚ) / 576460752303423488⟩, ⟨(930551125216918673 : ℚ) / 1152921504606846976, (465426667542670005 : ℚ) / 576460752303423488⟩, ⟨(8208996901880727 : ℚ) / 144115188075855872, (65869589952680837 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer84
  offsetRadius := (8357296271891 : ℚ) / 1152921504606846976
  inputRadius := (4180472669210153367 : ℚ) / 1152921504606846976
theorem tangent84_1_valid : DoubletonTangentSemantic.ResidualValid tangent84_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state86 : Doubleton 2 := { KAMCoreIIC0.Family.state86 with
  parameters := parameters
  remainderBox := ![⟨(-1359200809 : ℚ) / 1152921504606846976, (339800195 : ℚ) / 288230376151711744⟩, ⟨(-427497657 : ℚ) / 1152921504606846976, (427497659 : ℚ) / 1152921504606846976⟩, ⟨(-32940515 : ℚ) / 144115188075855872, (263524127 : ℚ) / 1152921504606846976⟩] }
def step85 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step85 with
  input := state85
  output := state86 }
theorem step85_valid : step85.Valid := by
  refine ⟨KAMCoreIIC0.Family.step85_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step85_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step85_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step85_accepted : step85.Accepted :=
  ⟨KAMCoreIIC0.Family.step85_accepted.1,step85_valid,KAMCoreIIC0.Family.step85_accepted.2.2⟩
theorem transfer85_valid : DoubletonTangentSemantic.CenterBounds step85
    KAMCoreIIPrecise.transfer85 := KAMCoreIIPrecise.transfer85_valid

def tangent85_0 : DoubletonTangent 2 where
  step := step85
  inputBox := ![⟨(17904304528745154219 : ℚ) / 1152921504606846976, (8953247733496848657 : ℚ) / 576460752303423488⟩, ⟨(-678143861390280325 : ℚ) / 1152921504606846976, (-42285816715093775 : ℚ) / 72057594037927936⟩, ⟨(-135883227629785 : ℚ) / 288230376151711744, (543532910519207 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(4303372819575889799 : ℚ) / 288230376151711744, (8607877077253214725 : ℚ) / 576460752303423488⟩, ⟨(-708271959959638015 : ℚ) / 1152921504606846976, (-176640314372001683 : ℚ) / 288230376151711744⟩, ⟨(-292870516916517 : ℚ) / 576460752303423488, (36608814614569 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer85
  offsetRadius := (7974466733123 : ℚ) / 1152921504606846976
  inputRadius := (10715409112661157417 : ℚ) / 576460752303423488
theorem tangent85_0_valid : DoubletonTangentSemantic.ResidualValid tangent85_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent85_1 : DoubletonTangent 2 where
  step := step85
  inputBox := ![⟨(404566780921936345 : ℚ) / 144115188075855872, (1618631204776607911 : ℚ) / 576460752303423488⟩, ⟨(930551125216918673 : ℚ) / 1152921504606846976, (465426667542670005 : ℚ) / 576460752303423488⟩, ⟨(8208996901880727 : ℚ) / 144115188075855872, (65869589952680837 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3189484214551034403 : ℚ) / 1152921504606846976, (1595107551286203703 : ℚ) / 576460752303423488⟩, ⟨(487161290849768315 : ℚ) / 576460752303423488, (974651202364537085 : ℚ) / 1152921504606846976⟩, ⟨(34589678687541641 : ℚ) / 576460752303423488, (34696266384708515 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer85
  offsetRadius := (7974466733123 : ℚ) / 1152921504606846976
  inputRadius := (4070810588904610153 : ℚ) / 1152921504606846976
theorem tangent85_1_valid : DoubletonTangentSemantic.ResidualValid tangent85_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state87 : Doubleton 2 := { KAMCoreIIC0.Family.state87 with
  parameters := parameters
  remainderBox := ![⟨(-1353528869 : ℚ) / 1152921504606846976, (676764421 : ℚ) / 576460752303423488⟩, ⟨(-229433239 : ℚ) / 576460752303423488, (458866479 : ℚ) / 1152921504606846976⟩, ⟨(-284712673 : ℚ) / 1152921504606846976, (35589085 : ℚ) / 144115188075855872⟩] }
def step86 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step86 with
  input := state86
  output := state87 }
theorem step86_valid : step86.Valid := by
  refine ⟨KAMCoreIIC0.Family.step86_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step86_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step86_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step86_accepted : step86.Accepted :=
  ⟨KAMCoreIIC0.Family.step86_accepted.1,step86_valid,KAMCoreIIC0.Family.step86_accepted.2.2⟩
theorem transfer86_valid : DoubletonTangentSemantic.CenterBounds step86
    KAMCoreIIPrecise.transfer86 := KAMCoreIIPrecise.transfer86_valid

def tangent86_0 : DoubletonTangent 2 where
  step := step86
  inputBox := ![⟨(4303372819575889799 : ℚ) / 288230376151711744, (8607877077253214725 : ℚ) / 576460752303423488⟩, ⟨(-708271959959638015 : ℚ) / 1152921504606846976, (-176640314372001683 : ℚ) / 288230376151711744⟩, ⟨(-292870516916517 : ℚ) / 576460752303423488, (36608814614569 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(8272845092322447333 : ℚ) / 576460752303423488, (8274021201074912943 : ℚ) / 576460752303423488⟩, ⟨(-45756346826892823 : ℚ) / 72057594037927936, (-730262683010372351 : ℚ) / 1152921504606846976⟩, ⟨(-315285843832573 : ℚ) / 576460752303423488, (630571687665205 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer86
  offsetRadius := (7604130012023 : ℚ) / 1152921504606846976
  inputRadius := (20333754600066826093 : ℚ) / 1152921504606846976
theorem tangent86_0_valid : DoubletonTangentSemantic.ResidualValid tangent86_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent86_1 : DoubletonTangent 2 where
  step := step86
  inputBox := ![⟨(3189484214551034403 : ℚ) / 1152921504606846976, (1595107551286203703 : ℚ) / 576460752303423488⟩, ⟨(487161290849768315 : ℚ) / 576460752303423488, (974651202364537085 : ℚ) / 1152921504606846976⟩, ⟨(34589678687541641 : ℚ) / 576460752303423488, (34696266384708515 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3153525134384524223 : ℚ) / 1152921504606846976, (788565661434582457 : ℚ) / 288230376151711744⟩, ⟨(1009648263393485913 : ℚ) / 1152921504606846976, (1010001149342501099 : ℚ) / 1152921504606846976⟩, ⟨(73042508396442527 : ℚ) / 1152921504606846976, (73272326638510759 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer86
  offsetRadius := (7604130012023 : ℚ) / 1152921504606846976
  inputRadius := (993742621063818615 : ℚ) / 288230376151711744
theorem tangent86_1_valid : DoubletonTangentSemantic.ResidualValid tangent86_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state88 : Doubleton 2 := { KAMCoreIIC0.Family.state88 with
  parameters := parameters
  remainderBox := ![⟨(-676929407 : ℚ) / 576460752303423488, (338464697 : ℚ) / 288230376151711744⟩, ⟨(-121616743 : ℚ) / 288230376151711744, (486466973 : ℚ) / 1152921504606846976⟩, ⟨(-153789551 : ℚ) / 576460752303423488, (307579109 : ℚ) / 1152921504606846976⟩] }
def step87 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step87 with
  input := state87
  output := state88 }
theorem step87_valid : step87.Valid := by
  refine ⟨KAMCoreIIC0.Family.step87_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step87_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step87_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step87_accepted : step87.Accepted :=
  ⟨KAMCoreIIC0.Family.step87_accepted.1,step87_valid,KAMCoreIIC0.Family.step87_accepted.2.2⟩
theorem transfer87_valid : DoubletonTangentSemantic.CenterBounds step87
    KAMCoreIIPrecise.transfer87 := KAMCoreIIPrecise.transfer87_valid

def tangent87_0 : DoubletonTangent 2 where
  step := step87
  inputBox := ![⟨(8272845092322447333 : ℚ) / 576460752303423488, (8274021201074912943 : ℚ) / 576460752303423488⟩, ⟨(-45756346826892823 : ℚ) / 72057594037927936, (-730262683010372351 : ℚ) / 1152921504606846976⟩, ⟨(-315285843832573 : ℚ) / 576460752303423488, (630571687665205 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(994150405518153385 : ℚ) / 72057594037927936, (15908865955142935495 : ℚ) / 1152921504606846976⟩, ⟨(-187231805237144553 : ℚ) / 288230376151711744, (-186744048177637197 : ℚ) / 288230376151711744⟩, ⟨(-84829311751021 : ℚ) / 144115188075855872, (678634494008231 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer87
  offsetRadius := (7251068780465 : ℚ) / 1152921504606846976
  inputRadius := (19299946438805969291 : ℚ) / 1152921504606846976
theorem tangent87_0_valid : DoubletonTangentSemantic.ResidualValid tangent87_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent87_1 : DoubletonTangent 2 where
  step := step87
  inputBox := ![⟨(3153525134384524223 : ℚ) / 1152921504606846976, (788565661434582457 : ℚ) / 288230376151711744⟩, ⟨(1009648263393485913 : ℚ) / 1152921504606846976, (1010001149342501099 : ℚ) / 1152921504606846976⟩, ⟨(73042508396442527 : ℚ) / 1152921504606846976, (73272326638510759 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1564334936588634143 : ℚ) / 576460752303423488, (3129418069354521201 : ℚ) / 1152921504606846976⟩, ⟨(1035445562568117477 : ℚ) / 1152921504606846976, (1035819771353427863 : ℚ) / 1152921504606846976⟩, ⟨(77321235576834175 : ℚ) / 1152921504606846976, (77569004672854079 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer87
  offsetRadius := (7251068780465 : ℚ) / 1152921504606846976
  inputRadius := (3894040198003421297 : ℚ) / 1152921504606846976
theorem tangent87_1_valid : DoubletonTangentSemantic.ResidualValid tangent87_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state89 : Doubleton 2 := { KAMCoreIIC0.Family.state89 with
  parameters := parameters
  remainderBox := ![⟨(-1360321157 : ℚ) / 1152921504606846976, (680160567 : ℚ) / 576460752303423488⟩, ⟨(-509289833 : ℚ) / 1152921504606846976, (509289835 : ℚ) / 1152921504606846976⟩, ⟨(-166222775 : ℚ) / 576460752303423488, (83111389 : ℚ) / 288230376151711744⟩] }
def step88 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step88 with
  input := state88
  output := state89 }
theorem step88_valid : step88.Valid := by
  refine ⟨KAMCoreIIC0.Family.step88_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step88_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step88_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step88_accepted : step88.Accepted :=
  ⟨KAMCoreIIC0.Family.step88_accepted.1,step88_valid,KAMCoreIIC0.Family.step88_accepted.2.2⟩
theorem transfer88_valid : DoubletonTangentSemantic.CenterBounds step88
    KAMCoreIIPrecise.transfer88 := KAMCoreIIPrecise.transfer88_valid

def tangent88_0 : DoubletonTangent 2 where
  step := step88
  inputBox := ![⟨(994150405518153385 : ℚ) / 72057594037927936, (15908865955142935495 : ℚ) / 1152921504606846976⟩, ⟨(-187231805237144553 : ℚ) / 288230376151711744, (-186744048177637197 : ℚ) / 288230376151711744⟩, ⟨(-84829311751021 : ℚ) / 144115188075855872, (678634494008231 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(15299547209559374485 : ℚ) / 1152921504606846976, (15302131672529936187 : ℚ) / 1152921504606846976⟩, ⟨(-379102693301577815 : ℚ) / 576460752303423488, (-378081159417226215 : ℚ) / 576460752303423488⟩, ⟨(-730595271968387 : ℚ) / 1152921504606846976, (730595271968455 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer88
  offsetRadius := (1729701148199 : ℚ) / 288230376151711744
  inputRadius := (18340482797457892879 : ℚ) / 1152921504606846976
theorem tangent88_0_valid : DoubletonTangentSemantic.ResidualValid tangent88_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent88_1 : DoubletonTangent 2 where
  step := step88
  inputBox := ![⟨(1564334936588634143 : ℚ) / 576460752303423488, (3129418069354521201 : ℚ) / 1152921504606846976⟩, ⟨(1035445562568117477 : ℚ) / 1152921504606846976, (1035819771353427863 : ℚ) / 1152921504606846976⟩, ⟨(77321235576834175 : ℚ) / 1152921504606846976, (77569004672854079 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3114213543917405205 : ℚ) / 1152921504606846976, (1557488251021787255 : ℚ) / 576460752303423488⟩, ⟨(525419671505511171 : ℚ) / 576460752303423488, (1051231153716645955 : ℚ) / 1152921504606846976⟩, ⟨(82078085870941617 : ℚ) / 1152921504606846976, (82345359572081041 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer88
  offsetRadius := (1729701148199 : ℚ) / 288230376151711744
  inputRadius := (478535722356803455 : ℚ) / 144115188075855872
theorem tangent88_1_valid : DoubletonTangentSemantic.ResidualValid tangent88_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state90 : Doubleton 2 := { KAMCoreIIC0.Family.state90 with
  parameters := parameters
  remainderBox := ![⟨(-1372641477 : ℚ) / 1152921504606846976, (1372641453 : ℚ) / 1152921504606846976⟩, ⟨(-131611839 : ℚ) / 288230376151711744, (263223679 : ℚ) / 576460752303423488⟩, ⟨(-179815529 : ℚ) / 576460752303423488, (359631065 : ℚ) / 1152921504606846976⟩] }
def step89 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step89 with
  input := state89
  output := state90 }
theorem step89_valid : step89.Valid := by
  refine ⟨KAMCoreIIC0.Family.step89_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step89_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step89_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step89_accepted : step89.Accepted :=
  ⟨KAMCoreIIC0.Family.step89_accepted.1,step89_valid,KAMCoreIIC0.Family.step89_accepted.2.2⟩
theorem transfer89_valid : DoubletonTangentSemantic.CenterBounds step89
    KAMCoreIIPrecise.transfer89 := KAMCoreIIPrecise.transfer89_valid

def tangent89_0 : DoubletonTangent 2 where
  step := step89
  inputBox := ![⟨(15299547209559374485 : ℚ) / 1152921504606846976, (15302131672529936187 : ℚ) / 1152921504606846976⟩, ⟨(-379102693301577815 : ℚ) / 576460752303423488, (-378081159417226215 : ℚ) / 576460752303423488⟩, ⟨(-730595271968387 : ℚ) / 1152921504606846976, (730595271968455 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(920482088923013497 : ℚ) / 72057594037927936, (14730439285589433271 : ℚ) / 1152921504606846976⟩, ⟨(-759646210776726595 : ℚ) / 1152921504606846976, (-189383729414715837 : ℚ) / 288230376151711744⟩, ⟨(-787187347543811 : ℚ) / 1152921504606846976, (787187347543871 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer89
  offsetRadius := (3304860122065 : ℚ) / 576460752303423488
  inputRadius := (17462911044749597017 : ℚ) / 1152921504606846976
theorem tangent89_0_valid : DoubletonTangentSemantic.ResidualValid tangent89_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent89_1 : DoubletonTangent 2 where
  step := step89
  inputBox := ![⟨(3114213543917405205 : ℚ) / 1152921504606846976, (1557488251021787255 : ℚ) / 576460752303423488⟩, ⟨(525419671505511171 : ℚ) / 576460752303423488, (1051231153716645955 : ℚ) / 1152921504606846976⟩, ⟨(82078085870941617 : ℚ) / 1152921504606846976, (82345359572081041 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3108803757719958997 : ℚ) / 1152921504606846976, (1554792667081011337 : ℚ) / 576460752303423488⟩, ⟨(1055291566072125619 : ℚ) / 1152921504606846976, (1055696553814003725 : ℚ) / 1152921504606846976⟩, ⟨(43690453062410035 : ℚ) / 576460752303423488, (21917377191587819 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer89
  offsetRadius := (3304860122065 : ℚ) / 576460752303423488
  inputRadius := (3777280669495186039 : ℚ) / 1152921504606846976
theorem tangent89_1_valid : DoubletonTangentSemantic.ResidualValid tangent89_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
