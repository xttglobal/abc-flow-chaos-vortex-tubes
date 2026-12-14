/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-709329969 : ℚ) / 1152921504606846976, (5541635 : ℚ) / 9007199254740992⟩, ⟨(-93538007 : ℚ) / 576460752303423488, (93538001 : ℚ) / 576460752303423488⟩, ⟨(-166631179 : ℚ) / 1152921504606846976, (41657795 : ℚ) / 288230376151711744⟩], ![⟨(-58867212381 : ℚ) / 1152921504606846976, (58867212063 : ℚ) / 1152921504606846976⟩, ⟨(-400530917 : ℚ) / 144115188075855872, (3204247335 : ℚ) / 1152921504606846976⟩, ⟨(-583781557 : ℚ) / 288230376151711744, (1167563113 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state53, box53⟩

end ABCFlow.Leg4Tangent.Q0
