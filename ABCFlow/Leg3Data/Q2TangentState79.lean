/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-63489201525 : ℚ) / 1152921504606846976, (63489200803 : ℚ) / 1152921504606846976⟩, ⟨(-31000709363 : ℚ) / 1152921504606846976, (31000709351 : ℚ) / 1152921504606846976⟩, ⟨(-47884013345 : ℚ) / 1152921504606846976, (11971003337 : ℚ) / 288230376151711744⟩], ![⟨(-610286639967 : ℚ) / 1152921504606846976, (305143320021 : ℚ) / 576460752303423488⟩, ⟨(-278610908093 : ℚ) / 1152921504606846976, (69652727021 : ℚ) / 288230376151711744⟩, ⟨(-53618940683 : ℚ) / 144115188075855872, (107237881367 : ℚ) / 288230376151711744⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state79, box79⟩

end ABCFlow.Leg3Tangent.Q2
