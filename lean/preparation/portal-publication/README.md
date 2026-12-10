# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The contextuality degree of the two-qubit doily

## Original statement

    Work over the field $\mathbb F_2=\{0,1\}$ in $V_n=(\mathbb F_2^2)^n$. The points are the nonzero labels. For labels $u=(x_j,z_j)_{j=1}^n$ and $v=(x'_j,z'_j)_{j=1}^n$, the symplectic form is $B(u,v)=\sum_j(x_jz'_j+z_jx'_j)$. Let $\mathcal L_n$ be the family of isotropic lines $\{u,v,u+v\}$ with $u,v$ distinct and nonzero and $B(u,v)=0$.
    
    A label $v=(x_j,z_j)_{j=1}^n$ represents the canonical Pauli operator $P_v=\bigotimes_j i^{x_jz_j}X^{x_j}Z^{z_j}$, where $X$ flips a computational basis bit and $Z$ multiplies the basis state for a bit $b$ by $(-1)^b$. The symbol $I$ denotes the identity. For a context $D$ of commuting labels whose operators multiply to $\pm I$, define its sign bit $s(D)$ by $\prod_{q\in D}P_q=(-1)^{s(D)}I$. A binary assignment $f:V_n\setminus\{0\}\to\mathbb F_2$ gives $D$ the violation bit $e_D(f)=s(D)+\sum_{q\in D} f(q)$ in $\mathbb F_2$. The context is violated when this bit is $1$. The contextuality degree $d(C)$ of a family $C$ of such contexts is the minimum number of violations in $C$ over all binary assignments.
    
    For the full two-qubit isotropic line geometry, the generalized quadrangle known as the doily, $d(\mathcal L_2)=3$.

## Source or original work

    Mathesis: hexagon-perp-line-counterexamples, version 5.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23904467-counterexamples-to-saniga-et-al-s-line-subgeometry-conjecture-and-fourfold/blob/b0c855dc42a0431f9d3fb4a961b631d5d824ae80/versions/v5/manuscript/note.tex
    Statement location: quote_1: bytes 7885..7937 sha256 29ecde104c1555ee9ef743e90f8cc81e36012865fea7fb59d80a81ee741a744d; quote_2: bytes 7964..9001 sha256 115b62ed778972240f3b0ab311d88171f71d34da0f2aaee96ae9f9ba5ebb67a1
    Mathesis target: mathesis-papers/10.5281-zenodo.23904467-counterexamples-to-saniga-et-al-s-line-subgeometry-conjecture-and-fourfold/direct-a147301d455dd7c204eab8ab
    Source SHA-256: 7864f1940db12ba47360cb3d5c0e914fea8389edba9704bdf98ff3a9691b3276
    Target SHA-256: 86f474e63791067a35f2ff81eef18b61ff431b60c744d1afa64a509b26ec7abb
    Public package SHA-256: acd08b28b9f7a110701e9b63e746d30b18d12152ebd382f395bf8cb0f8bfa4d5

## Definitions and assumptions

    definitions: $V_n=(\mathbb F_2^2)^n$ with labels $(x_j,z_j)_j$, points the nonzero labels, and $B(u,v)=\sum_j(x_jz'_j+z_jx'_j)$. The family $\mathcal L_n$ consists of triples $\{u,v,u+v\}$ with $u,v$ distinct, nonzero and $B(u,v)=0$. The canonical operator is $P_v=\bigotimes_j i^{x_jz_j}X^{x_j}Z^{z_j}$. A line $\ell$ has bit $s(\ell)$ defined by $\prod_{q\in\ell}P_q=(-1)^{s(\ell)}I$. Its violation bit is $\sum_{q\in\ell}f(q)+s(\ell)$ in $\mathbb F_2$. The degree $d(C)$ is the minimum number of violated contexts of $C$ over all binary assignments.
    
    domains: The geometry has labels in $V_2$. Assignments are binary functions on its 15 nonzero labels.
    
    quantifiers: An unconditional equality of natural numbers, with minimization over all assignments in the definition.
    
    assumptions: The complete two-qubit isotropic line family with the canonical Pauli signs.
    
    boundaries: The entire 15-line doily is used, with all three canonical negative lines included.
    
    nonvacuity: The source lists all 15 lines and gives the zero assignment with three violations. Its ten odd grids force at least three.
    
    prerequisites: The Pauli multiplication identities, the ten-grid incidence count and the parity obstruction on a grid.
