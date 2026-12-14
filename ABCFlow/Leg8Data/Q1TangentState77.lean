/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-32552446669 : ℚ) / 576460752303423488, (65104893397 : ℚ) / 1152921504606846976⟩, ⟨(-42436309061 : ℚ) / 1152921504606846976, (42436309065 : ℚ) / 1152921504606846976⟩, ⟨(-27235302299 : ℚ) / 576460752303423488, (54470604599 : ℚ) / 1152921504606846976⟩], ![⟨(-255744048777 : ℚ) / 576460752303423488, (511488097951 : ℚ) / 1152921504606846976⟩, ⟨(-308245151027 : ℚ) / 1152921504606846976, (19265321939 : ℚ) / 72057594037927936⟩, ⟨(-98473089525 : ℚ) / 288230376151711744, (196946179057 : ℚ) / 576460752303423488⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state77, box77⟩

end ABCFlow.Leg8Tangent.Q1
