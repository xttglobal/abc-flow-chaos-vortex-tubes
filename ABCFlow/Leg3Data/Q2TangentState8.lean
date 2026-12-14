/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State8
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box8 : Fin 2 → JetChecker.Box := ![![⟨(-61239 : ℚ) / 1152921504606846976, (30621 : ℚ) / 576460752303423488⟩, ⟨(-61071 : ℚ) / 1152921504606846976, (30535 : ℚ) / 576460752303423488⟩, ⟨(-10995 : ℚ) / 288230376151711744, (43979 : ℚ) / 1152921504606846976⟩], ![⟨(-16381219 : ℚ) / 1152921504606846976, (8190609 : ℚ) / 576460752303423488⟩, ⟨(-4106083 : ℚ) / 288230376151711744, (16424329 : ℚ) / 1152921504606846976⟩, ⟨(-5925787 : ℚ) / 576460752303423488, (11851573 : ℚ) / 1152921504606846976⟩]]

def state8 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state8, box8⟩

end ABCFlow.Leg3Tangent.Q2
