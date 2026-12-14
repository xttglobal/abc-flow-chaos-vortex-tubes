/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-569561886715 : ℚ) / 1152921504606846976, (71195235887 : ℚ) / 144115188075855872⟩, ⟨(-555293502523 : ℚ) / 1152921504606846976, (277646751251 : ℚ) / 576460752303423488⟩, ⟨(-316334438127 : ℚ) / 1152921504606846976, (158167219049 : ℚ) / 576460752303423488⟩], ![⟨(-2231275694537 : ℚ) / 576460752303423488, (4462551388161 : ℚ) / 1152921504606846976⟩, ⟨(-4124446376521 : ℚ) / 1152921504606846976, (2062223188247 : ℚ) / 576460752303423488⟩, ⟨(-287705416813 : ℚ) / 144115188075855872, (2301643334453 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state115, box115⟩

end ABCFlow.Leg3Tangent.Q3
