/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State190
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box190 : Fin 2 → JetChecker.Box := ![![⟨(-5723310491257 : ℚ) / 288230376151711744, (5723310493025 : ℚ) / 288230376151711744⟩, ⟨(-327005443227 : ℚ) / 144115188075855872, (2616043545897 : ℚ) / 1152921504606846976⟩, ⟨(-1506889603 : ℚ) / 1125899906842624, (771527476719 : ℚ) / 576460752303423488⟩], ![⟨(-125050889772929 : ℚ) / 1152921504606846976, (31262722444263 : ℚ) / 288230376151711744⟩, ⟨(-6512848582689 : ℚ) / 576460752303423488, (13025697165407 : ℚ) / 1152921504606846976⟩, ⟨(-7564012158567 : ℚ) / 1152921504606846976, (7564012158561 : ℚ) / 1152921504606846976⟩]]

def state190 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state190, box190⟩

end ABCFlow.Leg6Tangent.Q2
