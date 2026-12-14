/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-284081 : ℚ) / 288230376151711744, (1136327 : ℚ) / 1152921504606846976⟩, ⟨(-910753 : ℚ) / 1152921504606846976, (910771 : ℚ) / 1152921504606846976⟩, ⟨(-43405 : ℚ) / 288230376151711744, (43405 : ℚ) / 288230376151711744⟩], ![⟨(-313059583 : ℚ) / 1152921504606846976, (156529787 : ℚ) / 576460752303423488⟩, ⟨(-125293783 : ℚ) / 576460752303423488, (250587547 : ℚ) / 1152921504606846976⟩, ⟨(-43556353 : ℚ) / 1152921504606846976, (43556351 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state24, box24⟩

end ABCFlow.Leg4Tangent.Q1
