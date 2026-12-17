--------------------------- MODULE S01_E001_004 ---------------------------
(*
  Dedekind 1888, §1 Systeme von Elementen: Entries 001–004
  Guest specification in TLA+ (exhaustive finite-domain verification via TLC).
*)

CONSTANT Ding

ASSUME Ding # {}

\* =========================================================================
\* Entry 001: Ding, Leibniz agreement across properties, and distinctness
\* =========================================================================

Properties == SUBSET Ding

LeibnizAgree(a, b) == \A P \in Properties : (a \in P) <=> (b \in P)

Verschieden(a, b) == a # b

Entry001_DingIdentity ==
  /\ \A a, b \in Ding : (a = b) <=> LeibnizAgree(a, b)
  /\ \A a, b \in Ding : (a = b) => (b = a)
  /\ \A a, b, c \in Ding : ((a = b) /\ (b = c)) => (a = c)
  /\ \A a, b \in Ding :
       Verschieden(a, b) <=> (\E P \in Properties : (a \in P) /\ ~(b \in P))

ASSUME Entry001_DingIdentity

\* =========================================================================
\* Entry 002: Non-empty Systems, ZF set extensionality, and Singletons
\* =========================================================================

\* Dedekind explicitly excludes the empty system at the end of Entry 002.
Systems == (SUBSET Ding) \ {{}}

SysExtEq(S, T) == \A x \in Ding : (x \in S) <=> (x \in T)

Singleton(a) == {a}

Entry002_SystemsAndExtensionality ==
  /\ {} \notin Systems
  /\ \A S, T \in Systems : (S = T) <=> SysExtEq(S, T)
  /\ \A a \in Ding : Singleton(a) \in Systems
  /\ \A a, x \in Ding :
       /\ (x \in Singleton(a)) <=> (x = a)
       /\ Verschieden(x, a) => ~(x \in Singleton(a))

ASSUME Entry002_SystemsAndExtensionality

\* =========================================================================
\* Entry 003: Theil (part / subset), Ganzes (whole), and s \in S vs {s} \subseteq S
\* =========================================================================

Teil(A, S) == \A x \in Ding : (x \in A) => (x \in S)

Ganzes(S, A) == Teil(A, S)

\* Even in untyped ZF set theory, elementhood (s \in S) and singleton
\* inclusion (Singleton(s) \subseteq S) are distinct operations bridged here.
Entry003_TeilAndSingletonBridge ==
  /\ \A A, S \in Systems : Teil(A, S) <=> (A \subseteq S)
  /\ \A A, S \in Systems : Ganzes(S, A) <=> Teil(A, S)
  /\ \A s \in Ding, S \in Systems : (s \in S) <=> Teil(Singleton(s), S)

ASSUME Entry003_TeilAndSingletonBridge

\* =========================================================================
\* Entry 004: Satz (Zufolge 3 ist A Ʒ A)
\* =========================================================================

Entry004_TeilRefl == \A A \in Systems : Teil(A, A)

ASSUME Entry004_TeilRefl

=============================================================================
