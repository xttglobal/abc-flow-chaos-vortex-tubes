/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-73381820753 : ℚ) / 576460752303423488, (18345455035 : ℚ) / 144115188075855872⟩, ⟨(-55735739365 : ℚ) / 1152921504606846976, (55735739357 : ℚ) / 1152921504606846976⟩, ⟨(-25874060909 : ℚ) / 576460752303423488, (12937030455 : ℚ) / 288230376151711744⟩], ![⟨(-173105680449 : ℚ) / 144115188075855872, (1384845443721 : ℚ) / 1152921504606846976⟩, ⟨(-499290663603 : ℚ) / 1152921504606846976, (249645331797 : ℚ) / 576460752303423488⟩, ⟨(-463043089837 : ℚ) / 1152921504606846976, (231521544921 : ℚ) / 576460752303423488⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state84, box84⟩

end ABCFlow.Leg3Tangent.Q2
