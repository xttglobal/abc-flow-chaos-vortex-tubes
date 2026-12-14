/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-3005721771 : ℚ) / 1152921504606846976, (3005720757 : ℚ) / 1152921504606846976⟩, ⟨(-693891945 : ℚ) / 576460752303423488, (1387783887 : ℚ) / 1152921504606846976⟩, ⟨(-1208143525 : ℚ) / 1152921504606846976, (604071763 : ℚ) / 576460752303423488⟩], ![⟨(-128781139633 : ℚ) / 1152921504606846976, (128781138911 : ℚ) / 1152921504606846976⟩, ⟨(-15054543629 : ℚ) / 1152921504606846976, (15054543627 : ℚ) / 1152921504606846976⟩, ⟨(-12687157085 : ℚ) / 1152921504606846976, (12687157085 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state58, box58⟩

end ABCFlow.Leg2Tangent.Q1
