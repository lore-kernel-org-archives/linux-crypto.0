Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499523;
	b=XgVnBq54CjhnNfWm1iUqUl9tOcuMRQUR+x+MFxdb0lj9+ChDqGROK5PsrdbPKJ+rk02t
	 TgbdXPBpio/HiP/tXEmHpmiv4undffduBIx6yY6mJc/CF/oKCZMsyA1pP226A58OdfAZq
	 TMHSkePMcge8sIdOA9Lavogti49ZHFZGbNzm+E6EvTQClzEiIjzJHztqnIKoxfAp+ovmU
	 B7c27Z5bBV+ESHVgAA1dmnvVvXPhsq3fwkcLA3wpwwVQmlYbCZJky7fWQF0mgKi8ntEVg
	 WwrgdEYQSYT3szliWHigIWGM6Syvz4spiV0EWb+8fKk2CEHnD0UN8yyTATZ12QjsGhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8ccHgIFpcyAndnamvJNhhGp9kVMOideq4RNZN3rKdhA=;
	b=TWepgLLUHa3RPNKsCmHXMGSpOHO8dcinkkwyyQN6K0iIRwff0Rou4Dlt+Bf7a2E2Scod
	 XOGubSWTzogcxwj1uS7Rk/yir3X6XAvkOy9TYktDoveXgG9FEJF/90JgREUv7AF6ggroa
	 FdXlr9yHnhrlqXM5VXn1YAQjJMT+9xOSGe36AqSvNGFcn37e+vTIOQ+rkRCH9QZPcAW/9
	 8ktJjeu4ElOJvY8DOI1GfKY8rHvBnIBKAhx8vsACES37EMTwYEAtaAOp6jVJfhDAVWCBX
	 xK3sX2rZ7zUIFU5zYvq3/1/Yu3u7v1ZOy40hqJPJaS9yxjkFGG2EAPQ/k8UQdQ9mMxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dATlFcQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16E0606A32C
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dATlFcQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50F941F01564;
	Thu, 17 Dec 2026 09:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499523;
	bh=8ccHgIFpcyAndnamvJNhhGp9kVMOideq4RNZN3rKdhA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dATlFcQdxV5ldQYLSvfDrqOKyzOgHbCJGjHImV33T8KZWQ1tiAEaWZvYOJB7G8fgz
	 N35fb48+h1XfY0BdaxuRaKay5rxY/HF6sYNBuAid3SE2PEJ9IzkQoTrX7LQbLKyw9D
	 2FWJlw4JD25Nk1hl45pzftPCen3Mu73G59oPFJKsQJ8ZWPED4Vzd4a+PGv7TRc6s6u
	 V+eTyg07Vndatrvjs9rysq1vFKtSHGz6GByP96XWgzSp6VuC2hzAsNV/ylH0E63gG1
	 seeyqC5XO/dxIvT+rDL8jdvEPOHoU0HXu3ZdRD0xl2WSruQFiRDYIFR49cpJmO2f9S
	 uMCQpCuRoDsMg==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 1/3] lib/crypto: x86/aes-gcm: Clean up comments and names in AES-NI code
Date: Thu, 17 Dec 2026 01:24:51 -0800
Message-ID: <20261217092453.208122-2-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217092453.208122-1-ebiggers@kernel.org>
References: <20261217092453.208122-1-ebiggers@kernel.org>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The AES-GCM assembly files were written at slightly different times and
a while before their integration into lib/crypto/ and the addition of a
new gf128hash file paired with each one.  As a result there are some
minor inconsistencies in the code, naming, and comments (between
aes-gcm-*.S and gf128hash-*.S, and also within aes-gcm-*.S themselves).

Without making any change to the generated object code, do a pass to
correct inaccurate, outdated, or inconsistent comments and names in
aes-gcm-aesni-x86_64.S and its declarations in aes.h:

- Switch from GHASH's x^64 convention to POLYVAL's x^-64 convention,
  matching gf128hash-pclmul.S and struct gf128hash_key_x86.  Rename
  OFFSETOF_H_TIMES_X64, a_times_x64, and H_POW1_X64 to *_XM64.

- Refer to gf128hash-pclmul.S for the GHASH math and reduction, and
  adopt its POLYVAL notation and terminology (dot(), M_0..M_7, .Lgfpoly,
  and 1-step/2-step reduction).

- Fix the CPU feature prerequisite comment to note that *_aesni_avx
  still needs SSE4.1 because not all instructions are VEX-encoded.

- Document exact distinct-register requirements and clobbers for the
  non-AVX fallback and GHASH macros.

- Document that _load_partial_block and _store_partial_block support up
  to 16 bytes, and pass the temporary registers to _store_partial_block
  explicitly like _load_partial_block and aes-gcm-vaes-avx2.S do.

- Add OFFSETOFEND_H_POWERS and use it to load H^1, and document the
  rodata constants and struct gf128hash_key_x86 layout.

- Standardize parameter names (len, ad_len, data_len, including in
  aes.h), prototype comments, terminology, and formatting.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/x86/aes-gcm-aesni-x86_64.S | 245 ++++++++++++++------------
 lib/crypto/x86/aes.h                  |  15 +-
 2 files changed, 143 insertions(+), 117 deletions(-)

diff --git a/lib/crypto/x86/aes-gcm-aesni-x86_64.S b/lib/crypto/x86/aes-gcm-aesni-x86_64.S
index a385ca3372e59..616d5306e48af 100644
--- a/lib/crypto/x86/aes-gcm-aesni-x86_64.S
+++ b/lib/crypto/x86/aes-gcm-aesni-x86_64.S
@@ -57,12 +57,14 @@
 // implementation does *not* use 256-bit vectors, as AES is not supported on
 // 256-bit vectors until the VAES feature (which this file doesn't target).
 //
-// The specific CPU feature prerequisites are AES-NI and PCLMULQDQ, plus SSE4.1
-// for the *_aesni functions or AVX for the *_aesni_avx ones.  (But it seems
-// there are no CPUs that support AES-NI without also PCLMULQDQ and SSE4.1.)
+// The specific CPU feature prerequisites are AES-NI, PCLMULQDQ, and SSE4.1,
+// plus AVX for the *_aesni_avx functions.  (Note that *_aesni_avx doesn't
+// VEX-encode all instructions, so it still uses legacy SSE4.1 instructions.
+// In practice every CPU with AES-NI also has PCLMULQDQ and SSE4.1.)
 //
-// The design generally follows that of aes-gcm-vaes-avx512.S, and that file is
-// more thoroughly commented.  This file has the following notable changes:
+// The design generally follows that of aes-gcm-vaes-avx512.S, while
+// gf128hash-pclmul.S documents the GHASH math.  Relative to
+// aes-gcm-vaes-avx512.S, this file has the following notable changes:
 //
 //    - The vector length is fixed at 128-bit, i.e. xmm registers.  This means
 //      there is only one AES block (and GHASH block) per register.
@@ -113,47 +115,62 @@
 //
 //      An additional 0.25 pclmulqdq per block (2 per 8 blocks) could be
 //      saved by using a multiplication-less reduction method.  We don't do that
-//      because it would require a large number of shift and xor instructions,
+//      because it would require a large number of shift and XOR instructions,
 //      making it less worthwhile and likely harmful on newer CPUs.
 //
 //      It does make sense to sometimes use a different reduction optimization
-//      that saves a pclmulqdq, though: precompute the hash key times x^64, and
-//      multiply the low half of the data block by the hash key with the extra
-//      factor of x^64.  This eliminates one step of the reduction.  However,
-//      this is incompatible with Karatsuba multiplication.  Therefore, for
-//      multi-block processing we use Karatsuba multiplication with a regular
-//      reduction.  For single-block processing, we use the x^64 optimization.
+//      that saves a pclmulqdq, though: precompute H^1 * x^-64 mod G(x) (in
+//      POLYVAL's representation; see gf128hash-pclmul.S), and multiply the low
+//      half of the data block by it.  This eliminates one step of the
+//      reduction.  However, this is incompatible with Karatsuba
+//      multiplication.  Therefore, for multi-block processing we use Karatsuba
+//      multiplication with a 2-step reduction.  For single-block processing,
+//      we use the 1-step reduction with H^1 * x^-64.
 
 #include <linux/linkage.h>
 
 .section .rodata
 .p2align 4
+
+	// pshufb mask that reverses the order of the bytes in a 16-byte block
 .Lbswap_mask:
-	.octa   0x000102030405060708090a0b0c0d0e0f
+	.octa	0x000102030405060708090a0b0c0d0e0f
+
+	// (G(x) - x^128 - 1) / x^64 = x^63 + x^62 + x^57, the constant used to
+	// multiply by x^-64 mod G(x)
 .Lgfpoly:
 	.quad	0xc200000000000000
+
+	// Counter increment (1 AES block)
 .Lone:
 	.quad	1
+
 	// Loading 16 bytes from '.Lzeropad_mask + 16 - len' produces a mask of
 	// 'len' 0xff bytes and the rest zeroes.
 .Lzeropad_mask:
 	.octa	0xffffffffffffffffffffffffffffffff
 	.octa	0
+
+	// Big-endian 1, for constructing J_0 = nonce || be32(1).
 .Lbe_one:
 	.long	0x01000000
 
-// Offsets in struct aes_gcm_key
+// Offsets in struct aes_gcm_key, using the 8-power non-permuted layout of
+// key->ghash.k: h_powers[0..7] holds H^8..H^1, h_powers_xored[i] holds the XOR
+// of the two 64-bit halves of h_powers[i], and h_times_xm64 holds
+// H^1 * x^-64 mod G(x).
 #define OFFSETOF_AESKEYLEN	0
 #define OFFSETOF_AESROUNDKEYS	16
 #define OFFSETOF_H_POWERS_XORED	(256 + 0)
 #define OFFSETOF_H_POWERS	(256 + 128)
-#define OFFSETOF_H_TIMES_X64	(256 + 304)
+#define OFFSETOFEND_H_POWERS	(256 + 256)
+#define OFFSETOF_H_TIMES_XM64	(256 + 304)
 #define OFFSETOF_AUTHTAG_LEN	(256 + 320)
 
 .text
 
 // Do a vpclmulqdq, or fall back to a movdqa and a pclmulqdq.  The fallback
-// assumes that all operands are distinct and that any mem operand is aligned.
+// assumes that \src1 and \dst are distinct registers.
 .macro	_vpclmulqdq	imm, src1, src2, dst
 .if USE_AVX
 	vpclmulqdq	\imm, \src1, \src2, \dst
@@ -164,7 +181,7 @@
 .endm
 
 // Do a vpshufb, or fall back to a movdqa and a pshufb.  The fallback assumes
-// that all operands are distinct and that any mem operand is aligned.
+// that \src1 and \dst are distinct registers.
 .macro	_vpshufb	src1, src2, dst
 .if USE_AVX
 	vpshufb		\src1, \src2, \dst
@@ -175,7 +192,7 @@
 .endm
 
 // Do a vpand, or fall back to a movdqu and a pand.  The fallback assumes that
-// all operands are distinct.
+// \src2 and \dst are distinct registers.
 .macro	_vpand		src1, src2, dst
 .if USE_AVX
 	vpand		\src1, \src2, \dst
@@ -227,13 +244,13 @@
 .endif
 .endm
 
-// Load 1 <= %ecx <= 15 bytes from the pointer \src into the xmm register \dst
+// Load 1 <= %ecx <= 16 bytes from the pointer \src into the xmm register \dst
 // and zeroize any remaining bytes.  Clobbers %rax, %rcx, and \tmp{64,32}.
 .macro	_load_partial_block	src, dst, tmp64, tmp32
 	sub		$8, %ecx		// LEN - 8
 	jle		.Lle8\@
 
-	// Load 9 <= LEN <= 15 bytes.
+	// Load 9 <= LEN <= 16 bytes.
 	movq		(\src), \dst		// Load first 8 bytes
 	mov		(\src, %rcx), %rax	// Load last 8 bytes
 	neg		%ecx
@@ -266,18 +283,18 @@
 .Ldone\@:
 .endm
 
-// Store 1 <= %ecx <= 15 bytes from the xmm register \src to the pointer \dst.
-// Clobbers %rax, %rcx, and %rsi.
-.macro	_store_partial_block	src, dst
+// Store 1 <= %ecx <= 16 bytes from the xmm register \src to the pointer \dst.
+// Clobbers %rax, %rcx, and \tmp{64,32}.
+.macro	_store_partial_block	src, dst, tmp64, tmp32
 	sub		$8, %ecx		// LEN - 8
 	jl		.Llt8\@
 
-	// Store 8 <= LEN <= 15 bytes.
+	// Store 8 <= LEN <= 16 bytes.
 	pextrq		$1, \src, %rax
-	mov		%ecx, %esi
+	mov		%ecx, \tmp32
 	shl		$3, %ecx
 	ror		%cl, %rax
-	mov		%rax, (\dst, %rsi)	// Store last LEN - 8 bytes
+	mov		%rax, (\dst, \tmp64)	// Store last LEN - 8 bytes
 	movq		\src, (\dst)		// Store first 8 bytes
 	jmp		.Ldone\@
 
@@ -287,10 +304,10 @@
 
 	// Store 4 <= LEN <= 7 bytes.
 	pextrd		$1, \src, %eax
-	mov		%ecx, %esi
+	mov		%ecx, \tmp32
 	shl		$3, %ecx
 	ror		%cl, %eax
-	mov		%eax, (\dst, %rsi)	// Store last LEN - 4 bytes
+	mov		%eax, (\dst, \tmp64)	// Store last LEN - 4 bytes
 	movd		\src, (\dst)		// Store first 4 bytes
 	jmp		.Ldone\@
 
@@ -305,31 +322,33 @@
 .Ldone\@:
 .endm
 
-// Do one step of GHASH-multiplying \a by \b and storing the reduced product in
-// \b.  To complete all steps, this must be invoked with \i=0 through \i=9.
-// \a_times_x64 must contain \a * x^64 in reduced form, \gfpoly must contain the
-// .Lgfpoly constant, and \t0-\t1 must be temporary registers.
-.macro	_ghash_mul_step	i, a, a_times_x64, b, gfpoly, t0, t1
+// Do one step of setting \b = dot(\a, \b) (POLYVAL multiplication; see
+// gf128hash-pclmul.S), using the 1-step reduction.  \a_times_xm64 must contain
+// \a * x^-64 mod G(x), \gfpoly must contain .Lgfpoly in its low qword, and \t0
+// and \t1 are temporary registers.  All register operands must be distinct and
+// must be preserved across steps.  To complete all steps, this must be invoked
+// with \i=0 through \i=9.
+.macro	_ghash_mul_step	i, a, a_times_xm64, b, gfpoly, t0, t1
 
-	// MI = (a_L * b_H) + ((a*x^64)_L * b_L)
+	// MI = (a_L * b_H) + ((a*x^-64)_L * b_L)
 .if \i == 0
 	_vpclmulqdq	$0x01, \a, \b, \t0
 .elseif \i == 1
-	_vpclmulqdq	$0x00, \a_times_x64, \b, \t1
+	_vpclmulqdq	$0x00, \a_times_xm64, \b, \t1
 .elseif \i == 2
 	pxor		\t1, \t0
 
-	// HI = (a_H * b_H) + ((a*x^64)_H * b_L)
+	// HI = (a_H * b_H) + ((a*x^-64)_H * b_L)
 .elseif \i == 3
 	_vpclmulqdq	$0x11, \a, \b, \t1
 .elseif \i == 4
-	pclmulqdq	$0x10, \a_times_x64, \b
+	pclmulqdq	$0x10, \a_times_xm64, \b
 .elseif \i == 5
 	pxor		\t1, \b
-.elseif \i == 6
 
 	// Fold MI into HI.
-	pshufd		$0x4e, \t0, \t1		// Swap halves of MI
+.elseif \i == 6
+	pshufd		$0x4e, \t0, \t1		// MI_H + MI_L * x^64
 .elseif \i == 7
 	pclmulqdq	$0x00, \gfpoly, \t0	// MI_L*(x^63 + x^62 + x^57)
 .elseif \i == 8
@@ -339,10 +358,11 @@
 .endif
 .endm
 
-// GHASH-multiply \a by \b and add the unreduced product to \lo, \mi, and \hi.
-// This does Karatsuba multiplication and must be paired with _ghash_reduce.  On
-// the first call, \lo, \mi, and \hi must be zero.  \a_xored must contain the
-// two halves of \a XOR'd together, i.e. a_L + a_H.  \b is clobbered.
+// Carryless-multiply \a by \b and add the unreduced product to \lo, \mi, and
+// \hi.  This does Karatsuba multiplication and must be paired with
+// _ghash_reduce.  On the first call, \lo, \mi, and \hi must be zero.  \a_xored
+// must contain the two halves of \a XOR'd together, i.e. a_L + a_H.  Clobbers
+// \b and \t0.  All operands must be distinct registers.
 .macro	_ghash_mul_noreduce	a, a_xored, b, lo, mi, hi, t0
 
 	// LO += a_L * b_L
@@ -363,7 +383,9 @@
 .endm
 
 // Reduce the product from \lo, \mi, and \hi, and store the result in \dst.
-// This assumes that _ghash_mul_noreduce was used.
+// This assumes that _ghash_mul_noreduce was used.  Clobbers \lo, \mi, and
+// \t0.  All operands must be distinct registers.  See gf128hash-pclmul.S for
+// the explanation of the reduction.
 .macro	_ghash_reduce	lo, mi, hi, dst, t0
 
 	movq		.Lgfpoly(%rip), \t0
@@ -387,14 +409,16 @@
 
 // Do the first step of the GHASH update of a set of 8 ciphertext blocks.
 //
-// The whole GHASH update does:
+// After byte-reversing the ciphertext blocks into M_0..M_7, the whole GHASH
+// update does:
 //
-//	GHASH_ACC = (blk0+GHASH_ACC)*H^8 + blk1*H^7 + blk2*H^6 + blk3*H^5 +
-//				blk4*H^4 + blk5*H^3 + blk6*H^2 + blk7*H^1
+//	GHASH_ACC = dot(M_0 + GHASH_ACC, H^8) + dot(M_1, H^7) +
+//		    dot(M_2, H^6) + dot(M_3, H^5) + dot(M_4, H^4) +
+//		    dot(M_5, H^3) + dot(M_6, H^2) + dot(M_7, H^1)
 //
 // This macro just does the first step: it does the unreduced multiplication
-// (blk0+GHASH_ACC)*H^8 and starts gathering the unreduced product in the xmm
-// registers LO, MI, and GHASH_ACC a.k.a. HI.  It also zero-initializes the
+// (M_0 + GHASH_ACC) * H^8 and starts gathering the unreduced product in the
+// xmm registers LO, MI, and GHASH_ACC a.k.a. HI.  It also zero-initializes the
 // inner block counter in %rax, which is a value that counts up by 8 for each
 // block in the set of 8 and is used later to index by 8*blknum and 16*blknum.
 //
@@ -402,7 +426,7 @@
 // _ghash_update_continue_8x use Karatsuba multiplication instead of schoolbook
 // multiplication.  See the file comment for more details about this choice.
 //
-// Both macros expect the ciphertext blocks blk[0-7] to be available at DST if
+// Both macros expect the 8 ciphertext blocks to be available at DST if
 // encrypting, or SRC if decrypting.  They also expect the precomputed hash key
 // powers H^i and their XOR'd-together halves to be available in the struct
 // pointed to by KEY.  Both macros clobber TMP[0-2].
@@ -411,10 +435,10 @@
 	// Initialize the inner block counter.
 	xor		%eax, %eax
 
-	// Load the highest hash key power, H^8.
+	// Load the highest key power, H^8.
 	movdqu		OFFSETOF_H_POWERS(KEY), TMP0
 
-	// Load the first ciphertext block and byte-reflect it.
+	// Load the first ciphertext block and byte-reverse it.
 .if \enc
 	movdqu		(DST), TMP1
 .else
@@ -442,15 +466,15 @@
 .endm
 
 // Continue the GHASH update of 8 ciphertext blocks as described above by doing
-// an unreduced multiplication of the next ciphertext block by the next lowest
+// an unreduced multiplication of the next ciphertext block by the next lower
 // key power and accumulating the result into LO, MI, and GHASH_ACC a.k.a. HI.
-.macro	_ghash_update_continue_8x enc
+.macro	_ghash_update_continue_8x	enc
 	add		$8, %eax
 
-	// Load the next lowest key power.
+	// Load the next lower key power.
 	movdqu		OFFSETOF_H_POWERS(KEY,%rax,2), TMP0
 
-	// Load the next ciphertext block and byte-reflect it.
+	// Load the next ciphertext block and byte-reverse it.
 .if \enc
 	movdqu		(DST,%rax,2), TMP1
 .else
@@ -539,28 +563,26 @@
 .endr
 .endm
 
-// void aes_gcm_{enc,dec}_update_##suffix(u8 *dst, const u8 *src,
-//					  size_t datalen,
-//					  struct polyval_elem *ghash_acc,
-//					  const __be32 ctr32[4],
-//					  const struct aes_gcm_key *key);
+// void aes_gcm_{enc,dec}_update_aesni{,_avx}(u8 *dst, const u8 *src,
+//					      size_t len,
+//					      struct polyval_elem *ghash_acc,
+//					      const __be32 ctr32[4],
+//					      const struct aes_gcm_key *key);
 //
 // This macro generates a GCM encryption or decryption update function with the
-// above prototype (with \enc selecting which one).
+// above prototype (with \enc selecting which one).  The function computes the
+// next portion of the CTR keystream, XORs it with @len bytes from @src, and
+// writes the resulting encrypted or decrypted data to @dst.  It also updates
+// the GHASH accumulator @ghash_acc using the next @len ciphertext bytes.
 //
-// This function computes the next portion of the CTR keystream, XOR's it with
-// |datalen| bytes from |src|, and writes the resulting encrypted or decrypted
-// data to |dst|.  It also updates the GHASH accumulator |ghash_acc| using the
-// next |datalen| ciphertext bytes.
-//
-// |datalen| must be a multiple of 16, except on the last call where it can be
-// any length.  The caller must do any buffering needed to ensure this.  Both
+// @len must be a multiple of 16, except on the last call where it can be any
+// length.  The caller must do any buffering needed to ensure this.  Both
 // in-place and out-of-place en/decryption are supported.
 //
-// |ctr32| must give the current counter in big-endian format.  This function
-// loads the counter from |ctr32| and increments the loaded counter as needed,
-// but it does *not* store the updated counter back to |ctr32|.  The caller must
-// update |ctr32| if any more data segments follow.  Internally, only the low
+// @ctr32 must give the current counter in big-endian format.  This function
+// loads the counter from @ctr32 and increments the loaded counter as needed,
+// but it does *not* store the updated counter back to @ctr32.  The caller must
+// update @ctr32 if any more data segments follow.  Internally, only the low
 // 32-bit word of the counter is incremented, following the GCM standard.
 .macro	_aes_gcm_update	enc
 
@@ -589,7 +611,7 @@
 	.set	MI,		%xmm4	// Middle part of unreduced product
 	.set	GHASH_ACC,	%xmm5	// GHASH accumulator; in main loop also
 					// the high part of unreduced product
-	.set	BSWAP_MASK,	%xmm6	// Shuffle mask for reflecting bytes
+	.set	BSWAP_MASK,	%xmm6	// Shuffle mask for reversing bytes
 	.set	LE_CTR,		%xmm7	// Little-endian counter value
 	.set	AESDATA0,	%xmm8
 	.set	AESDATA1,	%xmm9
@@ -654,7 +676,7 @@
 	movdqu		(RNDKEY_PTR), TMP0
 	add		$16, RNDKEY_PTR
 	_aesenc_8x	TMP0
-	_ghash_update_begin_8x \enc
+	_ghash_update_begin_8x	\enc
 
 	// Do 7 more rounds of AES, and continue the GHASH update by doing the
 	// unreduced multiplication for the remaining ciphertext blocks.
@@ -663,7 +685,7 @@
 	movdqu		(RNDKEY_PTR), TMP0
 	add		$16, RNDKEY_PTR
 	_aesenc_8x	TMP0
-	_ghash_update_continue_8x \enc
+	_ghash_update_continue_8x	\enc
 	cmp		$7*8, %eax
 	jne		1b
 
@@ -831,7 +853,7 @@
 	// source data block and store the resulting en/decrypted data to DST.
 	pxor		TMP0, LE_CTR
 	mov		DATALEN32, %ecx
-	_store_partial_block	LE_CTR, DST
+	_store_partial_block	LE_CTR, DST, %rsi, %esi
 	mov		RNDKEYLAST_PTR, GHASH_ACC_PTR
 
 	// If encrypting, zero-pad the final ciphertext block for GHASH.  (If
@@ -858,36 +880,35 @@
 	RET
 .endm
 
-// void aes_gcm_enc_final_##suffix(const struct aes_gcm_key *key,
-//				   const u8 nonce[12],
-//				   const struct polyval_elem *ghash_acc,
-//				   u64 total_aadlen, u64 total_datalen,
-//				   u8 *authtag);
-// bool aes_gcm_dec_final_##suffix(const struct aes_gcm_key *key,
-//				   const u8 nonce[12],
-//				   const struct polyval_elem *ghash_acc,
-//				   u64 total_aadlen, u64 total_datalen,
-//				   const u8 *authtag);
+// void aes_gcm_enc_final_aesni{,_avx}(const struct aes_gcm_key *key,
+//				       const u8 nonce[12],
+//				       const struct polyval_elem *ghash_acc,
+//				       u64 ad_len, u64 data_len, u8 *authtag);
+// bool aes_gcm_dec_final_aesni{,_avx}(const struct aes_gcm_key *key,
+//				       const u8 nonce[12],
+//				       const struct polyval_elem *ghash_acc,
+//				       u64 ad_len, u64 data_len,
+//				       const u8 *authtag);
 //
 // This macro generates one of the above two functions (with \enc selecting
 // which one).  Both functions finish computing the GCM authentication tag by
 // updating GHASH with the lengths block and encrypting the GHASH accumulator.
-// |total_aadlen| and |total_datalen| must be the total length of the additional
-// authenticated data and the en/decrypted data in bytes, respectively.
+// @ad_len and @data_len must be the total length of the associated data and the
+// en/decrypted data in bytes, respectively.
 //
 // The encryption function then stores the computed authentication tag to
-// |authtag|.  The decryption function instead loads the expected authentication
-// tag (the one that was transmitted) from |authtag|, compares it to the
-// computed tag in constant time, and returns true if and only if they match.
-// In both cases the length of the tag is |key->authtag_len| bytes.
+// @authtag.  The decryption function instead loads the expected authentication
+// tag (the one that was transmitted) from @authtag, compares it to the computed
+// tag in constant time, and returns true if and only if they match.  In both
+// cases the length of the tag is @key->authtag_len bytes.
 .macro	_aes_gcm_final	enc
 
 	// Function arguments
 	.set	KEY,		%rdi
 	.set	NONCE_PTR,	%rsi
 	.set	GHASH_ACC_PTR,	%rdx
-	.set	TOTAL_AADLEN,	%rcx
-	.set	TOTAL_DATALEN,	%r8
+	.set	AD_LEN,		%rcx
+	.set	DATA_LEN,	%r8
 	.set	TAG,		%r9
 
 	// Additional local variables.
@@ -898,7 +919,7 @@
 	.set	TAGLEN64,	%r11
 	.set	GHASH_ACC,	%xmm4
 	.set	H_POW1,		%xmm5	// H^1
-	.set	H_POW1_X64,	%xmm6	// H^1 * x^64
+	.set	H_POW1_XM64,	%xmm6	// H^1 * x^-64
 	.set	GFPOLY,		%xmm7
 	.set	BSWAP_MASK,	%xmm8
 
@@ -912,14 +933,22 @@
 	pinsrd		$2, 8(NONCE_PTR), %xmm0
 	pinsrd		$3, .Lbe_one(%rip), %xmm0
 
-	// Build the lengths block and XOR it into the GHASH accumulator.
-	movq		TOTAL_DATALEN, GHASH_ACC
-	pinsrq		$1, TOTAL_AADLEN, GHASH_ACC
+	// Build the lengths block and XOR it with the GHASH accumulator.
+	// Although the lengths block is defined as the associated data length
+	// followed by the en/decrypted data length, both in big-endian byte
+	// order, a byte reversal of the full block is needed because of the way
+	// we compute GHASH (see gf128hash-pclmul.S).  By using little-endian
+	// values in the opposite order, we avoid having to reverse any bytes
+	// here.
+	movq		DATA_LEN, GHASH_ACC
+	pinsrq		$1, AD_LEN, GHASH_ACC
 	psllq		$3, GHASH_ACC	// Bytes to bits
-	_xor_mem_to_reg	(GHASH_ACC_PTR), GHASH_ACC, %xmm1
+	_xor_mem_to_reg	(GHASH_ACC_PTR), GHASH_ACC, tmp=%xmm1
 
-	movdqu		OFFSETOF_H_POWERS+7*16(KEY), H_POW1
-	movdqu		OFFSETOF_H_TIMES_X64(KEY), H_POW1_X64
+	// Load the lowest key power, H^1, which is stored last.  Also load
+	// H^1 * x^-64 and .Lgfpoly.
+	movdqu		OFFSETOFEND_H_POWERS-16(KEY), H_POW1
+	movdqu		OFFSETOF_H_TIMES_XM64(KEY), H_POW1_XM64
 	movq		.Lgfpoly(%rip), GFPOLY
 
 	// Make %rax point to the 6th from last AES round key.  (Using signed
@@ -942,12 +971,12 @@
 128:
 .irp i, 0,1,2,3,4,5,6,7,8
 	_aesenc_1x	(\i-3)*16(%rax), %xmm0, %xmm3
-	_ghash_mul_step	\i, H_POW1, H_POW1_X64, GHASH_ACC, GFPOLY, %xmm1, %xmm2
+	_ghash_mul_step	\i, H_POW1, H_POW1_XM64, GHASH_ACC, GFPOLY, %xmm1, %xmm2
 .endr
 	_aesenclast_1x	6*16(%rax), %xmm0, %xmm3
-	_ghash_mul_step	9, H_POW1, H_POW1_X64, GHASH_ACC, GFPOLY, %xmm1, %xmm2
+	_ghash_mul_step	9, H_POW1, H_POW1_XM64, GHASH_ACC, GFPOLY, %xmm1, %xmm2
 
-	// Undo the byte reflection of the GHASH accumulator.
+	// Convert the GHASH accumulator from POLYVAL format to GHASH format.
 	pshufb		BSWAP_MASK, GHASH_ACC
 
 	// Encrypt the GHASH accumulator.
@@ -961,9 +990,9 @@
 	RET
 .Lstore_short_tag\@:
 	mov		TAGLEN, %ecx
-	_store_partial_block GHASH_ACC, TAG
+	_store_partial_block	GHASH_ACC, TAG, %rsi, %esi
 .else
-	.set		ZEROPAD_MASK_PTR, TOTAL_AADLEN // Reusing TOTAL_AADLEN!
+	.set		ZEROPAD_MASK_PTR, AD_LEN // Reusing AD_LEN!
 
 	// Verify the auth tag in constant time by XOR'ing the transmitted and
 	// computed auth tags together and using the ptest instruction to check
@@ -977,7 +1006,7 @@
 	RET
 .Lverify_short_tag\@:
 	mov		TAGLEN, %ecx
-	_load_partial_block TAG, %xmm0, %r8, %r8d
+	_load_partial_block	TAG, %xmm0, %r8, %r8d
 	pxor		%xmm0, GHASH_ACC
 	lea		.Lzeropad_mask+16(%rip), ZEROPAD_MASK_PTR
 	sub		TAGLEN64, ZEROPAD_MASK_PTR
diff --git a/lib/crypto/x86/aes.h b/lib/crypto/x86/aes.h
index fef09cf317b21..02fc39fe2822b 100644
--- a/lib/crypto/x86/aes.h
+++ b/lib/crypto/x86/aes.h
@@ -461,22 +461,19 @@ void aes_gcm_dec_update_vaes_avx512(u8 *dst, const u8 *src, size_t len,
 				    const struct aes_gcm_key *key);
 
 void aes_gcm_enc_final_aesni(const struct aes_gcm_key *key, const u8 nonce[12],
-			     const struct polyval_elem *ghash_acc,
-			     u64 total_aadlen, u64 total_datalen, u8 *authtag);
+			     const struct polyval_elem *ghash_acc, u64 ad_len,
+			     u64 data_len, u8 *authtag);
 bool aes_gcm_dec_final_aesni(const struct aes_gcm_key *key, const u8 nonce[12],
-			     const struct polyval_elem *ghash_acc,
-			     u64 total_aadlen, u64 total_datalen,
-			     const u8 *authtag);
+			     const struct polyval_elem *ghash_acc, u64 ad_len,
+			     u64 data_len, const u8 *authtag);
 void aes_gcm_enc_final_aesni_avx(const struct aes_gcm_key *key,
 				 const u8 nonce[12],
 				 const struct polyval_elem *ghash_acc,
-				 u64 total_aadlen, u64 total_datalen,
-				 u8 *authtag);
+				 u64 ad_len, u64 data_len, u8 *authtag);
 bool aes_gcm_dec_final_aesni_avx(const struct aes_gcm_key *key,
 				 const u8 nonce[12],
 				 const struct polyval_elem *ghash_acc,
-				 u64 total_aadlen, u64 total_datalen,
-				 const u8 *authtag);
+				 u64 ad_len, u64 data_len, const u8 *authtag);
 void aes_gcm_enc_final_vaes_avx2(const struct aes_gcm_key *key,
 				 const u8 nonce[12],
 				 const struct polyval_elem *ghash_acc,
-- 
2.56.1

