/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-763393667185 : ℚ) / 1152921504606846976, (763393672881 : ℚ) / 1152921504606846976⟩, ⟨(-24349500783 : ℚ) / 576460752303423488, (24349500857 : ℚ) / 576460752303423488⟩, ⟨(-16645414729 : ℚ) / 576460752303423488, (16645414729 : ℚ) / 576460752303423488⟩], ![⟨(-12032687415197 : ℚ) / 1152921504606846976, (12032687414327 : ℚ) / 1152921504606846976⟩, ⟨(-3515705695 : ℚ) / 9007199254740992, (3515705695 : ℚ) / 9007199254740992⟩, ⟨(-13391133631 : ℚ) / 72057594037927936, (107129069047 : ℚ) / 576460752303423488⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state125, box125⟩

end ABCFlow.Leg6Tangent.Q0
