/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State24
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box24 : Fin 2 → JetChecker.Box := ![![⟨(-162857 : ℚ) / 144115188075855872, (1302863 : ℚ) / 1152921504606846976⟩, ⟨(-1043407 : ℚ) / 1152921504606846976, (1043397 : ℚ) / 1152921504606846976⟩, ⟨(-198583 : ℚ) / 1152921504606846976, (198583 : ℚ) / 1152921504606846976⟩], ![⟨(-78698099 : ℚ) / 288230376151711744, (19674525 : ℚ) / 72057594037927936⟩, ⟨(-125889487 : ℚ) / 576460752303423488, (251778975 : ℚ) / 1152921504606846976⟩, ⟨(-43684667 : ℚ) / 1152921504606846976, (43684667 : ℚ) / 1152921504606846976⟩]]

def state24 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state24, box24⟩

end ABCFlow.Leg2Tangent.Q0
