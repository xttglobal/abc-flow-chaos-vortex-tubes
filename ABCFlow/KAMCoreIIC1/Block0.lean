/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIC0.Family.Block1
import ABCFlow.DoubletonTangent
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIC1

def transfer0 : Fin 3 → JetChecker.Box := ![![⟨(17986835048945643 : ℚ) / 18014398509481984, (17986856197016433 : ℚ) / 18014398509481984⟩, ⟨(-662315406798983 : ℚ) / 18014398509481984, (-662294258728193 : ℚ) / 18014398509481984⟩, ⟨(2183354583457647 : ℚ) / 72057594037927936, (2183439175740807 : ℚ) / 72057594037927936⟩], ![⟨(-40722993927 : ℚ) / 72057594037927936, (20365105391 : ℚ) / 36028797018963968⟩, ⟨(72098369849110519 : ℚ) / 72057594037927936, (72098451302315227 : ℚ) / 72057594037927936⟩, ⟨(-1268254503842057 : ℚ) / 18014398509481984, (-5072936562163519 : ℚ) / 72057594037927936⟩], ![⟨(-10466437697 : ℚ) / 18014398509481984, (20933792693 : ℚ) / 36028797018963968⟩, ⟨(-41868035775 : ℚ) / 72057594037927936, (41865300399 : ℚ) / 72057594037927936⟩, ⟨(71839995895553357 : ℚ) / 72057594037927936, (71840079628889531 : ℚ) / 72057594037927936⟩]]
def offsetRadius0 : ℚ := (53792862701699361424117883 : ℚ) / 900719925474099200000000000000000000
theorem transfer0_valid (i j : Fin 3) :
    (rationalRowBox (ABCFlow.KAMCoreIIC0.Family.step0.inverse i)
      (ABCFlow.KAMCoreIIC0.Family.step0.derivativeBox (Fin.natAdd 2 j))).Included (transfer0 i j) := by
  fin_cases i <;> fin_cases j <;> decide +kernel
theorem offsetRadius0_valid : 0 ≤ offsetRadius0 ∧
    RationalTransportBounds.boxSquaredMagnitude ABCFlow.KAMCoreIIC0.Family.step0.affine.inputOffset ≤ offsetRadius0^2 := by
  decide +kernel

def tangent0_0 : DoubletonTangent 2 where
  step := ABCFlow.KAMCoreIIC0.Family.step0
  inputBox := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(-1 : ℚ) / 1, (-1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩]
  outputBox := ![⟨(74596517229982227 : ℚ) / 72057594037927936, (74596686415974781 : ℚ) / 72057594037927936⟩, ⟨(-2253077875812369 : ℚ) / 2251799813685248, (-72098329118213083 : ℚ) / 72057594037927936⟩, ⟨(-83731757063 : ℚ) / 72057594037927936, (83736327037 : ℚ) / 72057594037927936⟩]
  transfer := transfer0
  offsetRadius := offsetRadius0
  inputRadius := (2 : ℚ) / 1
theorem tangent0_0_valid : tangent0_0.Valid := by
  exact ⟨offsetRadius0_valid.1,offsetRadius0_valid.2,
    by decide +kernel,by decide +kernel,transfer0_valid,by intro i; fin_cases i <;> decide +kernel⟩

def tangent0_1 : DoubletonTangent 2 where
  step := ABCFlow.KAMCoreIIC0.Family.step0
  inputBox := ![⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩]
  outputBox := ![⟨(37065347389263551 : ℚ) / 36028797018963968, (9266357995564957 : ℚ) / 9007199254740992⟩, ⟨(-5073058739048809 : ℚ) / 72057594037927936, (-5072895831266083 : ℚ) / 72057594037927936⟩, ⟨(71839954029096693 : ℚ) / 72057594037927936, (71840121497180793 : ℚ) / 72057594037927936⟩]
  transfer := transfer0
  offsetRadius := offsetRadius0
  inputRadius := (2 : ℚ) / 1
theorem tangent0_1_valid : tangent0_1.Valid := by
  exact ⟨offsetRadius0_valid.1,offsetRadius0_valid.2,
    by decide +kernel,by decide +kernel,transfer0_valid,by intro i; fin_cases i <;> decide +kernel⟩

def transfer1 : Fin 3 → JetChecker.Box := ![![⟨(71701704229859721 : ℚ) / 72057594037927936, (35850897035625317 : ℚ) / 36028797018963968⟩, ⟨(-2777525634738721 : ℚ) / 72057594037927936, (-2777435793347807 : ℚ) / 72057594037927936⟩, ⟨(794065843377619 : ℚ) / 36028797018963968, (198527691018269 : ℚ) / 9007199254740992⟩], ![⟨(-41851924859 : ℚ) / 72057594037927936, (41838509471 : ℚ) / 72057594037927936⟩, ⟨(72159959495873711 : ℚ) / 72057594037927936, (72160043186308041 : ℚ) / 72057594037927936⟩, ⟨(-4394609489105855 : ℚ) / 72057594037927936, (-4394525798671525 : ℚ) / 72057594037927936⟩], ![⟨(-43795205151 : ℚ) / 72057594037927936, (43812876099 : ℚ) / 72057594037927936⟩, ⟨(-2738903217 : ℚ) / 4503599627370496, (21892814889 : ℚ) / 36028797018963968⟩, ⟨(17875395655902309 : ℚ) / 18014398509481984, (35750835115845243 : ℚ) / 36028797018963968⟩]]
def offsetRadius1 : ℚ := (82336818926011940024758161 : ℚ) / 1329227995784915872903807060280344576
theorem transfer1_valid (i j : Fin 3) :
    (rationalRowBox (ABCFlow.KAMCoreIIC0.Family.step1.inverse i)
      (ABCFlow.KAMCoreIIC0.Family.step1.derivativeBox (Fin.natAdd 2 j))).Included (transfer1 i j) := by
  fin_cases i <;> fin_cases j <;> decide +kernel
theorem offsetRadius1_valid : 0 ≤ offsetRadius1 ∧
    RationalTransportBounds.boxSquaredMagnitude ABCFlow.KAMCoreIIC0.Family.step1.affine.inputOffset ≤ offsetRadius1^2 := by
  decide +kernel

def tangent1_0 : DoubletonTangent 2 where
  step := ABCFlow.KAMCoreIIC0.Family.step1
  inputBox := ![⟨(74596517229982227 : ℚ) / 72057594037927936, (74596686415974781 : ℚ) / 72057594037927936⟩, ⟨(-2253077875812369 : ℚ) / 2251799813685248, (-72098329118213083 : ℚ) / 72057594037927936⟩, ⟨(-83731757063 : ℚ) / 72057594037927936, (83736327037 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(38503545920298035 : ℚ) / 36028797018963968, (38503726531271829 : ℚ) / 36028797018963968⟩, ⟨(-36100523878052521 : ℚ) / 36028797018963968, (-72200704024532235 : ℚ) / 72057594037927936⟩, ⟨(-43058867915 : ℚ) / 18014398509481984, (43073785647 : ℚ) / 18014398509481984⟩]
  transfer := transfer1
  offsetRadius := offsetRadius1
  inputRadius := (21880344091608036020448010611608463 : ℚ) / 10384593717069655257060992658440192
theorem tangent1_0_valid : tangent1_0.Valid := by
  exact ⟨offsetRadius1_valid.1,offsetRadius1_valid.2,
    by decide +kernel,by decide +kernel,transfer1_valid,by intro i; fin_cases i <;> decide +kernel⟩

def tangent1_1 : DoubletonTangent 2 where
  step := ABCFlow.KAMCoreIIC0.Family.step1
  inputBox := ![⟨(37065347389263551 : ℚ) / 36028797018963968, (9266357995564957 : ℚ) / 9007199254740992⟩, ⟨(-5073058739048809 : ℚ) / 72057594037927936, (-5072895831266083 : ℚ) / 72057594037927936⟩, ⟨(71839954029096693 : ℚ) / 72057594037927936, (71840121497180793 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(75543434023993577 : ℚ) / 72057594037927936, (9442975083482751 : ℚ) / 9007199254740992⟩, ⟨(-2365415224456859 : ℚ) / 18014398509481984, (-4730656057771765 : ℚ) / 36028797018963968⟩, ⟨(4455348364482973 : ℚ) / 4503599627370496, (71285923649482597 : ℚ) / 72057594037927936⟩]
  transfer := transfer1
  offsetRadius := offsetRadius1
  inputRadius := (21415792471377846597675406735379079 : ℚ) / 10384593717069655257060992658440192
theorem tangent1_1_valid : tangent1_1.Valid := by
  exact ⟨offsetRadius1_valid.1,offsetRadius1_valid.2,
    by decide +kernel,by decide +kernel,transfer1_valid,by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIC1
