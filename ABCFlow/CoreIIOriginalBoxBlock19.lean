/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock18
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state191 : Doubleton 2 := { KAMCoreIIC0.Family.state191 with
  parameters := parameters
  remainderBox := ![⟨(-4633916021 : ℚ) / 288230376151711744, (18535664155 : ℚ) / 1152921504606846976⟩, ⟨(-2246546353 : ℚ) / 288230376151711744, (4493092689 : ℚ) / 576460752303423488⟩, ⟨(-3275301849 : ℚ) / 1152921504606846976, (818825463 : ℚ) / 288230376151711744⟩] }
def step190 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step190 with
  input := state190
  output := state191 }
theorem step190_valid : step190.Valid := by
  refine ⟨KAMCoreIIC0.Family.step190_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step190_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step190_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step190_accepted : step190.Accepted :=
  ⟨KAMCoreIIC0.Family.step190_accepted.1,step190_valid,KAMCoreIIC0.Family.step190_accepted.2.2⟩
theorem transfer190_valid : DoubletonTangentSemantic.CenterBounds step190
    KAMCoreIIPrecise.transfer190 := KAMCoreIIPrecise.transfer190_valid

def tangent190_0 : DoubletonTangent 2 where
  step := step190
  inputBox := ![⟨(5331634868445910149 : ℚ) / 1152921504606846976, (2699763017813557413 : ℚ) / 576460752303423488⟩, ⟨(-346814835666489249 : ℚ) / 1152921504606846976, (-157755316634084167 : ℚ) / 576460752303423488⟩, ⟨(-97816758619637 : ℚ) / 18014398509481984, (6260272551657435 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2765068876238724337 : ℚ) / 576460752303423488, (5602715941966474145 : ℚ) / 1152921504606846976⟩, ⟨(-90500600438734999 : ℚ) / 288230376151711744, (-328182873453489189 : ℚ) / 1152921504606846976⟩, ⟨(-5990500774285963 : ℚ) / 1152921504606846976, (1497625193571649 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer190
  offsetRadius := (2972165743019 : ℚ) / 1152921504606846976
  inputRadius := (2107861233527314409 : ℚ) / 288230376151711744
theorem tangent190_0_valid : DoubletonTangentSemantic.ResidualValid tangent190_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent190_1 : DoubletonTangent 2 where
  step := step190
  inputBox := ![⟨(298062138147361871 : ℚ) / 576460752303423488, (152489678890419361 : ℚ) / 288230376151711744⟩, ⟨(59554109208785333 : ℚ) / 72057594037927936, (479848195499092249 : ℚ) / 576460752303423488⟩, ⟨(485385361564996357 : ℚ) / 1152921504606846976, (488230549024706401 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(269712891179466679 : ℚ) / 576460752303423488, (138562957680537845 : ℚ) / 288230376151711744⟩, ⟨(64953153731090491 : ℚ) / 72057594037927936, (1046640631413833465 : ℚ) / 1152921504606846976⟩, ⟨(464311519572686855 : ℚ) / 1152921504606846976, (233516974102347107 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer190
  offsetRadius := (2972165743019 : ℚ) / 1152921504606846976
  inputRadius := (1599043254970694471 : ℚ) / 1152921504606846976
theorem tangent190_1_valid : DoubletonTangentSemantic.ResidualValid tangent190_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state192 : Doubleton 2 := { KAMCoreIIC0.Family.state192 with
  parameters := parameters
  remainderBox := ![⟨(-1243961315 : ℚ) / 72057594037927936, (4975845279 : ℚ) / 288230376151711744⟩, ⟨(-300950493 : ℚ) / 36028797018963968, (2407603935 : ℚ) / 288230376151711744⟩, ⟨(-779930745 : ℚ) / 288230376151711744, (389965373 : ℚ) / 144115188075855872⟩] }
def step191 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step191 with
  input := state191
  output := state192 }
theorem step191_valid : step191.Valid := by
  refine ⟨KAMCoreIIC0.Family.step191_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step191_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step191_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step191_accepted : step191.Accepted :=
  ⟨KAMCoreIIC0.Family.step191_accepted.1,step191_valid,KAMCoreIIC0.Family.step191_accepted.2.2⟩
theorem transfer191_valid : DoubletonTangentSemantic.CenterBounds step191
    KAMCoreIIPrecise.transfer191 := KAMCoreIIPrecise.transfer191_valid

def tangent191_0 : DoubletonTangent 2 where
  step := step191
  inputBox := ![⟨(2765068876238724337 : ℚ) / 576460752303423488, (5602715941966474145 : ℚ) / 1152921504606846976⟩, ⟨(-90500600438734999 : ℚ) / 288230376151711744, (-328182873453489189 : ℚ) / 1152921504606846976⟩, ⟨(-5990500774285963 : ℚ) / 1152921504606846976, (1497625193571649 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1436359688259922849 : ℚ) / 288230376151711744, (5823254559819517603 : ℚ) / 1152921504606846976⟩, ⟨(-376532270210896253 : ℚ) / 1152921504606846976, (-42540329137339371 : ℚ) / 144115188075855872⟩, ⟨(-178266069815509 : ℚ) / 36028797018963968, (2852257117048443 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer191
  offsetRadius := (732653855519 : ℚ) / 288230376151711744
  inputRadius := (8412449749456949725 : ℚ) / 1152921504606846976
theorem tangent191_0_valid : DoubletonTangentSemantic.ResidualValid tangent191_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent191_1 : DoubletonTangent 2 where
  step := step191
  inputBox := ![⟨(269712891179466679 : ℚ) / 576460752303423488, (138562957680537845 : ℚ) / 288230376151711744⟩, ⟨(64953153731090491 : ℚ) / 72057594037927936, (1046640631413833465 : ℚ) / 1152921504606846976⟩, ⟨(464311519572686855 : ℚ) / 1152921504606846976, (233516974102347107 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(118036075132590825 : ℚ) / 288230376151711744, (488080325442254701 : ℚ) / 1152921504606846976⟩, ⟨(560615316556998867 : ℚ) / 576460752303423488, (1129152363060895251 : ℚ) / 1152921504606846976⟩, ⟨(441995703656845151 : ℚ) / 1152921504606846976, (444588013503198861 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer191
  offsetRadius := (732653855519 : ℚ) / 288230376151711744
  inputRadius := (1583758040518185097 : ℚ) / 1152921504606846976
theorem tangent191_1_valid : DoubletonTangentSemantic.ResidualValid tangent191_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state193 : Doubleton 2 := { KAMCoreIIC0.Family.state193 with
  parameters := parameters
  remainderBox := ![⟨(-21409920819 : ℚ) / 1152921504606846976, (21409920901 : ℚ) / 1152921504606846976⟩, ⟨(-10224188219 : ℚ) / 1152921504606846976, (10224188181 : ℚ) / 1152921504606846976⟩, ⟨(-1479174399 : ℚ) / 576460752303423488, (2958348801 : ℚ) / 1152921504606846976⟩] }
def step192 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step192 with
  input := state192
  output := state193 }
theorem step192_valid : step192.Valid := by
  refine ⟨KAMCoreIIC0.Family.step192_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step192_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step192_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step192_accepted : step192.Accepted :=
  ⟨KAMCoreIIC0.Family.step192_accepted.1,step192_valid,KAMCoreIIC0.Family.step192_accepted.2.2⟩
theorem transfer192_valid : DoubletonTangentSemantic.CenterBounds step192
    KAMCoreIIPrecise.transfer192 := KAMCoreIIPrecise.transfer192_valid

def tangent192_0 : DoubletonTangent 2 where
  step := step192
  inputBox := ![⟨(1436359688259922849 : ℚ) / 288230376151711744, (5823254559819517603 : ℚ) / 1152921504606846976⟩, ⟨(-376532270210896253 : ℚ) / 1152921504606846976, (-42540329137339371 : ℚ) / 144115188075855872⟩, ⟨(-178266069815509 : ℚ) / 36028797018963968, (2852257117048443 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(5974349277943570015 : ℚ) / 1152921504606846976, (6057927336455936753 : ℚ) / 1152921504606846976⟩, ⟨(-194949456324190933 : ℚ) / 576460752303423488, (-175743570247254309 : ℚ) / 576460752303423488⟩, ⟨(-5407995887743903 : ℚ) / 1152921504606846976, (5407995887744465 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer192
  offsetRadius := (2903530453127 : ℚ) / 1152921504606846976
  inputRadius := (8405590125034177579 : ℚ) / 1152921504606846976
theorem tangent192_0_valid : DoubletonTangentSemantic.ResidualValid tangent192_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent192_1 : DoubletonTangent 2 where
  step := step192
  inputBox := ![⟨(118036075132590825 : ℚ) / 288230376151711744, (488080325442254701 : ℚ) / 1152921504606846976⟩, ⟨(560615316556998867 : ℚ) / 576460752303423488, (1129152363060895251 : ℚ) / 1152921504606846976⟩, ⟨(441995703656845151 : ℚ) / 1152921504606846976, (444588013503198861 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(12292913762076893 : ℚ) / 36028797018963968, (205266309720328185 : ℚ) / 576460752303423488⟩, ⟨(74796924512270707 : ℚ) / 72057594037927936, (602581130013599073 : ℚ) / 576460752303423488⟩, ⟨(418878312162295433 : ℚ) / 1152921504606846976, (421335728220446101 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer192
  offsetRadius := (2903530453127 : ℚ) / 1152921504606846976
  inputRadius := (787218659542546759 : ℚ) / 576460752303423488
theorem tangent192_1_valid : DoubletonTangentSemantic.ResidualValid tangent192_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state194 : Doubleton 2 := { KAMCoreIIC0.Family.state194 with
  parameters := parameters
  remainderBox := ![⟨(-23048942023 : ℚ) / 1152921504606846976, (11524471055 : ℚ) / 576460752303423488⟩, ⟨(-10750183511 : ℚ) / 1152921504606846976, (10750183471 : ℚ) / 1152921504606846976⟩, ⟨(-735497819 : ℚ) / 288230376151711744, (183874455 : ℚ) / 72057594037927936⟩] }
def step193 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step193 with
  input := state193
  output := state194 }
theorem step193_valid : step193.Valid := by
  refine ⟨KAMCoreIIC0.Family.step193_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step193_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step193_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step193_accepted : step193.Accepted :=
  ⟨KAMCoreIIC0.Family.step193_accepted.1,step193_valid,KAMCoreIIC0.Family.step193_accepted.2.2⟩
theorem transfer193_valid : DoubletonTangentSemantic.CenterBounds step193
    KAMCoreIIPrecise.transfer193 := KAMCoreIIPrecise.transfer193_valid

def tangent193_0 : DoubletonTangent 2 where
  step := step193
  inputBox := ![⟨(5974349277943570015 : ℚ) / 1152921504606846976, (6057927336455936753 : ℚ) / 1152921504606846976⟩, ⟨(-194949456324190933 : ℚ) / 576460752303423488, (-175743570247254309 : ℚ) / 576460752303423488⟩, ⟨(-5407995887743903 : ℚ) / 1152921504606846976, (5407995887744465 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1553763153377872235 : ℚ) / 288230376151711744, (3152446355186370571 : ℚ) / 576460752303423488⟩, ⟨(-401570368790344573 : ℚ) / 1152921504606846976, (-1410973641644823 : ℚ) / 4503599627370496⟩, ⟨(-2688253423461227 : ℚ) / 576460752303423488, (2688253423461507 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer193
  offsetRadius := (1442831935369 : ℚ) / 576460752303423488
  inputRadius := (8411840290188069265 : ℚ) / 1152921504606846976
theorem tangent193_0_valid : DoubletonTangentSemantic.ResidualValid tangent193_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent193_1 : DoubletonTangent 2 where
  step := step193
  inputBox := ![⟨(12292913762076893 : ℚ) / 36028797018963968, (205266309720328185 : ℚ) / 576460752303423488⟩, ⟨(74796924512270707 : ℚ) / 72057594037927936, (602581130013599073 : ℚ) / 576460752303423488⟩, ⟨(418878312162295433 : ℚ) / 1152921504606846976, (421335728220446101 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(151480695913663105 : ℚ) / 576460752303423488, (321452450858105937 : ℚ) / 1152921504606846976⟩, ⟨(1263696599366157419 : ℚ) / 1152921504606846976, (1272541689270995619 : ℚ) / 1152921504606846976⟩, ⟨(416295960087323051 : ℚ) / 1152921504606846976, (418738918301138485 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer193
  offsetRadius := (1442831935369 : ℚ) / 576460752303423488
  inputRadius := (1571557953834170507 : ℚ) / 1152921504606846976
theorem tangent193_1_valid : DoubletonTangentSemantic.ResidualValid tangent193_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state195 : Doubleton 2 := { KAMCoreIIC0.Family.state195 with
  parameters := parameters
  remainderBox := ![⟨(-24806552975 : ℚ) / 1152921504606846976, (12403276535 : ℚ) / 576460752303423488⟩, ⟨(-11191343541 : ℚ) / 1152921504606846976, (2797835875 : ℚ) / 288230376151711744⟩, ⟨(-375292067 : ℚ) / 144115188075855872, (750584135 : ℚ) / 288230376151711744⟩] }
def step194 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step194 with
  input := state194
  output := state195 }
theorem step194_valid : step194.Valid := by
  refine ⟨KAMCoreIIC0.Family.step194_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step194_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step194_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step194_accepted : step194.Accepted :=
  ⟨KAMCoreIIC0.Family.step194_accepted.1,step194_valid,KAMCoreIIC0.Family.step194_accepted.2.2⟩
theorem transfer194_valid : DoubletonTangentSemantic.CenterBounds step194
    KAMCoreIIPrecise.transfer194 := KAMCoreIIPrecise.transfer194_valid

def tangent194_0 : DoubletonTangent 2 where
  step := step194
  inputBox := ![⟨(1553763153377872235 : ℚ) / 288230376151711744, (3152446355186370571 : ℚ) / 576460752303423488⟩, ⟨(-401570368790344573 : ℚ) / 1152921504606846976, (-1410973641644823 : ℚ) / 4503599627370496⟩, ⟨(-2688253423461227 : ℚ) / 576460752303423488, (2688253423461507 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(6465107682347371841 : ℚ) / 1152921504606846976, (3280827924535303649 : ℚ) / 576460752303423488⟩, ⟨(-411026810287890967 : ℚ) / 1152921504606846976, (-369032605194887579 : ℚ) / 1152921504606846976⟩, ⟨(-5485048225536705 : ℚ) / 1152921504606846976, (685631028192163 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer194
  offsetRadius := (2872256775597 : ℚ) / 1152921504606846976
  inputRadius := (8431700577410294229 : ℚ) / 1152921504606846976
theorem tangent194_0_valid : DoubletonTangentSemantic.ResidualValid tangent194_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent194_1 : DoubletonTangent 2 where
  step := step194
  inputBox := ![⟨(151480695913663105 : ℚ) / 576460752303423488, (321452450858105937 : ℚ) / 1152921504606846976⟩, ⟨(1263696599366157419 : ℚ) / 1152921504606846976, (1272541689270995619 : ℚ) / 1152921504606846976⟩, ⟨(416295960087323051 : ℚ) / 1152921504606846976, (418738918301138485 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(100730308389488773 : ℚ) / 576460752303423488, (221380364208098367 : ℚ) / 1152921504606846976⟩, ⟨(329999505370899961 : ℚ) / 288230376151711744, (664603310438041789 : ℚ) / 576460752303423488⟩, ⟨(424551888910472243 : ℚ) / 1152921504606846976, (106761002905363239 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer194
  offsetRadius := (2872256775597 : ℚ) / 1152921504606846976
  inputRadius := (393856070604978709 : ℚ) / 288230376151711744
theorem tangent194_1_valid : DoubletonTangentSemantic.ResidualValid tangent194_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state196 : Doubleton 2 := { KAMCoreIIC0.Family.state196 with
  parameters := parameters
  remainderBox := ![⟨(-13329972537 : ℚ) / 576460752303423488, (3332493147 : ℚ) / 144115188075855872⟩, ⟨(-11532374005 : ℚ) / 1152921504606846976, (11532373963 : ℚ) / 1152921504606846976⟩, ⟨(-1526911193 : ℚ) / 576460752303423488, (3053822389 : ℚ) / 1152921504606846976⟩] }
def step195 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step195 with
  input := state195
  output := state196 }
theorem step195_valid : step195.Valid := by
  refine ⟨KAMCoreIIC0.Family.step195_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step195_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step195_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step195_accepted : step195.Accepted :=
  ⟨KAMCoreIIC0.Family.step195_accepted.1,step195_valid,KAMCoreIIC0.Family.step195_accepted.2.2⟩
theorem transfer195_valid : DoubletonTangentSemantic.CenterBounds step195
    KAMCoreIIPrecise.transfer195 := KAMCoreIIPrecise.transfer195_valid

def tangent195_0 : DoubletonTangent 2 where
  step := step195
  inputBox := ![⟨(6465107682347371841 : ℚ) / 1152921504606846976, (3280827924535303649 : ℚ) / 576460752303423488⟩, ⟨(-411026810287890967 : ℚ) / 1152921504606846976, (-369032605194887579 : ℚ) / 1152921504606846976⟩, ⟨(-5485048225536705 : ℚ) / 1152921504606846976, (685631028192163 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(420086857609584487 : ℚ) / 72057594037927936, (3412502529031688181 : ℚ) / 576460752303423488⟩, ⟨(-417806516992569327 : ℚ) / 1152921504606846976, (-187276268646464375 : ℚ) / 576460752303423488⟩, ⟨(-2788628519603121 : ℚ) / 576460752303423488, (2788628519603441 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer195
  offsetRadius := (1431781694821 : ℚ) / 576460752303423488
  inputRadius := (8465047983446060867 : ℚ) / 1152921504606846976
theorem tangent195_0_valid : DoubletonTangentSemantic.ResidualValid tangent195_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent195_1 : DoubletonTangent 2 where
  step := step195
  inputBox := ![⟨(100730308389488773 : ℚ) / 576460752303423488, (221380364208098367 : ℚ) / 1152921504606846976⟩, ⟨(329999505370899961 : ℚ) / 288230376151711744, (664603310438041789 : ℚ) / 576460752303423488⟩, ⟨(424551888910472243 : ℚ) / 1152921504606846976, (106761002905363239 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(90250475679037599 : ℚ) / 1152921504606846976, (111677398823308035 : ℚ) / 1152921504606846976⟩, ⟨(340946571533818631 : ℚ) / 288230376151711744, (1373275690893953587 : ℚ) / 1152921504606846976⟩, ⟨(431535756328085523 : ℚ) / 1152921504606846976, (434069616792476303 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer195
  offsetRadius := (1431781694821 : ℚ) / 576460752303423488
  inputRadius := (396557804599080161 : ℚ) / 288230376151711744
theorem tangent195_1_valid : DoubletonTangentSemantic.ResidualValid tangent195_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state197 : Doubleton 2 := { KAMCoreIIC0.Family.state197 with
  parameters := parameters
  remainderBox := ![⟨(-28577093797 : ℚ) / 1152921504606846976, (28577093905 : ℚ) / 1152921504606846976⟩, ⟨(-11761263171 : ℚ) / 1152921504606846976, (5880631565 : ℚ) / 576460752303423488⟩, ⟨(-3096520911 : ℚ) / 1152921504606846976, (1548260457 : ℚ) / 576460752303423488⟩] }
def step196 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step196 with
  input := state196
  output := state197 }
theorem step196_valid : step196.Valid := by
  refine ⟨KAMCoreIIC0.Family.step196_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step196_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step196_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step196_accepted : step196.Accepted :=
  ⟨KAMCoreIIC0.Family.step196_accepted.1,step196_valid,KAMCoreIIC0.Family.step196_accepted.2.2⟩
theorem transfer196_valid : DoubletonTangentSemantic.CenterBounds step196
    KAMCoreIIPrecise.transfer196 := KAMCoreIIPrecise.transfer196_valid

def tangent196_0 : DoubletonTangent 2 where
  step := step196
  inputBox := ![⟨(420086857609584487 : ℚ) / 72057594037927936, (3412502529031688181 : ℚ) / 576460752303423488⟩, ⟨(-417806516992569327 : ℚ) / 1152921504606846976, (-187276268646464375 : ℚ) / 576460752303423488⟩, ⟨(-2788628519603121 : ℚ) / 576460752303423488, (2788628519603441 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(6980071512194703725 : ℚ) / 1152921504606846976, (7090991206442487975 : ℚ) / 1152921504606846976⟩, ⟨(-210776358296125633 : ℚ) / 576460752303423488, (-188728607322483893 : ℚ) / 576460752303423488⟩, ⟨(-5653276616316971 : ℚ) / 1152921504606846976, (5653276616317663 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer196
  offsetRadius := (1439435558523 : ℚ) / 576460752303423488
  inputRadius := (4255851196455084577 : ℚ) / 576460752303423488
theorem tangent196_0_valid : DoubletonTangentSemantic.ResidualValid tangent196_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent196_1 : DoubletonTangent 2 where
  step := step196
  inputBox := ![⟨(90250475679037599 : ℚ) / 1152921504606846976, (111677398823308035 : ℚ) / 1152921504606846976⟩, ⟨(340946571533818631 : ℚ) / 288230376151711744, (1373275690893953587 : ℚ) / 1152921504606846976⟩, ⟨(431535756328085523 : ℚ) / 1152921504606846976, (434069616792476303 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(-7100838784099241 : ℚ) / 288230376151711744, (-2708447674797759 : ℚ) / 576460752303423488⟩, ⟨(1393585275121663031 : ℚ) / 1152921504606846976, (701631430239049247 : ℚ) / 576460752303423488⟩, ⟨(437258500966881753 : ℚ) / 1152921504606846976, (109956685005365885 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer196
  offsetRadius := (1439435558523 : ℚ) / 576460752303423488
  inputRadius := (1604600360183588617 : ℚ) / 1152921504606846976
theorem tangent196_1_valid : DoubletonTangentSemantic.ResidualValid tangent196_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state198 : Doubleton 2 := { KAMCoreIIC0.Family.state198 with
  parameters := parameters
  remainderBox := ![⟨(-30517096899 : ℚ) / 1152921504606846976, (7629274253 : ℚ) / 288230376151711744⟩, ⟨(-5935330805 : ℚ) / 576460752303423488, (5935330785 : ℚ) / 576460752303423488⟩, ⟨(-3129120213 : ℚ) / 1152921504606846976, (391140027 : ℚ) / 144115188075855872⟩] }
def step197 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step197 with
  input := state197
  output := state198 }
theorem step197_valid : step197.Valid := by
  refine ⟨KAMCoreIIC0.Family.step197_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step197_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step197_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step197_accepted : step197.Accepted :=
  ⟨KAMCoreIIC0.Family.step197_accepted.1,step197_valid,KAMCoreIIC0.Family.step197_accepted.2.2⟩
theorem transfer197_valid : DoubletonTangentSemantic.CenterBounds step197
    KAMCoreIIPrecise.transfer197 := KAMCoreIIPrecise.transfer197_valid

def tangent197_0 : DoubletonTangent 2 where
  step := step197
  inputBox := ![⟨(6980071512194703725 : ℚ) / 1152921504606846976, (7090991206442487975 : ℚ) / 1152921504606846976⟩, ⟨(-210776358296125633 : ℚ) / 576460752303423488, (-188728607322483893 : ℚ) / 576460752303423488⟩, ⟨(-5653276616316971 : ℚ) / 1152921504606846976, (5653276616317663 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(7236660105210859047 : ℚ) / 1152921504606846976, (3677482916854760243 : ℚ) / 576460752303423488⟩, ⟨(-26378330701379471 : ℚ) / 72057594037927936, (-377561638494676145 : ℚ) / 1152921504606846976⟩, ⟨(-5710687066359995 : ℚ) / 1152921504606846976, (2855343533180357 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer197
  offsetRadius := (2907546040921 : ℚ) / 1152921504606846976
  inputRadius := (8569744169279420105 : ℚ) / 1152921504606846976
theorem tangent197_0_valid : DoubletonTangentSemantic.ResidualValid tangent197_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent197_1 : DoubletonTangent 2 where
  step := step197
  inputBox := ![⟨(-7100838784099241 : ℚ) / 288230376151711744, (-2708447674797759 : ℚ) / 576460752303423488⟩, ⟨(1393585275121663031 : ℚ) / 1152921504606846976, (701631430239049247 : ℚ) / 576460752303423488⟩, ⟨(437258500966881753 : ℚ) / 1152921504606846976, (109956685005365885 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(-37844740580674647 : ℚ) / 288230376151711744, (-7925877682177095 : ℚ) / 72057594037927936⟩, ⟨(1408505311644118323 : ℚ) / 1152921504606846976, (354568117011474259 : ℚ) / 288230376151711744⟩, ⟨(220766768378626019 : ℚ) / 576460752303423488, (444127699112494845 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer197
  offsetRadius := (2907546040921 : ℚ) / 1152921504606846976
  inputRadius := (1629648705495258407 : ℚ) / 1152921504606846976
theorem tangent197_1_valid : DoubletonTangentSemantic.ResidualValid tangent197_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state199 : Doubleton 2 := { KAMCoreIIC0.Family.state199 with
  parameters := parameters
  remainderBox := ![⟨(-30852885211 : ℚ) / 1152921504606846976, (7713221331 : ℚ) / 288230376151711744⟩, ⟨(-11877002151 : ℚ) / 1152921504606846976, (11877002113 : ℚ) / 1152921504606846976⟩, ⟨(-3133269609 : ℚ) / 1152921504606846976, (783317403 : ℚ) / 288230376151711744⟩] }
def step198 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step198 with
  input := state198
  output := state199 }
theorem step198_valid : step198.Valid := by
  refine ⟨KAMCoreIIC0.Family.step198_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step198_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step198_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step198_accepted : step198.Accepted :=
  ⟨KAMCoreIIC0.Family.step198_accepted.1,step198_valid,KAMCoreIIC0.Family.step198_accepted.2.2⟩
theorem transfer198_valid : DoubletonTangentSemantic.CenterBounds step198
    KAMCoreIIPrecise.transfer198 := KAMCoreIIPrecise.transfer198_valid

def tangent198_0 : DoubletonTangent 2 where
  step := step198
  inputBox := ![⟨(7236660105210859047 : ℚ) / 1152921504606846976, (3677482916854760243 : ℚ) / 576460752303423488⟩, ⟨(-26378330701379471 : ℚ) / 72057594037927936, (-377561638494676145 : ℚ) / 1152921504606846976⟩, ⟨(-5710687066359995 : ℚ) / 1152921504606846976, (2855343533180357 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3640341887552913653 : ℚ) / 576460752303423488, (7400268461109694331 : ℚ) / 1152921504606846976⟩, ⟨(-421803256044353523 : ℚ) / 1152921504606846976, (-94322253658968875 : ℚ) / 288230376151711744⟩, ⟨(-5718385095505029 : ℚ) / 1152921504606846976, (5718385095505755 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer198
  offsetRadius := (2937890988047 : ℚ) / 1152921504606846976
  inputRadius := (1079521119008483739 : ℚ) / 144115188075855872
theorem tangent198_0_valid : DoubletonTangentSemantic.ResidualValid tangent198_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent198_1 : DoubletonTangent 2 where
  step := step198
  inputBox := ![⟨(-37844740580674647 : ℚ) / 288230376151711744, (-7925877682177095 : ℚ) / 72057594037927936⟩, ⟨(1408505311644118323 : ℚ) / 1152921504606846976, (354568117011474259 : ℚ) / 288230376151711744⟩, ⟨(220766768378626019 : ℚ) / 576460752303423488, (444127699112494845 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(-172921747526142585 : ℚ) / 1152921504606846976, (-148083373955949717 : ℚ) / 1152921504606846976⟩, ⟨(1409557659977344017 : ℚ) / 1152921504606846976, (1419330146078729251 : ℚ) / 1152921504606846976⟩, ⟨(442104062631924767 : ℚ) / 1152921504606846976, (222350849853500041 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer198
  offsetRadius := (2937890988047 : ℚ) / 1152921504606846976
  inputRadius := (414998831961398565 : ℚ) / 288230376151711744
theorem tangent198_1_valid : DoubletonTangentSemantic.ResidualValid tangent198_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
