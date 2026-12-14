/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State36
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-15855375 : ℚ) / 1152921504606846976, (7927665 : ℚ) / 576460752303423488⟩, ⟨(-3063395 : ℚ) / 576460752303423488, (6126767 : ℚ) / 1152921504606846976⟩, ⟨(-1215739 : ℚ) / 576460752303423488, (607869 : ℚ) / 288230376151711744⟩], ![⟨(-3131476267 : ℚ) / 1152921504606846976, (3131476249 : ℚ) / 1152921504606846976⟩, ⟨(-487489801 : ℚ) / 576460752303423488, (121872449 : ℚ) / 144115188075855872⟩, ⟨(-244129089 : ℚ) / 1152921504606846976, (122064545 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state36, box36⟩

end ABCFlow.Leg4Tangent.Q0
