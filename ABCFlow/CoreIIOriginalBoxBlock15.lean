/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock14
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state151 : Doubleton 2 := { KAMCoreIIC0.Family.state151 with
  parameters := parameters
  remainderBox := ![⟨(-6450044223 : ℚ) / 576460752303423488, (12900088343 : ℚ) / 1152921504606846976⟩, ⟨(-483733405 : ℚ) / 72057594037927936, (3869867187 : ℚ) / 576460752303423488⟩, ⟨(-578796055 : ℚ) / 1152921504606846976, (289398027 : ℚ) / 576460752303423488⟩] }
def step150 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step150 with
  input := state150
  output := state151 }
theorem step150_valid : step150.Valid := by
  refine ⟨KAMCoreIIC0.Family.step150_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step150_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step150_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step150_accepted : step150.Accepted :=
  ⟨KAMCoreIIC0.Family.step150_accepted.1,step150_valid,KAMCoreIIC0.Family.step150_accepted.2.2⟩
theorem transfer150_valid : DoubletonTangentSemantic.CenterBounds step150
    KAMCoreIIPrecise.transfer150 := KAMCoreIIPrecise.transfer150_valid

def tangent150_0 : DoubletonTangent 2 where
  step := step150
  inputBox := ![⟨(9955943577358817031 : ℚ) / 1152921504606846976, (10006692100873355613 : ℚ) / 1152921504606846976⟩, ⟨(-1158900691042771861 : ℚ) / 1152921504606846976, (-563855618519173269 : ℚ) / 576460752303423488⟩, ⟨(-1074420571526963 : ℚ) / 1152921504606846976, (1074420571527127 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(9558537189735132521 : ℚ) / 1152921504606846976, (2402249005000168561 : ℚ) / 288230376151711744⟩, ⟨(-146467303703025477 : ℚ) / 144115188075855872, (-1140134628076267159 : ℚ) / 1152921504606846976⟩, ⟨(-1086529054842849 : ℚ) / 1152921504606846976, (271632263710751 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer150
  offsetRadius := (5293259218199 : ℚ) / 1152921504606846976
  inputRadius := (12451593571349741369 : ℚ) / 1152921504606846976
theorem tangent150_0_valid : DoubletonTangentSemantic.ResidualValid tangent150_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent150_1 : DoubletonTangent 2 where
  step := step150
  inputBox := ![⟨(444262853116231571 : ℚ) / 144115188075855872, (3564204649437792547 : ℚ) / 1152921504606846976⟩, ⟨(19961258721150827 : ℚ) / 72057594037927936, (325478870176265473 : ℚ) / 1152921504606846976⟩, ⟨(88253878985332501 : ℚ) / 1152921504606846976, (22183311653431395 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1681090583144216385 : ℚ) / 576460752303423488, (3372221112590426879 : ℚ) / 1152921504606846976⟩, ⟨(162674442680639163 : ℚ) / 576460752303423488, (331531927324985325 : ℚ) / 1152921504606846976⟩, ⟨(44404819684423153 : ℚ) / 576460752303423488, (89295820086282949 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer150
  offsetRadius := (5293259218199 : ℚ) / 1152921504606846976
  inputRadius := (2214396015573878291 : ℚ) / 576460752303423488
theorem tangent150_1_valid : DoubletonTangentSemantic.ResidualValid tangent150_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state152 : Doubleton 2 := { KAMCoreIIC0.Family.state152 with
  parameters := parameters
  remainderBox := ![⟨(-12815503197 : ℚ) / 1152921504606846976, (3203875777 : ℚ) / 288230376151711744⟩, ⟨(-7807333129 : ℚ) / 1152921504606846976, (7807333023 : ℚ) / 1152921504606846976⟩, ⟨(-589208283 : ℚ) / 1152921504606846976, (589208283 : ℚ) / 1152921504606846976⟩] }
def step151 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step151 with
  input := state151
  output := state152 }
theorem step151_valid : step151.Valid := by
  refine ⟨KAMCoreIIC0.Family.step151_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step151_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step151_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step151_accepted : step151.Accepted :=
  ⟨KAMCoreIIC0.Family.step151_accepted.1,step151_valid,KAMCoreIIC0.Family.step151_accepted.2.2⟩
theorem transfer151_valid : DoubletonTangentSemantic.CenterBounds step151
    KAMCoreIIPrecise.transfer151 := KAMCoreIIPrecise.transfer151_valid

def tangent151_0 : DoubletonTangent 2 where
  step := step151
  inputBox := ![⟨(9558537189735132521 : ℚ) / 1152921504606846976, (2402249005000168561 : ℚ) / 288230376151711744⟩, ⟨(-146467303703025477 : ℚ) / 144115188075855872, (-1140134628076267159 : ℚ) / 1152921504606846976⟩, ⟨(-1086529054842849 : ℚ) / 1152921504606846976, (271632263710751 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(4583731673420116359 : ℚ) / 576460752303423488, (4608837343867420831 : ℚ) / 576460752303423488⟩, ⟨(-589411213040716143 : ℚ) / 576460752303423488, (-143369230869923749 : ℚ) / 144115188075855872⟩, ⟨(-1103958640303547 : ℚ) / 1152921504606846976, (1103958640303697 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer151
  offsetRadius := (2559591360577 : ℚ) / 576460752303423488
  inputRadius := (6045806953367825931 : ℚ) / 576460752303423488
theorem tangent151_0_valid : DoubletonTangentSemantic.ResidualValid tangent151_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent151_1 : DoubletonTangent 2 where
  step := step151
  inputBox := ![⟨(1681090583144216385 : ℚ) / 576460752303423488, (3372221112590426879 : ℚ) / 1152921504606846976⟩, ⟨(162674442680639163 : ℚ) / 576460752303423488, (331531927324985325 : ℚ) / 1152921504606846976⟩, ⟨(44404819684423153 : ℚ) / 576460752303423488, (89295820086282949 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3172119217795192259 : ℚ) / 1152921504606846976, (1591052878737015317 : ℚ) / 576460752303423488⟩, ⟨(164976746847685407 : ℚ) / 576460752303423488, (336191688639691487 : ℚ) / 1152921504606846976⟩, ⟨(11228302226200853 : ℚ) / 144115188075855872, (90321657199500403 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer151
  offsetRadius := (2559591360577 : ℚ) / 576460752303423488
  inputRadius := (4237929926520153079 : ℚ) / 1152921504606846976
theorem tangent151_1_valid : DoubletonTangentSemantic.ResidualValid tangent151_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state153 : Doubleton 2 := { KAMCoreIIC0.Family.state153 with
  parameters := parameters
  remainderBox := ![⟨(-12739620967 : ℚ) / 1152921504606846976, (6369810445 : ℚ) / 576460752303423488⟩, ⟨(-1958469297 : ℚ) / 288230376151711744, (7833877081 : ℚ) / 1152921504606846976⟩, ⟨(-602571893 : ℚ) / 1152921504606846976, (150642973 : ℚ) / 288230376151711744⟩] }
def step152 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step152 with
  input := state152
  output := state153 }
theorem step152_valid : step152.Valid := by
  refine ⟨KAMCoreIIC0.Family.step152_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step152_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step152_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step152_accepted : step152.Accepted :=
  ⟨KAMCoreIIC0.Family.step152_accepted.1,step152_valid,KAMCoreIIC0.Family.step152_accepted.2.2⟩
theorem transfer152_valid : DoubletonTangentSemantic.CenterBounds step152
    KAMCoreIIPrecise.transfer152 := KAMCoreIIPrecise.transfer152_valid

def tangent152_0 : DoubletonTangent 2 where
  step := step152
  inputBox := ![⟨(4583731673420116359 : ℚ) / 576460752303423488, (4608837343867420831 : ℚ) / 576460752303423488⟩, ⟨(-589411213040716143 : ℚ) / 576460752303423488, (-143369230869923749 : ℚ) / 144115188075855872⟩, ⟨(-1103958640303547 : ℚ) / 1152921504606846976, (1103958640303697 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(8786323235680956485 : ℚ) / 1152921504606846976, (8836319417437899395 : ℚ) / 1152921504606846976⟩, ⟨(-294888093338015751 : ℚ) / 288230376151711744, (-573793536574612319 : ℚ) / 576460752303423488⟩, ⟨(-563507401416119 : ℚ) / 576460752303423488, (563507401416187 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer152
  offsetRadius := (2476479348025 : ℚ) / 576460752303423488
  inputRadius := (5875608741757861967 : ℚ) / 576460752303423488
theorem tangent152_0_valid : DoubletonTangentSemantic.ResidualValid tangent152_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent152_1 : DoubletonTangent 2 where
  step := step152
  inputBox := ![⟨(3172119217795192259 : ℚ) / 1152921504606846976, (1591052878737015317 : ℚ) / 576460752303423488⟩, ⟨(164976746847685407 : ℚ) / 576460752303423488, (336191688639691487 : ℚ) / 1152921504606846976⟩, ⟨(11228302226200853 : ℚ) / 144115188075855872, (90321657199500403 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2986019089471567793 : ℚ) / 1152921504606846976, (2995958859950606553 : ℚ) / 1152921504606846976⟩, ⟨(10404093250517079 : ℚ) / 36028797018963968, (169595746738874991 : ℚ) / 576460752303423488⟩, ⟨(22830824671825713 : ℚ) / 288230376151711744, (45914999731474019 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer152
  offsetRadius := (2476479348025 : ℚ) / 576460752303423488
  inputRadius := (4051946164361111929 : ℚ) / 1152921504606846976
theorem tangent152_1_valid : DoubletonTangentSemantic.ResidualValid tangent152_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state154 : Doubleton 2 := { KAMCoreIIC0.Family.state154 with
  parameters := parameters
  remainderBox := ![⟨(-6334530123 : ℚ) / 576460752303423488, (3167265045 : ℚ) / 288230376151711744⟩, ⟨(-1953974613 : ℚ) / 288230376151711744, (3907949173 : ℚ) / 576460752303423488⟩, ⟨(-619070525 : ℚ) / 1152921504606846976, (154767631 : ℚ) / 288230376151711744⟩] }
def step153 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step153 with
  input := state153
  output := state154 }
theorem step153_valid : step153.Valid := by
  refine ⟨KAMCoreIIC0.Family.step153_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step153_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step153_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step153_accepted : step153.Accepted :=
  ⟨KAMCoreIIC0.Family.step153_accepted.1,step153_valid,KAMCoreIIC0.Family.step153_accepted.2.2⟩
theorem transfer153_valid : DoubletonTangentSemantic.CenterBounds step153
    KAMCoreIIPrecise.transfer153 := KAMCoreIIPrecise.transfer153_valid

def tangent153_0 : DoubletonTangent 2 where
  step := step153
  inputBox := ![⟨(8786323235680956485 : ℚ) / 1152921504606846976, (8836319417437899395 : ℚ) / 1152921504606846976⟩, ⟨(-294888093338015751 : ℚ) / 288230376151711744, (-573793536574612319 : ℚ) / 576460752303423488⟩, ⟨(-563507401416119 : ℚ) / 576460752303423488, (563507401416187 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(8417712326767028579 : ℚ) / 1152921504606846976, (1058438870619185821 : ℚ) / 144115188075855872⟩, ⟨(-1173509771904269569 : ℚ) / 1152921504606846976, (-1141629481227906089 : ℚ) / 1152921504606846976⟩, ⟨(-1155949607521319 : ℚ) / 1152921504606846976, (577974803760725 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer153
  offsetRadius := (150243202613 : ℚ) / 36028797018963968
  inputRadius := (2859006034008052311 : ℚ) / 288230376151711744
theorem tangent153_0_valid : DoubletonTangentSemantic.ResidualValid tangent153_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent153_1 : DoubletonTangent 2 where
  step := step153
  inputBox := ![⟨(2986019089471567793 : ℚ) / 1152921504606846976, (2995958859950606553 : ℚ) / 1152921504606846976⟩, ⟨(10404093250517079 : ℚ) / 36028797018963968, (169595746738874991 : ℚ) / 576460752303423488⟩, ⟨(22830824671825713 : ℚ) / 288230376151711744, (45914999731474019 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2805618995228939853 : ℚ) / 1152921504606846976, (1407757913516540019 : ℚ) / 576460752303423488⟩, ⟨(167036227361678151 : ℚ) / 576460752303423488, (170159838600315981 : ℚ) / 576460752303423488⟩, ⟨(93313968271642115 : ℚ) / 1152921504606846976, (93834668728391153 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer153
  offsetRadius := (150243202613 : ℚ) / 36028797018963968
  inputRadius := (1936556540028941013 : ℚ) / 576460752303423488
theorem tangent153_1_valid : DoubletonTangentSemantic.ResidualValid tangent153_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state155 : Doubleton 2 := { KAMCoreIIC0.Family.state155 with
  parameters := parameters
  remainderBox := ![⟨(-6299804063 : ℚ) / 576460752303423488, (6299804035 : ℚ) / 576460752303423488⟩, ⟨(-7751558057 : ℚ) / 1152921504606846976, (7751557951 : ℚ) / 1152921504606846976⟩, ⟨(-638795073 : ℚ) / 1152921504606846976, (9981173 : ℚ) / 18014398509481984⟩] }
def step154 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step154 with
  input := state154
  output := state155 }
theorem step154_valid : step154.Valid := by
  refine ⟨KAMCoreIIC0.Family.step154_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step154_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step154_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step154_accepted : step154.Accepted :=
  ⟨KAMCoreIIC0.Family.step154_accepted.1,step154_valid,KAMCoreIIC0.Family.step154_accepted.2.2⟩
theorem transfer154_valid : DoubletonTangentSemantic.CenterBounds step154
    KAMCoreIIPrecise.transfer154 := KAMCoreIIPrecise.transfer154_valid

def tangent154_0 : DoubletonTangent 2 where
  step := step154
  inputBox := ![⟨(8417712326767028579 : ℚ) / 1152921504606846976, (1058438870619185821 : ℚ) / 144115188075855872⟩, ⟨(-1173509771904269569 : ℚ) / 1152921504606846976, (-1141629481227906089 : ℚ) / 1152921504606846976⟩, ⟨(-1155949607521319 : ℚ) / 1152921504606846976, (577974803760725 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(4031680463912654351 : ℚ) / 576460752303423488, (507060116987349379 : ℚ) / 72057594037927936⟩, ⟨(-1160502808181505939 : ℚ) / 1152921504606846976, (-1128896664000288949 : ℚ) / 1152921504606846976⟩, ⟨(-595486015508905 : ℚ) / 576460752303423488, (1190972031017947 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer154
  offsetRadius := (4669489830181 : ℚ) / 1152921504606846976
  inputRadius := (2786897916483083691 : ℚ) / 288230376151711744
theorem tangent154_0_valid : DoubletonTangentSemantic.ResidualValid tangent154_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent154_1 : DoubletonTangent 2 where
  step := step154
  inputBox := ![⟨(2805618995228939853 : ℚ) / 1152921504606846976, (1407757913516540019 : ℚ) / 576460752303423488⟩, ⟨(167036227361678151 : ℚ) / 576460752303423488, (170159838600315981 : ℚ) / 576460752303423488⟩, ⟨(93313968271642115 : ℚ) / 1152921504606846976, (93834668728391153 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2632313992971866419 : ℚ) / 1152921504606846976, (2642168295943506157 : ℚ) / 1152921504606846976⟩, ⟨(83309916533304053 : ℚ) / 288230376151711744, (84859116649332495 : ℚ) / 288230376151711744⟩, ⟨(95809959321006261 : ℚ) / 1152921504606846976, (6021706865622257 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer154
  offsetRadius := (4669489830181 : ℚ) / 1152921504606846976
  inputRadius := (3703177867753820805 : ℚ) / 1152921504606846976
theorem tangent154_1_valid : DoubletonTangentSemantic.ResidualValid tangent154_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state156 : Doubleton 2 := { KAMCoreIIC0.Family.state156 with
  parameters := parameters
  remainderBox := ![⟨(-782926507 : ℚ) / 72057594037927936, (3131706017 : ℚ) / 288230376151711744⟩, ⟨(-7640723617 : ℚ) / 1152921504606846976, (955090439 : ℚ) / 144115188075855872⟩, ⟨(-165464337 : ℚ) / 288230376151711744, (661857347 : ℚ) / 1152921504606846976⟩] }
def step155 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step155 with
  input := state155
  output := state156 }
theorem step155_valid : step155.Valid := by
  refine ⟨KAMCoreIIC0.Family.step155_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step155_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step155_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step155_accepted : step155.Accepted :=
  ⟨KAMCoreIIC0.Family.step155_accepted.1,step155_valid,KAMCoreIIC0.Family.step155_accepted.2.2⟩
theorem transfer155_valid : DoubletonTangentSemantic.CenterBounds step155
    KAMCoreIIPrecise.transfer155 := KAMCoreIIPrecise.transfer155_valid

def tangent155_0 : DoubletonTangent 2 where
  step := step155
  inputBox := ![⟨(4031680463912654351 : ℚ) / 576460752303423488, (507060116987349379 : ℚ) / 72057594037927936⟩, ⟨(-1160502808181505939 : ℚ) / 1152921504606846976, (-1128896664000288949 : ℚ) / 1152921504606846976⟩, ⟨(-595486015508905 : ℚ) / 576460752303423488, (1190972031017947 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(241384495053146729 : ℚ) / 36028797018963968, (3886844121062845469 : ℚ) / 576460752303423488⟩, ⟨(-570298342512536169 : ℚ) / 576460752303423488, (-554727002976849773 : ℚ) / 576460752303423488⟩, ⟨(-4813625581433 : ℚ) / 4503599627370496, (616144074423491 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer155
  offsetRadius := (2269279483401 : ℚ) / 576460752303423488
  inputRadius := (10887690668567067547 : ℚ) / 1152921504606846976
theorem tangent155_0_valid : DoubletonTangentSemantic.ResidualValid tangent155_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent155_1 : DoubletonTangent 2 where
  step := step155
  inputBox := ![⟨(2632313992971866419 : ℚ) / 1152921504606846976, (2642168295943506157 : ℚ) / 1152921504606846976⟩, ⟨(83309916533304053 : ℚ) / 288230376151711744, (84859116649332495 : ℚ) / 288230376151711744⟩, ⟨(95809959321006261 : ℚ) / 1152921504606846976, (6021706865622257 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(2467181369312585363 : ℚ) / 1152921504606846976, (2476989939516592781 : ℚ) / 1152921504606846976⟩, ⟨(330377493914598731 : ℚ) / 1152921504606846976, (168243314637670731 : ℚ) / 576460752303423488⟩, ⟨(3088214167313239 : ℚ) / 36028797018963968, (49689806888532551 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer155
  offsetRadius := (2269279483401 : ℚ) / 576460752303423488
  inputRadius := (3543408834124095489 : ℚ) / 1152921504606846976
theorem tangent155_1_valid : DoubletonTangentSemantic.ResidualValid tangent155_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state157 : Doubleton 2 := { KAMCoreIIC0.Family.state157 with
  parameters := parameters
  remainderBox := ![⟨(-12446338415 : ℚ) / 1152921504606846976, (12446338381 : ℚ) / 1152921504606846976⟩, ⟨(-7485141771 : ℚ) / 1152921504606846976, (7485141667 : ℚ) / 1152921504606846976⟩, ⟨(-688376495 : ℚ) / 1152921504606846976, (688376495 : ℚ) / 1152921504606846976⟩] }
def step156 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step156 with
  input := state156
  output := state157 }
theorem step156_valid : step156.Valid := by
  refine ⟨KAMCoreIIC0.Family.step156_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step156_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step156_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step156_accepted : step156.Accepted :=
  ⟨KAMCoreIIC0.Family.step156_accepted.1,step156_valid,KAMCoreIIC0.Family.step156_accepted.2.2⟩
theorem transfer156_valid : DoubletonTangentSemantic.CenterBounds step156
    KAMCoreIIPrecise.transfer156 := KAMCoreIIPrecise.transfer156_valid

def tangent156_0 : DoubletonTangent 2 where
  step := step156
  inputBox := ![⟨(241384495053146729 : ℚ) / 36028797018963968, (3886844121062845469 : ℚ) / 576460752303423488⟩, ⟨(-570298342512536169 : ℚ) / 576460752303423488, (-554727002976849773 : ℚ) / 576460752303423488⟩, ⟨(-4813625581433 : ℚ) / 4503599627370496, (616144074423491 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(925132247208723363 : ℚ) / 144115188075855872, (465636816184750761 : ℚ) / 72057594037927936⟩, ⟨(-1114123016718796427 : ℚ) / 1152921504606846976, (-541812859809694319 : ℚ) / 576460752303423488⟩, ⟨(-640059157312311 : ℚ) / 576460752303423488, (1280118314624755 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer156
  offsetRadius := (2207918468747 : ℚ) / 576460752303423488
  inputRadius := (5328537308817833651 : ℚ) / 576460752303423488
theorem tangent156_0_valid : DoubletonTangentSemantic.ResidualValid tangent156_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent156_1 : DoubletonTangent 2 where
  step := step156
  inputBox := ![⟨(2467181369312585363 : ℚ) / 1152921504606846976, (2476989939516592781 : ℚ) / 1152921504606846976⟩, ⟨(330377493914598731 : ℚ) / 1152921504606846976, (168243314637670731 : ℚ) / 576460752303423488⟩, ⟨(3088214167313239 : ℚ) / 36028797018963968, (49689806888532551 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1155503752641943979 : ℚ) / 576460752303423488, (580190902772440947 : ℚ) / 288230376151711744⟩, ⟨(81380081003158327 : ℚ) / 288230376151711744, (165752971519573903 : ℚ) / 576460752303423488⟩, ⟨(102365693790225063 : ℚ) / 1152921504606846976, (102944738236446203 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer156
  offsetRadius := (2207918468747 : ℚ) / 576460752303423488
  inputRadius := (3394576365527565927 : ℚ) / 1152921504606846976
theorem tangent156_1_valid : DoubletonTangentSemantic.ResidualValid tangent156_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state158 : Doubleton 2 := { KAMCoreIIC0.Family.state158 with
  parameters := parameters
  remainderBox := ![⟨(-12410281193 : ℚ) / 1152921504606846976, (12410281169 : ℚ) / 1152921504606846976⟩, ⟨(-3644194755 : ℚ) / 576460752303423488, (3644194705 : ℚ) / 576460752303423488⟩, ⟨(-44907753 : ℚ) / 72057594037927936, (44907753 : ℚ) / 72057594037927936⟩] }
def step157 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step157 with
  input := state157
  output := state158 }
theorem step157_valid : step157.Valid := by
  refine ⟨KAMCoreIIC0.Family.step157_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step157_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step157_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step157_accepted : step157.Accepted :=
  ⟨KAMCoreIIC0.Family.step157_accepted.1,step157_valid,KAMCoreIIC0.Family.step157_accepted.2.2⟩
theorem transfer157_valid : DoubletonTangentSemantic.CenterBounds step157
    KAMCoreIIPrecise.transfer157 := KAMCoreIIPrecise.transfer157_valid

def tangent157_0 : DoubletonTangent 2 where
  step := step157
  inputBox := ![⟨(925132247208723363 : ℚ) / 144115188075855872, (465636816184750761 : ℚ) / 72057594037927936⟩, ⟨(-1114123016718796427 : ℚ) / 1152921504606846976, (-541812859809694319 : ℚ) / 576460752303423488⟩, ⟨(-640059157312311 : ℚ) / 576460752303423488, (1280118314624755 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(3562895744148054663 : ℚ) / 576460752303423488, (7174837871254064805 : ℚ) / 1152921504606846976⟩, ⟨(-1081664936586766055 : ℚ) / 1152921504606846976, (-131497533335278843 : ℚ) / 144115188075855872⟩, ⟨(-1334706744120747 : ℚ) / 1152921504606846976, (1334706744120885 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer157
  offsetRadius := (537703076875 : ℚ) / 144115188075855872
  inputRadius := (10455044637842278671 : ℚ) / 1152921504606846976
theorem tangent157_0_valid : DoubletonTangentSemantic.ResidualValid tangent157_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent157_1 : DoubletonTangent 2 where
  step := step157
  inputBox := ![⟨(1155503752641943979 : ℚ) / 576460752303423488, (580190902772440947 : ℚ) / 288230376151711744⟩, ⟨(81380081003158327 : ℚ) / 288230376151711744, (165752971519573903 : ℚ) / 576460752303423488⟩, ⟨(102365693790225063 : ℚ) / 1152921504606846976, (102944738236446203 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(2174078861175826125 : ℚ) / 1152921504606846976, (2183816560428617803 : ℚ) / 1152921504606846976⟩, ⟨(159395574231326509 : ℚ) / 576460752303423488, (81155058410685885 : ℚ) / 288230376151711744⟩, ⟨(26613452601509201 : ℚ) / 288230376151711744, (107058136435508971 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer157
  offsetRadius := (537703076875 : ℚ) / 144115188075855872
  inputRadius := (3256989603693291929 : ℚ) / 1152921504606846976
theorem tangent157_1_valid : DoubletonTangentSemantic.ResidualValid tangent157_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state159 : Doubleton 2 := { KAMCoreIIC0.Family.state159 with
  parameters := parameters
  remainderBox := ![⟨(-12826137535 : ℚ) / 1152921504606846976, (12826137519 : ℚ) / 1152921504606846976⟩, ⟨(-881957385 : ℚ) / 144115188075855872, (7055658983 : ℚ) / 1152921504606846976⟩, ⟨(-376264489 : ℚ) / 576460752303423488, (752528977 : ℚ) / 1152921504606846976⟩] }
def step158 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step158 with
  input := state158
  output := state159 }
theorem step158_valid : step158.Valid := by
  refine ⟨KAMCoreIIC0.Family.step158_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step158_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step158_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step158_accepted : step158.Accepted :=
  ⟨KAMCoreIIC0.Family.step158_accepted.1,step158_valid,KAMCoreIIC0.Family.step158_accepted.2.2⟩
theorem transfer158_valid : DoubletonTangentSemantic.CenterBounds step158
    KAMCoreIIPrecise.transfer158 := KAMCoreIIPrecise.transfer158_valid

def tangent158_0 : DoubletonTangent 2 where
  step := step158
  inputBox := ![⟨(3562895744148054663 : ℚ) / 576460752303423488, (7174837871254064805 : ℚ) / 1152921504606846976⟩, ⟨(-1081664936586766055 : ℚ) / 1152921504606846976, (-131497533335278843 : ℚ) / 144115188075855872⟩, ⟨(-1334706744120747 : ℚ) / 1152921504606846976, (1334706744120885 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(890376890386982851 : ℚ) / 144115188075855872, (7173757912337259963 : ℚ) / 1152921504606846976⟩, ⟨(-16312792591362785 : ℚ) / 18014398509481984, (-1015292949439929749 : ℚ) / 1152921504606846976⟩, ⟨(-698164838495861 : ℚ) / 576460752303423488, (698164838495939 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer158
  offsetRadius := (4199992274663 : ℚ) / 1152921504606846976
  inputRadius := (642513608654177235 : ℚ) / 72057594037927936
theorem tangent158_0_valid : DoubletonTangentSemantic.ResidualValid tangent158_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent158_1 : DoubletonTangent 2 where
  step := step158
  inputBox := ![⟨(2174078861175826125 : ℚ) / 1152921504606846976, (2183816560428617803 : ℚ) / 1152921504606846976⟩, ⟨(159395574231326509 : ℚ) / 576460752303423488, (81155058410685885 : ℚ) / 288230376151711744⟩, ⟨(26613452601509201 : ℚ) / 288230376151711744, (107058136435508971 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(265366156151165629 : ℚ) / 144115188075855872, (133312667890183061 : ℚ) / 72057594037927936⟩, ⟨(310393265315677623 : ℚ) / 1152921504606846976, (79009222349165067 : ℚ) / 288230376151711744⟩, ⟨(55552603093372617 : ℚ) / 576460752303423488, (111737948230863789 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer158
  offsetRadius := (4199992274663 : ℚ) / 1152921504606846976
  inputRadius := (195671728221444589 : ℚ) / 72057594037927936
theorem tangent158_1_valid : DoubletonTangentSemantic.ResidualValid tangent158_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state160 : Doubleton 2 := { KAMCoreIIC0.Family.state160 with
  parameters := parameters
  remainderBox := ![⟨(-13221686411 : ℚ) / 1152921504606846976, (6610843201 : ℚ) / 576460752303423488⟩, ⟨(-3396615173 : ℚ) / 576460752303423488, (3396615127 : ℚ) / 576460752303423488⟩, ⟨(-790522127 : ℚ) / 1152921504606846976, (790522125 : ℚ) / 1152921504606846976⟩] }
def step159 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step159 with
  input := state159
  output := state160 }
theorem step159_valid : step159.Valid := by
  refine ⟨KAMCoreIIC0.Family.step159_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step159_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step159_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step159_accepted : step159.Accepted :=
  ⟨KAMCoreIIC0.Family.step159_accepted.1,step159_valid,KAMCoreIIC0.Family.step159_accepted.2.2⟩
theorem transfer159_valid : DoubletonTangentSemantic.CenterBounds step159
    KAMCoreIIPrecise.transfer159 := KAMCoreIIPrecise.transfer159_valid

def tangent159_0 : DoubletonTangent 2 where
  step := step159
  inputBox := ![⟨(890376890386982851 : ℚ) / 144115188075855872, (7173757912337259963 : ℚ) / 1152921504606846976⟩, ⟨(-16312792591362785 : ℚ) / 18014398509481984, (-1015292949439929749 : ℚ) / 1152921504606846976⟩, ⟨(-698164838495861 : ℚ) / 576460752303423488, (698164838495939 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(7115337433954713381 : ℚ) / 1152921504606846976, (7167692557805273155 : ℚ) / 1152921504606846976⟩, ⟨(-125267117633325551 : ℚ) / 144115188075855872, (-974490532779422203 : ℚ) / 1152921504606846976⟩, ⟨(-732649057082137 : ℚ) / 576460752303423488, (366324528541109 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer159
  offsetRadius := (4117278853655 : ℚ) / 1152921504606846976
  inputRadius := (10130606383777798483 : ℚ) / 1152921504606846976
theorem tangent159_0_valid : DoubletonTangentSemantic.ResidualValid tangent159_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent159_1 : DoubletonTangent 2 where
  step := step159
  inputBox := ![⟨(265366156151165629 : ℚ) / 144115188075855872, (133312667890183061 : ℚ) / 72057594037927936⟩, ⟨(310393265315677623 : ℚ) / 1152921504606846976, (79009222349165067 : ℚ) / 288230376151711744⟩, ⟨(55552603093372617 : ℚ) / 576460752303423488, (111737948230863789 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(32369243051368009 : ℚ) / 18014398509481984, (2082024546176338893 : ℚ) / 1152921504606846976⟩, ⟨(300595772978154589 : ℚ) / 1152921504606846976, (306030064122163195 : ℚ) / 1152921504606846976⟩, ⟨(116340605776526911 : ℚ) / 1152921504606846976, (58502525023438027 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer159
  offsetRadius := (4117278853655 : ℚ) / 1152921504606846976
  inputRadius := (3015703281503396611 : ℚ) / 1152921504606846976
theorem tangent159_1_valid : DoubletonTangentSemantic.ResidualValid tangent159_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
