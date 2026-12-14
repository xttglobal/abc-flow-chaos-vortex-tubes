/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-11766353979 : ℚ) / 1152921504606846976, (11766353637 : ℚ) / 1152921504606846976⟩, ⟨(-16947365347 : ℚ) / 1152921504606846976, (8473682671 : ℚ) / 576460752303423488⟩, ⟨(-7276596029 : ℚ) / 576460752303423488, (113696813 : ℚ) / 9007199254740992⟩], ![⟨(-45078779851 : ℚ) / 288230376151711744, (2817423759 : ℚ) / 18014398509481984⟩, ⟨(-153719259449 : ℚ) / 1152921504606846976, (153719259461 : ℚ) / 1152921504606846976⟩, ⟨(-131123298479 : ℚ) / 1152921504606846976, (8195206155 : ℚ) / 72057594037927936⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state69, box69⟩

end ABCFlow.Leg3Tangent.Q0
