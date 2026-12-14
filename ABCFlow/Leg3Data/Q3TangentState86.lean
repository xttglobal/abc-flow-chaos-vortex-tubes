/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-197433400687 : ℚ) / 1152921504606846976, (24679175163 : ℚ) / 144115188075855872⟩, ⟨(-61868700993 : ℚ) / 1152921504606846976, (30934350503 : ℚ) / 576460752303423488⟩, ⟨(-22946704537 : ℚ) / 576460752303423488, (22946704531 : ℚ) / 576460752303423488⟩], ![⟨(-1858918268431 : ℚ) / 1152921504606846976, (464729566715 : ℚ) / 288230376151711744⟩, ⟨(-277256464613 : ℚ) / 576460752303423488, (554512929241 : ℚ) / 1152921504606846976⟩, ⟨(-410901403441 : ℚ) / 1152921504606846976, (410901403419 : ℚ) / 1152921504606846976⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state86, box86⟩

end ABCFlow.Leg3Tangent.Q3
