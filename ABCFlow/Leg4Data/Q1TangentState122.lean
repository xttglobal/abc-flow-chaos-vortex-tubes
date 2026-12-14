/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-2533405785041 : ℚ) / 1152921504606846976, (2533405786703 : ℚ) / 1152921504606846976⟩, ⟨(-1040896288793 : ℚ) / 1152921504606846976, (1040896288817 : ℚ) / 1152921504606846976⟩, ⟨(-367134431117 : ℚ) / 1152921504606846976, (183567215563 : ℚ) / 576460752303423488⟩], ![⟨(-8641471844851 : ℚ) / 576460752303423488, (17282943687555 : ℚ) / 1152921504606846976⟩, ⟨(-6938508820199 : ℚ) / 1152921504606846976, (6938508820199 : ℚ) / 1152921504606846976⟩, ⟨(-2405956361365 : ℚ) / 1152921504606846976, (1202978180685 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state122, box122⟩

end ABCFlow.Leg4Tangent.Q1
