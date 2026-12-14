/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-237033 : ℚ) / 72057594037927936, (3792515 : ℚ) / 1152921504606846976⟩, ⟨(-1291019 : ℚ) / 576460752303423488, (1291009 : ℚ) / 576460752303423488⟩, ⟨(-640301 : ℚ) / 1152921504606846976, (640299 : ℚ) / 1152921504606846976⟩], ![⟨(-233082607 : ℚ) / 288230376151711744, (932330423 : ℚ) / 1152921504606846976⟩, ⟨(-601737845 : ℚ) / 1152921504606846976, (601737835 : ℚ) / 1152921504606846976⟩, ⟨(-112704907 : ℚ) / 1152921504606846976, (28176227 : ℚ) / 288230376151711744⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state30, box30⟩

end ABCFlow.Leg4Tangent.Q0
