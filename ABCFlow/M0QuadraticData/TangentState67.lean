/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State67
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-3471578021 : ℚ) / 36028797018963968, (6943155971 : ℚ) / 72057594037927936⟩, ⟨(-13380840601 : ℚ) / 144115188075855872, (107046724803 : ℚ) / 1152921504606846976⟩, ⟨(-92064469721 : ℚ) / 1152921504606846976, (23016117431 : ℚ) / 288230376151711744⟩], ![⟨(-341784027057 : ℚ) / 144115188075855872, (683568053653 : ℚ) / 288230376151711744⟩, ⟨(-923872472803 : ℚ) / 1152921504606846976, (923872472801 : ℚ) / 1152921504606846976⟩, ⟨(-196633976903 : ℚ) / 288230376151711744, (98316988451 : ℚ) / 144115188075855872⟩]]

def state67 : QuadraticTangentState := ⟨M0QuadraticTrace.state67, box67⟩

end ABCFlow.M0QuadraticTangentTrace
