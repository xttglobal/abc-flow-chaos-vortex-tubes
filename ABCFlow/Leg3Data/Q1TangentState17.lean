/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-393979 : ℚ) / 1152921504606846976, (196995 : ℚ) / 576460752303423488⟩, ⟨(-297709 : ℚ) / 1152921504606846976, (74427 : ℚ) / 288230376151711744⟩, ⟨(-91391 : ℚ) / 1152921504606846976, (91393 : ℚ) / 1152921504606846976⟩], ![⟨(-106463159 : ℚ) / 1152921504606846976, (106463165 : ℚ) / 1152921504606846976⟩, ⟨(-80508191 : ℚ) / 1152921504606846976, (40254097 : ℚ) / 576460752303423488⟩, ⟨(-24479811 : ℚ) / 1152921504606846976, (24479811 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state17, box17⟩

end ABCFlow.Leg3Tangent.Q1
