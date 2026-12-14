/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoreIIOriginalBoxBlock15
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
namespace ABCFlow.KAMCoreIIOriginalBox

def state161 : Doubleton 2 := { KAMCoreIIC0.Family.state161 with
  parameters := parameters
  remainderBox := ![⟨(-424722471 : ℚ) / 36028797018963968, (6795559535 : ℚ) / 576460752303423488⟩, ⟨(-6508166137 : ℚ) / 1152921504606846976, (3254083025 : ℚ) / 576460752303423488⟩, ⟨(-416357909 : ℚ) / 576460752303423488, (104089477 : ℚ) / 144115188075855872⟩] }
def step160 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step160 with
  input := state160
  output := state161 }
theorem step160_valid : step160.Valid := by
  refine ⟨KAMCoreIIC0.Family.step160_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step160_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step160_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step160_accepted : step160.Accepted :=
  ⟨KAMCoreIIC0.Family.step160_accepted.1,step160_valid,KAMCoreIIC0.Family.step160_accepted.2.2⟩
theorem transfer160_valid : DoubletonTangentSemantic.CenterBounds step160
    KAMCoreIIPrecise.transfer160 := KAMCoreIIPrecise.transfer160_valid

def tangent160_0 : DoubletonTangent 2 where
  step := step160
  inputBox := ![⟨(7115337433954713381 : ℚ) / 1152921504606846976, (7167692557805273155 : ℚ) / 1152921504606846976⟩, ⟨(-125267117633325551 : ℚ) / 144115188075855872, (-974490532779422203 : ℚ) / 1152921504606846976⟩, ⟨(-732649057082137 : ℚ) / 576460752303423488, (366324528541109 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3551131301943111707 : ℚ) / 576460752303423488, (7156122570404542131 : ℚ) / 1152921504606846976⟩, ⟨(-957061048889539501 : ℚ) / 1152921504606846976, (-930585713969421445 : ℚ) / 1152921504606846976⟩, ⟨(-1541944249047861 : ℚ) / 1152921504606846976, (192743031131003 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer160
  offsetRadius := (1011293373753 : ℚ) / 288230376151711744
  inputRadius := (5001908244846420065 : ℚ) / 576460752303423488
theorem tangent160_0_valid : DoubletonTangentSemantic.ResidualValid tangent160_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent160_1 : DoubletonTangent 2 where
  step := step160
  inputBox := ![⟨(32369243051368009 : ℚ) / 18014398509481984, (2082024546176338893 : ℚ) / 1152921504606846976⟩, ⟨(300595772978154589 : ℚ) / 1152921504606846976, (306030064122163195 : ℚ) / 1152921504606846976⟩, ⟨(116340605776526911 : ℚ) / 1152921504606846976, (58502525023438027 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(2020617015755473533 : ℚ) / 1152921504606846976, (1015654376893655805 : ℚ) / 576460752303423488⟩, ⟨(289715102729659865 : ℚ) / 1152921504606846976, (147460923667517327 : ℚ) / 576460752303423488⟩, ⟨(61091608183484229 : ℚ) / 576460752303423488, (122882807924367319 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer160
  offsetRadius := (1011293373753 : ℚ) / 288230376151711744
  inputRadius := (727797716751735967 : ℚ) / 288230376151711744
theorem tangent160_1_valid : DoubletonTangentSemantic.ResidualValid tangent160_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state162 : Doubleton 2 := { KAMCoreIIC0.Family.state162 with
  parameters := parameters
  remainderBox := ![⟨(-13929725105 : ℚ) / 1152921504606846976, (6964862555 : ℚ) / 576460752303423488⟩, ⟨(-1551945443 : ℚ) / 288230376151711744, (775972711 : ℚ) / 144115188075855872⟩, ⟨(-879273147 : ℚ) / 1152921504606846976, (439636573 : ℚ) / 576460752303423488⟩] }
def step161 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step161 with
  input := state161
  output := state162 }
theorem step161_valid : step161.Valid := by
  refine ⟨KAMCoreIIC0.Family.step161_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step161_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step161_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step161_accepted : step161.Accepted :=
  ⟨KAMCoreIIC0.Family.step161_accepted.1,step161_valid,KAMCoreIIC0.Family.step161_accepted.2.2⟩
theorem transfer161_valid : DoubletonTangentSemantic.CenterBounds step161
    KAMCoreIIPrecise.transfer161 := KAMCoreIIPrecise.transfer161_valid

def tangent161_0 : DoubletonTangent 2 where
  step := step161
  inputBox := ![⟨(3551131301943111707 : ℚ) / 576460752303423488, (7156122570404542131 : ℚ) / 1152921504606846976⟩, ⟨(-957061048889539501 : ℚ) / 1152921504606846976, (-930585713969421445 : ℚ) / 1152921504606846976⟩, ⟨(-1541944249047861 : ℚ) / 1152921504606846976, (192743031131003 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(7083300705188585367 : ℚ) / 1152921504606846976, (3569269448149911895 : ℚ) / 576460752303423488⟩, ⟨(-909852756289694639 : ℚ) / 1152921504606846976, (-442305153702757425 : ℚ) / 576460752303423488⟩, ⟨(-1626620923738745 : ℚ) / 1152921504606846976, (406655230934729 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer161
  offsetRadius := (3982610256879 : ℚ) / 1152921504606846976
  inputRadius := (9897217897423642823 : ℚ) / 1152921504606846976
theorem tangent161_0_valid : DoubletonTangentSemantic.ResidualValid tangent161_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent161_1 : DoubletonTangent 2 where
  step := step161
  inputBox := ![⟨(2020617015755473533 : ℚ) / 1152921504606846976, (1015654376893655805 : ℚ) / 576460752303423488⟩, ⟨(289715102729659865 : ℚ) / 1152921504606846976, (147460923667517327 : ℚ) / 576460752303423488⟩, ⟨(61091608183484229 : ℚ) / 576460752303423488, (122882807924367319 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(985098273514269779 : ℚ) / 576460752303423488, (495290610093697229 : ℚ) / 288230376151711744⟩, ⟨(278095354476572673 : ℚ) / 1152921504606846976, (8845694925687521 : ℚ) / 36028797018963968⟩, ⟨(32164548729433731 : ℚ) / 288230376151711744, (64698272882349445 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer161
  offsetRadius := (3982610256879 : ℚ) / 1152921504606846976
  inputRadius := (2816560862349807859 : ℚ) / 1152921504606846976
theorem tangent161_1_valid : DoubletonTangentSemantic.ResidualValid tangent161_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state163 : Doubleton 2 := { KAMCoreIIC0.Family.state163 with
  parameters := parameters
  remainderBox := ![⟨(-14233989935 : ℚ) / 1152921504606846976, (7116994973 : ℚ) / 576460752303423488⟩, ⟨(-5899444311 : ℚ) / 1152921504606846976, (2949722115 : ℚ) / 576460752303423488⟩, ⟨(-930418017 : ℚ) / 1152921504606846976, (930418015 : ℚ) / 1152921504606846976⟩] }
def step162 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step162 with
  input := state162
  output := state163 }
theorem step162_valid : step162.Valid := by
  refine ⟨KAMCoreIIC0.Family.step162_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step162_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step162_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step162_accepted : step162.Accepted :=
  ⟨KAMCoreIIC0.Family.step162_accepted.1,step162_valid,KAMCoreIIC0.Family.step162_accepted.2.2⟩
theorem transfer162_valid : DoubletonTangentSemantic.CenterBounds step162
    KAMCoreIIPrecise.transfer162 := KAMCoreIIPrecise.transfer162_valid

def tangent162_0 : DoubletonTangent 2 where
  step := step162
  inputBox := ![⟨(7083300705188585367 : ℚ) / 1152921504606846976, (3569269448149911895 : ℚ) / 576460752303423488⟩, ⟨(-909852756289694639 : ℚ) / 1152921504606846976, (-442305153702757425 : ℚ) / 576460752303423488⟩, ⟨(-1626620923738745 : ℚ) / 1152921504606846976, (406655230934729 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(3529007243402620713 : ℚ) / 576460752303423488, (1778622500711548475 : ℚ) / 288230376151711744⟩, ⟨(-107691551622119421 : ℚ) / 144115188075855872, (-837555084210044509 : ℚ) / 1152921504606846976⟩, ⟨(-1719691182336685 : ℚ) / 1152921504606846976, (214961397792109 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer162
  offsetRadius := (3928453602455 : ℚ) / 1152921504606846976
  inputRadius := (9808084746810736083 : ℚ) / 1152921504606846976
theorem tangent162_0_valid : DoubletonTangentSemantic.ResidualValid tangent162_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent162_1 : DoubletonTangent 2 where
  step := step162
  inputBox := ![⟨(985098273514269779 : ℚ) / 576460752303423488, (495290610093697229 : ℚ) / 288230376151711744⟩, ⟨(278095354476572673 : ℚ) / 1152921504606846976, (8845694925687521 : ℚ) / 36028797018963968⟩, ⟨(32164548729433731 : ℚ) / 288230376151711744, (64698272882349445 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(480141935962709329 : ℚ) / 288230376151711744, (1931780364941000899 : ℚ) / 1152921504606846976⟩, ⟨(66522527204732337 : ℚ) / 288230376151711744, (67702673242294971 : ℚ) / 288230376151711744⟩, ⟨(135791790616262005 : ℚ) / 1152921504606846976, (136572683226180201 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer162
  offsetRadius := (3928453602455 : ℚ) / 1152921504606846976
  inputRadius := (341381313495923535 : ℚ) / 144115188075855872
theorem tangent162_1_valid : DoubletonTangentSemantic.ResidualValid tangent162_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state164 : Doubleton 2 := { KAMCoreIIC0.Family.state164 with
  parameters := parameters
  remainderBox := ![⟨(-3625388241 : ℚ) / 288230376151711744, (3625388245 : ℚ) / 288230376151711744⟩, ⟨(-5589892885 : ℚ) / 1152921504606846976, (5589892807 : ℚ) / 1152921504606846976⟩, ⟨(-247373839 : ℚ) / 288230376151711744, (989495353 : ℚ) / 1152921504606846976⟩] }
def step163 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step163 with
  input := state163
  output := state164 }
theorem step163_valid : step163.Valid := by
  refine ⟨KAMCoreIIC0.Family.step163_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step163_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step163_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step163_accepted : step163.Accepted :=
  ⟨KAMCoreIIC0.Family.step163_accepted.1,step163_valid,KAMCoreIIC0.Family.step163_accepted.2.2⟩
theorem transfer163_valid : DoubletonTangentSemantic.CenterBounds step163
    KAMCoreIIPrecise.transfer163 := KAMCoreIIPrecise.transfer163_valid

def tangent163_0 : DoubletonTangent 2 where
  step := step163
  inputBox := ![⟨(3529007243402620713 : ℚ) / 576460752303423488, (1778622500711548475 : ℚ) / 288230376151711744⟩, ⟨(-107691551622119421 : ℚ) / 144115188075855872, (-837555084210044509 : ℚ) / 1152921504606846976⟩, ⟨(-1719691182336685 : ℚ) / 1152921504606846976, (214961397792109 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(7026044097056959621 : ℚ) / 1152921504606846976, (442725416335841965 : ℚ) / 72057594037927936⟩, ⟨(-406514936422635513 : ℚ) / 576460752303423488, (-395161251947676193 : ℚ) / 576460752303423488⟩, ⟨(-913660222013321 : ℚ) / 576460752303423488, (913660222013421 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer163
  offsetRadius := (485226991745 : ℚ) / 144115188075855872
  inputRadius := (4867118801859028347 : ℚ) / 576460752303423488
theorem tangent163_0_valid : DoubletonTangentSemantic.ResidualValid tangent163_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent163_1 : DoubletonTangent 2 where
  step := step163
  inputBox := ![⟨(480141935962709329 : ℚ) / 288230376151711744, (1931780364941000899 : ℚ) / 1152921504606846976⟩, ⟨(66522527204732337 : ℚ) / 288230376151711744, (67702673242294971 : ℚ) / 288230376151711744⟩, ⟨(135791790616262005 : ℚ) / 1152921504606846976, (136572683226180201 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(467956374963260855 : ℚ) / 288230376151711744, (941627775620712943 : ℚ) / 576460752303423488⟩, ⟨(254047978366676655 : ℚ) / 1152921504606846976, (258521268078077395 : ℚ) / 1152921504606846976⟩, ⟨(144067954194615115 : ℚ) / 1152921504606846976, (72448988093309579 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer163
  offsetRadius := (485226991745 : ℚ) / 144115188075855872
  inputRadius := (2653938522023173449 : ℚ) / 1152921504606846976
theorem tangent163_1_valid : DoubletonTangentSemantic.ResidualValid tangent163_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state165 : Doubleton 2 := { KAMCoreIIC0.Family.state165 with
  parameters := parameters
  remainderBox := ![⟨(-14731208575 : ℚ) / 1152921504606846976, (3682802149 : ℚ) / 288230376151711744⟩, ⟨(-5285214365 : ℚ) / 1152921504606846976, (5285214291 : ℚ) / 1152921504606846976⟩, ⟨(-1061990999 : ℚ) / 1152921504606846976, (1061990995 : ℚ) / 1152921504606846976⟩] }
def step164 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step164 with
  input := state164
  output := state165 }
theorem step164_valid : step164.Valid := by
  refine ⟨KAMCoreIIC0.Family.step164_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step164_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step164_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step164_accepted : step164.Accepted :=
  ⟨KAMCoreIIC0.Family.step164_accepted.1,step164_valid,KAMCoreIIC0.Family.step164_accepted.2.2⟩
theorem transfer164_valid : DoubletonTangentSemantic.CenterBounds step164
    KAMCoreIIPrecise.transfer164 := KAMCoreIIPrecise.transfer164_valid

def tangent164_0 : DoubletonTangent 2 where
  step := step164
  inputBox := ![⟨(7026044097056959621 : ℚ) / 1152921504606846976, (442725416335841965 : ℚ) / 72057594037927936⟩, ⟨(-406514936422635513 : ℚ) / 576460752303423488, (-395161251947676193 : ℚ) / 576460752303423488⟩, ⟨(-913660222013321 : ℚ) / 576460752303423488, (913660222013421 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(6987113907095713811 : ℚ) / 1152921504606846976, (7045608385541879261 : ℚ) / 1152921504606846976⟩, ⟨(-765151467217599655 : ℚ) / 1152921504606846976, (-743694342198315157 : ℚ) / 1152921504606846976⟩, ⟨(-1959618367033755 : ℚ) / 1152921504606846976, (979809183516985 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer164
  offsetRadius := (1920644908525 : ℚ) / 576460752303423488
  inputRadius := (9672515601429393757 : ℚ) / 1152921504606846976
theorem tangent164_0_valid : DoubletonTangentSemantic.ResidualValid tangent164_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent164_1 : DoubletonTangent 2 where
  step := step164
  inputBox := ![⟨(467956374963260855 : ℚ) / 288230376151711744, (941627775620712943 : ℚ) / 576460752303423488⟩, ⟨(254047978366676655 : ℚ) / 1152921504606846976, (258521268078077395 : ℚ) / 1152921504606846976⟩, ⟨(144067954194615115 : ℚ) / 1152921504606846976, (72448988093309579 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(455993848768485619 : ℚ) / 288230376151711744, (229449075043614103 : ℚ) / 144115188075855872⟩, ⟨(60575735323305579 : ℚ) / 288230376151711744, (246532843341909973 : ℚ) / 1152921504606846976⟩, ⟨(77139416866158651 : ℚ) / 576460752303423488, (155169171721824273 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer164
  offsetRadius := (1920644908525 : ℚ) / 576460752303423488
  inputRadius := (2584243229484419725 : ℚ) / 1152921504606846976
theorem tangent164_1_valid : DoubletonTangentSemantic.ResidualValid tangent164_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state166 : Doubleton 2 := { KAMCoreIIC0.Family.state166 with
  parameters := parameters
  remainderBox := ![⟨(-14922675507 : ℚ) / 1152921504606846976, (3730668883 : ℚ) / 288230376151711744⟩, ⟨(-311923369 : ℚ) / 72057594037927936, (4990773833 : ℚ) / 1152921504606846976⟩, ⟨(-1141595683 : ℚ) / 1152921504606846976, (1141595679 : ℚ) / 1152921504606846976⟩] }
def step165 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step165 with
  input := state165
  output := state166 }
theorem step165_valid : step165.Valid := by
  refine ⟨KAMCoreIIC0.Family.step165_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step165_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step165_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step165_accepted : step165.Accepted :=
  ⟨KAMCoreIIC0.Family.step165_accepted.1,step165_valid,KAMCoreIIC0.Family.step165_accepted.2.2⟩
theorem transfer165_valid : DoubletonTangentSemantic.CenterBounds step165
    KAMCoreIIPrecise.transfer165 := KAMCoreIIPrecise.transfer165_valid

def tangent165_0 : DoubletonTangent 2 where
  step := step165
  inputBox := ![⟨(6987113907095713811 : ℚ) / 1152921504606846976, (7045608385541879261 : ℚ) / 1152921504606846976⟩, ⟨(-765151467217599655 : ℚ) / 1152921504606846976, (-743694342198315157 : ℚ) / 1152921504606846976⟩, ⟨(-1959618367033755 : ℚ) / 1152921504606846976, (979809183516985 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(1735256662123037873 : ℚ) / 288230376151711744, (7000296935092289643 : ℚ) / 1152921504606846976⟩, ⟨(-718562616925006247 : ℚ) / 1152921504606846976, (-174578686124029525 : ℚ) / 288230376151711744⟩, ⟨(-2104984345081483 : ℚ) / 1152921504606846976, (526246086270427 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer165
  offsetRadius := (118930323577 : ℚ) / 36028797018963968
  inputRadius := (9620421524750917993 : ℚ) / 1152921504606846976
theorem tangent165_0_valid : DoubletonTangentSemantic.ResidualValid tangent165_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent165_1 : DoubletonTangent 2 where
  step := step165
  inputBox := ![⟨(455993848768485619 : ℚ) / 288230376151711744, (229449075043614103 : ℚ) / 144115188075855872⟩, ⟨(60575735323305579 : ℚ) / 288230376151711744, (246532843341909973 : ℚ) / 1152921504606846976⟩, ⟨(77139416866158651 : ℚ) / 576460752303423488, (155169171721824273 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(1776948605695876987 : ℚ) / 1152921504606846976, (447180619459645357 : ℚ) / 288230376151711744⟩, ⟨(231169990783878559 : ℚ) / 1152921504606846976, (58791172315075861 : ℚ) / 288230376151711744⟩, ⟨(20688263097764443 : ℚ) / 144115188075855872, (83231340301906251 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer165
  offsetRadius := (118930323577 : ℚ) / 36028797018963968
  inputRadius := (2521081704929167405 : ℚ) / 1152921504606846976
theorem tangent165_1_valid : DoubletonTangentSemantic.ResidualValid tangent165_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state167 : Doubleton 2 := { KAMCoreIIC0.Family.state167 with
  parameters := parameters
  remainderBox := ![⟨(-7538233549 : ℚ) / 576460752303423488, (15076467127 : ℚ) / 1152921504606846976⟩, ⟨(-588872257 : ℚ) / 144115188075855872, (4710977991 : ℚ) / 1152921504606846976⟩, ⟨(-614569469 : ℚ) / 576460752303423488, (1229138933 : ℚ) / 1152921504606846976⟩] }
def step166 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step166 with
  input := state166
  output := state167 }
theorem step166_valid : step166.Valid := by
  refine ⟨KAMCoreIIC0.Family.step166_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step166_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step166_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step166_accepted : step166.Accepted :=
  ⟨KAMCoreIIC0.Family.step166_accepted.1,step166_valid,KAMCoreIIC0.Family.step166_accepted.2.2⟩
theorem transfer166_valid : DoubletonTangentSemantic.CenterBounds step166
    KAMCoreIIPrecise.transfer166 := KAMCoreIIPrecise.transfer166_valid

def tangent166_0 : DoubletonTangent 2 where
  step := step166
  inputBox := ![⟨(1735256662123037873 : ℚ) / 288230376151711744, (7000296935092289643 : ℚ) / 1152921504606846976⟩, ⟨(-718562616925006247 : ℚ) / 1152921504606846976, (-174578686124029525 : ℚ) / 288230376151711744⟩, ⟨(-2104984345081483 : ℚ) / 1152921504606846976, (526246086270427 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(6887650060502090645 : ℚ) / 1152921504606846976, (6947542195449291519 : ℚ) / 1152921504606846976⟩, ⟨(-168446032065795193 : ℚ) / 288230376151711744, (-327343290959662233 : ℚ) / 576460752303423488⟩, ⟨(-1132439021977621 : ℚ) / 576460752303423488, (566219510988871 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer166
  offsetRadius := (3774240352069 : ℚ) / 1152921504606846976
  inputRadius := (9575688980032266287 : ℚ) / 1152921504606846976
theorem tangent166_0_valid : DoubletonTangentSemantic.ResidualValid tangent166_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent166_1 : DoubletonTangent 2 where
  step := step166
  inputBox := ![⟨(1776948605695876987 : ℚ) / 1152921504606846976, (447180619459645357 : ℚ) / 288230376151711744⟩, ⟨(231169990783878559 : ℚ) / 1152921504606846976, (58791172315075861 : ℚ) / 288230376151711744⟩, ⟨(20688263097764443 : ℚ) / 144115188075855872, (83231340301906251 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(432654263301793451 : ℚ) / 288230376151711744, (1742517513566407405 : ℚ) / 1152921504606846976⟩, ⟨(110472869095694161 : ℚ) / 576460752303423488, (112358529334954899 : ℚ) / 576460752303423488⟩, ⟨(44465644775357871 : ℚ) / 288230376151711744, (11180748755790711 : ℚ) / 72057594037927936⟩]
  transfer := KAMCoreIIPrecise.transfer166
  offsetRadius := (3774240352069 : ℚ) / 1152921504606846976
  inputRadius := (2463596919939421083 : ℚ) / 1152921504606846976
theorem tangent166_1_valid : DoubletonTangentSemantic.ResidualValid tangent166_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state168 : Doubleton 2 := { KAMCoreIIC0.Family.state168 with
  parameters := parameters
  remainderBox := ![⟨(-3798398293 : ℚ) / 288230376151711744, (15193593205 : ℚ) / 1152921504606846976⟩, ⟨(-1112404011 : ℚ) / 288230376151711744, (278100999 : ℚ) / 72057594037927936⟩, ⟨(-82843031 : ℚ) / 72057594037927936, (331372123 : ℚ) / 288230376151711744⟩] }
def step167 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step167 with
  input := state167
  output := state168 }
theorem step167_valid : step167.Valid := by
  refine ⟨KAMCoreIIC0.Family.step167_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step167_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step167_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step167_accepted : step167.Accepted :=
  ⟨KAMCoreIIC0.Family.step167_accepted.1,step167_valid,KAMCoreIIC0.Family.step167_accepted.2.2⟩
theorem transfer167_valid : DoubletonTangentSemantic.CenterBounds step167
    KAMCoreIIPrecise.transfer167 := KAMCoreIIPrecise.transfer167_valid

def tangent167_0 : DoubletonTangent 2 where
  step := step167
  inputBox := ![⟨(6887650060502090645 : ℚ) / 1152921504606846976, (6947542195449291519 : ℚ) / 1152921504606846976⟩, ⟨(-168446032065795193 : ℚ) / 288230376151711744, (-327343290959662233 : ℚ) / 576460752303423488⟩, ⟨(-1132439021977621 : ℚ) / 576460752303423488, (566219510988871 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1706725097149467431 : ℚ) / 288230376151711744, (6887264887091364123 : ℚ) / 1152921504606846976⟩, ⟨(-631198964799777439 : ℚ) / 1152921504606846976, (-613177969331260937 : ℚ) / 1152921504606846976⟩, ⟨(-1220439291045031 : ℚ) / 576460752303423488, (1220439291045161 : ℚ) / 576460752303423488⟩]
  transfer := KAMCoreIIPrecise.transfer167
  offsetRadius := (3745766233581 : ℚ) / 1152921504606846976
  inputRadius := (9536270724249354407 : ℚ) / 1152921504606846976
theorem tangent167_0_valid : DoubletonTangentSemantic.ResidualValid tangent167_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent167_1 : DoubletonTangent 2 where
  step := step167
  inputBox := ![⟨(432654263301793451 : ℚ) / 288230376151711744, (1742517513566407405 : ℚ) / 1152921504606846976⟩, ⟨(110472869095694161 : ℚ) / 576460752303423488, (112358529334954899 : ℚ) / 576460752303423488⟩, ⟨(44465644775357871 : ℚ) / 288230376151711744, (11180748755790711 : ℚ) / 72057594037927936⟩]
  outputBox := ![⟨(13162560159478529 : ℚ) / 9007199254740992, (1696805543532216293 : ℚ) / 1152921504606846976⟩, ⟨(105956577166878215 : ℚ) / 576460752303423488, (107737989839169677 : ℚ) / 576460752303423488⟩, ⟨(191470357800129273 : ℚ) / 1152921504606846976, (192579890808660831 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer167
  offsetRadius := (3745766233581 : ℚ) / 1152921504606846976
  inputRadius := (2410969037283257197 : ℚ) / 1152921504606846976
theorem tangent167_1_valid : DoubletonTangentSemantic.ResidualValid tangent167_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state169 : Doubleton 2 := { KAMCoreIIC0.Family.state169 with
  parameters := parameters
  remainderBox := ![⟨(-7637784335 : ℚ) / 576460752303423488, (15275568707 : ℚ) / 1152921504606846976⟩, ⟨(-2104914313 : ℚ) / 576460752303423488, (4209828569 : ℚ) / 1152921504606846976⟩, ⟨(-1431525429 : ℚ) / 1152921504606846976, (1431525425 : ℚ) / 1152921504606846976⟩] }
def step168 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step168 with
  input := state168
  output := state169 }
theorem step168_valid : step168.Valid := by
  refine ⟨KAMCoreIIC0.Family.step168_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step168_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step168_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step168_accepted : step168.Accepted :=
  ⟨KAMCoreIIC0.Family.step168_accepted.1,step168_valid,KAMCoreIIC0.Family.step168_accepted.2.2⟩
theorem transfer168_valid : DoubletonTangentSemantic.CenterBounds step168
    KAMCoreIIPrecise.transfer168 := KAMCoreIIPrecise.transfer168_valid

def tangent168_0 : DoubletonTangent 2 where
  step := step168
  inputBox := ![⟨(1706725097149467431 : ℚ) / 288230376151711744, (6887264887091364123 : ℚ) / 1152921504606846976⟩, ⟨(-631198964799777439 : ℚ) / 1152921504606846976, (-613177969331260937 : ℚ) / 1152921504606846976⟩, ⟨(-1220439291045031 : ℚ) / 576460752303423488, (1220439291045161 : ℚ) / 576460752303423488⟩]
  outputBox := ![⟨(3379362935994654791 : ℚ) / 576460752303423488, (6819419323016672103 : ℚ) / 1152921504606846976⟩, ⟨(-591065980265679609 : ℚ) / 1152921504606846976, (-71754440974488957 : ℚ) / 144115188075855872⟩, ⟨(-2634654410952591 : ℚ) / 1152921504606846976, (329331801369109 : ℚ) / 144115188075855872⟩]
  transfer := KAMCoreIIPrecise.transfer168
  offsetRadius := (3719504472079 : ℚ) / 1152921504606846976
  inputRadius := (4750174040522006117 : ℚ) / 576460752303423488
theorem tangent168_0_valid : DoubletonTangentSemantic.ResidualValid tangent168_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent168_1 : DoubletonTangent 2 where
  step := step168
  inputBox := ![⟨(13162560159478529 : ℚ) / 9007199254740992, (1696805543532216293 : ℚ) / 1152921504606846976⟩, ⟨(105956577166878215 : ℚ) / 576460752303423488, (107737989839169677 : ℚ) / 576460752303423488⟩, ⟨(191470357800129273 : ℚ) / 1152921504606846976, (192579890808660831 : ℚ) / 1152921504606846976⟩]
  outputBox := ![⟨(204914402942225735 : ℚ) / 144115188075855872, (825691219509880395 : ℚ) / 576460752303423488⟩, ⟨(102174681650256427 : ℚ) / 576460752303423488, (207721144523224709 : ℚ) / 1152921504606846976⟩, ⟨(103229236070617477 : ℚ) / 576460752303423488, (51914050962881635 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer168
  offsetRadius := (3719504472079 : ℚ) / 1152921504606846976
  inputRadius := (2362428746276206661 : ℚ) / 1152921504606846976
theorem tangent168_1_valid : DoubletonTangentSemantic.ResidualValid tangent168_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def state170 : Doubleton 2 := { KAMCoreIIC0.Family.state170 with
  parameters := parameters
  remainderBox := ![⟨(-1915517209 : ℚ) / 144115188075855872, (15324137713 : ℚ) / 1152921504606846976⟩, ⟨(-499289933 : ℚ) / 144115188075855872, (3994319411 : ℚ) / 1152921504606846976⟩, ⟨(-387048939 : ℚ) / 288230376151711744, (193524469 : ℚ) / 144115188075855872⟩] }
def step169 : DoubletonEndpoint 2 := { KAMCoreIIC0.Family.step169 with
  input := state169
  output := state170 }
theorem step169_valid : step169.Valid := by
  refine ⟨KAMCoreIIC0.Family.step169_accepted.2.1.1,?_,
    KAMCoreIIC0.Family.step169_accepted.2.1.2.2.1,KAMCoreIIC0.Family.step169_accepted.2.1.2.2.2.1,?_⟩
  · intro j; fin_cases j <;> decide +kernel
  · intro j; fin_cases j <;> decide +kernel
theorem step169_accepted : step169.Accepted :=
  ⟨KAMCoreIIC0.Family.step169_accepted.1,step169_valid,KAMCoreIIC0.Family.step169_accepted.2.2⟩
theorem transfer169_valid : DoubletonTangentSemantic.CenterBounds step169
    KAMCoreIIPrecise.transfer169 := KAMCoreIIPrecise.transfer169_valid

def tangent169_0 : DoubletonTangent 2 where
  step := step169
  inputBox := ![⟨(3379362935994654791 : ℚ) / 576460752303423488, (6819419323016672103 : ℚ) / 1152921504606846976⟩, ⟨(-591065980265679609 : ℚ) / 1152921504606846976, (-71754440974488957 : ℚ) / 144115188075855872⟩, ⟨(-2634654410952591 : ℚ) / 1152921504606846976, (329331801369109 : ℚ) / 144115188075855872⟩]
  outputBox := ![⟨(6683092140315713943 : ℚ) / 1152921504606846976, (3371989090860161259 : ℚ) / 576460752303423488⟩, ⟨(-553537407556221951 : ℚ) / 1152921504606846976, (-537401281803176557 : ℚ) / 1152921504606846976⟩, ⟨(-1423952629104697 : ℚ) / 576460752303423488, (2847905258209697 : ℚ) / 1152921504606846976⟩]
  transfer := KAMCoreIIPrecise.transfer169
  offsetRadius := (1847351882503 : ℚ) / 576460752303423488
  inputRadius := (4733165919401777101 : ℚ) / 576460752303423488
theorem tangent169_0_valid : DoubletonTangentSemantic.ResidualValid tangent169_0 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩

def tangent169_1 : DoubletonTangent 2 where
  step := step169
  inputBox := ![⟨(204914402942225735 : ℚ) / 144115188075855872, (825691219509880395 : ℚ) / 576460752303423488⟩, ⟨(102174681650256427 : ℚ) / 576460752303423488, (207721144523224709 : ℚ) / 1152921504606846976⟩, ⟨(103229236070617477 : ℚ) / 576460752303423488, (51914050962881635 : ℚ) / 288230376151711744⟩]
  outputBox := ![⟨(1593912638158403399 : ℚ) / 1152921504606846976, (1606022610155913379 : ℚ) / 1152921504606846976⟩, ⟨(198535250214143759 : ℚ) / 1152921504606846976, (201735636867330927 : ℚ) / 1152921504606846976⟩, ⟨(222958353392776737 : ℚ) / 1152921504606846976, (56063281066775529 : ℚ) / 288230376151711744⟩]
  transfer := KAMCoreIIPrecise.transfer169
  offsetRadius := (1847351882503 : ℚ) / 576460752303423488
  inputRadius := (1158633201704066365 : ℚ) / 576460752303423488
theorem tangent169_1_valid : DoubletonTangentSemantic.ResidualValid tangent169_1 := by
  exact ⟨by decide +kernel,by decide +kernel,by decide +kernel,by decide +kernel,
    by intro i; fin_cases i <;> decide +kernel⟩
end ABCFlow.KAMCoreIIOriginalBox
