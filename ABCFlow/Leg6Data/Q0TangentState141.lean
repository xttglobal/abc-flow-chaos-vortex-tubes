/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State141
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box141 : Fin 2 → JetChecker.Box := ![![⟨(-171740766619 : ℚ) / 288230376151711744, (686963068525 : ℚ) / 1152921504606846976⟩, ⟨(-45527463029 : ℚ) / 288230376151711744, (91054926121 : ℚ) / 576460752303423488⟩, ⟨(-209183384461 : ℚ) / 1152921504606846976, (26147923059 : ℚ) / 144115188075855872⟩], ![⟨(-7638385858819 : ℚ) / 1152921504606846976, (3819192929229 : ℚ) / 576460752303423488⟩, ⟨(-78660321025 : ℚ) / 72057594037927936, (1258565136395 : ℚ) / 1152921504606846976⟩, ⟨(-656317816575 : ℚ) / 576460752303423488, (1312635633147 : ℚ) / 1152921504606846976⟩]]

def state141 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state141, box141⟩

end ABCFlow.Leg6Tangent.Q0
