/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State187
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box187 : Fin 2 → JetChecker.Box := ![![⟨(-155832446603 : ℚ) / 9007199254740992, (4986638292845 : ℚ) / 288230376151711744⟩, ⟨(-334481921843 : ℚ) / 144115188075855872, (668963843707 : ℚ) / 288230376151711744⟩, ⟨(-421532016907 : ℚ) / 288230376151711744, (1686128067589 : ℚ) / 1152921504606846976⟩], ![⟨(-109022133448849 : ℚ) / 1152921504606846976, (54511066726231 : ℚ) / 576460752303423488⟩, ⟨(-1667205791455 : ℚ) / 144115188075855872, (13337646331671 : ℚ) / 1152921504606846976⟩, ⟨(-4136806493797 : ℚ) / 576460752303423488, (4136806493793 : ℚ) / 576460752303423488⟩]]

def state187 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state187, box187⟩

end ABCFlow.Leg6Tangent.Q2
