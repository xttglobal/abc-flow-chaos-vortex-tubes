/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State44
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-61388093 : ℚ) / 576460752303423488, (61388065 : ℚ) / 576460752303423488⟩, ⟨(-14230459 : ℚ) / 576460752303423488, (28460911 : ℚ) / 1152921504606846976⟩, ⟨(-9641703 : ℚ) / 576460752303423488, (19283407 : ℚ) / 1152921504606846976⟩], ![⟨(-13689527079 : ℚ) / 1152921504606846976, (3422381819 : ℚ) / 288230376151711744⟩, ⟨(-1671847455 : ℚ) / 1152921504606846976, (835923733 : ℚ) / 576460752303423488⟩, ⟨(-85403413 : ℚ) / 144115188075855872, (341613653 : ℚ) / 576460752303423488⟩]]

def state44 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state44, box44⟩

end ABCFlow.Leg7Tangent.Q3
