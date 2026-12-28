Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480284;
	b=X3OJlwo4gosysg3bIbfDq1C1jeee5dw+ZscU9RO8VixRZ0vPEHnNP98IdZ5537Cnh6Om
	 S0etH4NiPZPLt5+3txREBgsBoX8w25+XjQBghmAsxCuweNIzvOhtg63/HGlR6XANYh41V
	 mUjf/TG0tMTuU0bxSu4Xsbv2EHu75b035BWQSh+B7NkNhPa1/fiO2cZDCKYsoc5Y9n9mW
	 VsDnOLlYvxbPIadtLEk0+UthSGGJUnoiXR1uETGnfC3voZik726T3S7In6oZRjt41yPWS
	 aK/d4uYLcxoWav7ZqtYmE7UrGuT01d2T9omXRIT6sF06Z+KNexLPhe07vduQhvVnkJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480284;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9EoKPYWY3+UbYEL5f2F+XGpFiPTac03KfIwO4aRZ95A=;
	b=3dXMmx+oP/s7lPRiSiwvHE1tb2C6C9cMYjWTODYu/DbwGV7yk1R716qCb/tpVJYRG10y
	 24VaSZbgGVZdVKIPTH2Iko+CUGn4MydjP5tluXnO0LbghLE/CHFDdM3g6wzixbdrPTQhi
	 a/X8Dwv2ERRAAYzlwk2crNsupnAtq5N4OoPTx5tSTZ8cxs41R3/Nx+3nOHDBvtZ0w7fIE
	 CFEoqxtEz0bzlc7VuFsgNYXZu5PO62LZIEPGOwM33e6Bi6WEKKvJfxC4t9lITlFSMqQbh
	 ZszOC3RNMQyYO42eov4V0N1WJmtNBbuBb2vJ48z9eLo4ABjqa3uDxYY5IZ09vWusunQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=j42PT2yd;
	arc=none smtp.remote-ip=209.85.210.98
Received: from mail-ot1-f98.google.com (mail-ot1-f98.google.com [209.85.210.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADA4606A31F
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 17:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADA4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=j42PT2yd
Received: by mail-ot1-f98.google.com with SMTP id 46e09a7af769-866c0001811so1846069a34.3
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 09:51:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480281; x=1799085081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9EoKPYWY3+UbYEL5f2F+XGpFiPTac03KfIwO4aRZ95A=;
        b=zss9ROBLBZx0AtdbPeAF7Qj86XQtMnPe1Eio+sckQVWvV6n3Dz5a9fs/BnWwCkf7CW
         9fJR3KHh9ufHDjHUF49kLSa1MCjrILzcRh5u+fWle+ZJxXQqFB0ilTCvEE86K+X/BV5v
         pCEzDbSIKt6d9YMeTTfJgnhdPX50SSAq6sMOBn1e4KpoBf+B0FyL+t1rbYJ1fLjSoHX8
         hdBZgqY9NbDUxDKVDHKZ2TrvO2kvo4hqReYMEpJ4Z5aGO4V6zSriWjocIkVOPn/vsacN
         JyppGDwvXtG7iQtJaej2+dWuOzNkXFpcE9frRUsA9UOQUJY/ay85iRKFa6180pNHq38i
         fOaw==
X-Forwarded-Encrypted: i=1; AL+hErHBcl9AA55fCNtQUFB5Hedcm0X5ZLxJpqVKbcnRCF/hGKHADVfcWEQYVKSTYo84kJ4gBKYWhFQf6dAwteg=@vger.kernel.org
X-Gm-Message-State: AB4q+uERA68GV0vLOCzWWA87ZyNxQE9fXBRjhcoLq+X/SiwUbd+EjGbK
	Bp7TUILvM4bCV+SJvbJ/uKWssQCutteIt8tO7bpi7hPWnXG3TtUinkxTrYhX0EvxJpU1Wm7f4R5
	HicszquadMwXLA/44ivfwyxB8afFD5G9k2gzJ3NOn8pViQCh2DAGV
X-Gm-Gg: AZFdTZcwKLT0kp50IKwSDV5OkaKpnfW67/5w8+xuNvUuAG6eKWtWafuY9bQbm3nAhTB
	NuXGZ7V+KssMQfbzAPz7oEjeVYvryjF6Lwoq8LqxtLEdQAujjkw8VSGQb2udhEoGc8vBfnIp+2h
	VCo8eCtCuAOiDBn0yyXAEFBzJ5/KQC9G0H5XXC+zgD1Po88kn8PiQQA6gEBzMhidgr0jj+TFtIv
	t5IGhVlDxJvK0R/z0ZW1zN92pec+PozkoaBA5E7zVyBYiMYZNN6wG0g+BbPRhZO4SseC5vW5dp3
	aQCSTeaE4j/iM6q5c4n2/a/exE7F1WIqdabR9WsrBq4ku5AtUnSXlf8chehoaHf5bCmtadDECG7
	wMVCDMwd3Xz9B
X-Received: by 2002:a05:6830:4407:b0:865:c65:42b5 with SMTP id 46e09a7af769-8668404a145mr17286495a34.27.1798480281544;
        Mon, 28 Dec 2026 09:51:21 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8664d1bfea6sm1040743a34.12.2026.12.28.09.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:51:21 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798480277;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9EoKPYWY3+UbYEL5f2F+XGpFiPTac03KfIwO4aRZ95A=;
	b=j42PT2ydttDY/vPIW59PylvVPZECsG5iNtdfv4MulXtvT8KArt5CwgJs8aRKRreEAG6Ysd
	ZI/j0vfYY8xsmI0pXLorwpgBvkgloJqkAJRXDSAOoNxR4nJx2tJbOAohnJwWCUr/UHELX/
	bLCx81rOHO4UxtNzU31NfZttNfB+5PI=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id 6ef37989 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 28 Dec 2026 17:51:16 +0000 (UTC)
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Subject: [PATCH libcrypto-next v2] crypto: x86 - handle partial blocks in one-shot GHASH and POLYVAL
Date: Mon, 28 Dec 2026 18:51:07 +0100
Message-ID: <20261228175107.711269-1-Jason@zx2c4.com>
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

For messages of at least one block, let ghash() and polyval() pass the
byte count to the x86 routines, and then process the tails all together
with the rest. To do this, we must zero-pad the last block-fragment.
This lets us share the FPU section with all the other blocks, and also
lets us share their reduction when the last stride has room, though a
fragment immediately after a full stride still needs a dependent
multiply.

On my Core i7-11850H laptop, GHASHing 146 bytes went from 42.06 to 20.81
ns per call.

We also add some unit tests, to compare both one-shot functions with
byte-at-a-time updates, across different boundaries.

Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
---
 include/crypto/gf128hash.h                |  23 +--
 lib/crypto/gf128hash.c                    |  34 +++++
 lib/crypto/tests/ghash_kunit.c            |  32 +++++
 lib/crypto/tests/polyval_kunit.c          |  32 +++++
 lib/crypto/x86/gf128hash-pclmul.S         | 126 +++++++++++-----
 lib/crypto/x86/gf128hash-vpclmul-avx2.S   | 135 +++++++++++-------
 lib/crypto/x86/gf128hash-vpclmul-avx512.S |  57 ++++----
 lib/crypto/x86/gf128hash.h                | 166 ++++++++++++----------
 8 files changed, 390 insertions(+), 215 deletions(-)

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 5c38fc38fd9c..3944238696fc 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -287,15 +287,8 @@ void polyval_final(struct polyval_ctx *ctx, u8 out[POLYVAL_BLOCK_SIZE]);
  *
  * Context: Any context.
  */
-static inline void ghash(const struct ghash_key *key, const u8 *data,
-			 size_t len, u8 out[GHASH_BLOCK_SIZE])
-{
-	struct ghash_ctx ctx;
-
-	ghash_init(&ctx, key);
-	ghash_update(&ctx, data, len);
-	ghash_final(&ctx, out);
-}
+void ghash(const struct ghash_key *key, const u8 *data,
+	   size_t len, u8 out[GHASH_BLOCK_SIZE]);
 
 /**
  * polyval() - Compute a POLYVAL value
@@ -306,15 +299,7 @@ static inline void ghash(const struct ghash_key *key, const u8 *data,
  *
  * Context: Any context.
  */
-static inline void polyval(const struct polyval_key *key,
-			   const u8 *data, size_t len,
-			   u8 out[POLYVAL_BLOCK_SIZE])
-{
-	struct polyval_ctx ctx;
-
-	polyval_init(&ctx, key);
-	polyval_update(&ctx, data, len);
-	polyval_final(&ctx, out);
-}
+void polyval(const struct polyval_key *key, const u8 *data,
+	     size_t len, u8 out[POLYVAL_BLOCK_SIZE]);
 
 #endif /* _CRYPTO_GF128HASH_H */
diff --git a/lib/crypto/gf128hash.c b/lib/crypto/gf128hash.c
index 5b8ae98cafed..9a1e9a505f4d 100644
--- a/lib/crypto/gf128hash.c
+++ b/lib/crypto/gf128hash.c
@@ -348,6 +348,23 @@ void ghash_final(struct ghash_ctx *ctx, u8 out[GHASH_BLOCK_SIZE])
 }
 EXPORT_SYMBOL_GPL(ghash_final);
 
+void ghash(const struct ghash_key *key, const u8 *data,
+	   size_t len, u8 out[GHASH_BLOCK_SIZE])
+{
+	struct ghash_ctx ctx;
+
+	ghash_init(&ctx, key);
+#ifdef ghash_arch
+	if (ghash_arch(&ctx.acc, key, data, len)) {
+		ghash_final(&ctx, out);
+		return;
+	}
+#endif
+	ghash_update(&ctx, data, len);
+	ghash_final(&ctx, out);
+}
+EXPORT_SYMBOL_GPL(ghash);
+
 void polyval_preparekey(struct polyval_key *key,
 			const u8 raw_key[POLYVAL_BLOCK_SIZE])
 {
@@ -425,6 +442,23 @@ void polyval_final(struct polyval_ctx *ctx, u8 out[POLYVAL_BLOCK_SIZE])
 }
 EXPORT_SYMBOL_GPL(polyval_final);
 
+void polyval(const struct polyval_key *key, const u8 *data,
+	     size_t len, u8 out[POLYVAL_BLOCK_SIZE])
+{
+	struct polyval_ctx ctx;
+
+	polyval_init(&ctx, key);
+#ifdef polyval_arch
+	if (polyval_arch(&ctx.acc, key, data, len)) {
+		polyval_final(&ctx, out);
+		return;
+	}
+#endif
+	polyval_update(&ctx, data, len);
+	polyval_final(&ctx, out);
+}
+EXPORT_SYMBOL_GPL(polyval);
+
 #ifdef gf128hash_mod_init_arch
 static int __init gf128hash_mod_init(void)
 {
diff --git a/lib/crypto/tests/ghash_kunit.c b/lib/crypto/tests/ghash_kunit.c
index 4d7aa79b3cb2..4064792a159e 100644
--- a/lib/crypto/tests/ghash_kunit.c
+++ b/lib/crypto/tests/ghash_kunit.c
@@ -58,6 +58,37 @@ static void test_ghash_allones_key_and_message(struct kunit *test)
 			   sizeof(hash));
 }
 
+/*
+ * Compare one-shot hashing against byte-at-a-time updates.  End each
+ * message at a guard page to check for overreads at every alignment.
+ */
+static void check_ghash_partial_stride(struct kunit *test, size_t min_len,
+				       size_t max_len)
+{
+	const u8 *end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	u8 expected[GHASH_BLOCK_SIZE], actual[GHASH_BLOCK_SIZE];
+	struct ghash_ctx ctx;
+
+	for (size_t len = min_len; len <= max_len; len++) {
+		const u8 *data = end - len;
+
+		ghash_init(&ctx, &test_key);
+		for (size_t i = 0; i < len; i++)
+			ghash_update(&ctx, data + i, 1);
+		ghash_final(&ctx, expected);
+		ghash(&test_key, data, len, actual);
+		KUNIT_ASSERT_MEMEQ_MSG(test, actual, expected, sizeof(actual),
+				       "len=%zu", len);
+	}
+}
+
+static void test_ghash_partial_stride(struct kunit *test)
+{
+	/* Cover two 16-block strides and the x86 FPU chunk boundary. */
+	check_ghash_partial_stride(test, 0, 32 * GHASH_BLOCK_SIZE);
+	check_ghash_partial_stride(test, 32768, 32768 + GHASH_BLOCK_SIZE);
+}
+
 #define MAX_LEN_FOR_KEY_CHECK 1024
 
 /*
@@ -171,6 +202,7 @@ static int ghash_suite_init(struct kunit_suite *suite)
 static struct kunit_case ghash_test_cases[] = {
 	HASH_KUNIT_CASES,
 	KUNIT_CASE(test_ghash_allones_key_and_message),
+	KUNIT_CASE(test_ghash_partial_stride),
 	KUNIT_CASE(test_ghash_with_guarded_key),
 	KUNIT_CASE(test_ghash_with_minimally_aligned_key),
 	KUNIT_CASE(test_ghash_preparekey_in_irqs),
diff --git a/lib/crypto/tests/polyval_kunit.c b/lib/crypto/tests/polyval_kunit.c
index 54fbde73266c..19c5e17431e3 100644
--- a/lib/crypto/tests/polyval_kunit.c
+++ b/lib/crypto/tests/polyval_kunit.c
@@ -85,6 +85,37 @@ static void test_polyval_allones_key_and_message(struct kunit *test)
 			   sizeof(hash));
 }
 
+/*
+ * Compare one-shot hashing against byte-at-a-time updates.  End each
+ * message at a guard page to check for overreads at every alignment.
+ */
+static void check_polyval_partial_stride(struct kunit *test, size_t min_len,
+					 size_t max_len)
+{
+	const u8 *end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	u8 expected[POLYVAL_BLOCK_SIZE], actual[POLYVAL_BLOCK_SIZE];
+	struct polyval_ctx ctx;
+
+	for (size_t len = min_len; len <= max_len; len++) {
+		const u8 *data = end - len;
+
+		polyval_init(&ctx, &test_key);
+		for (size_t i = 0; i < len; i++)
+			polyval_update(&ctx, data + i, 1);
+		polyval_final(&ctx, expected);
+		polyval(&test_key, data, len, actual);
+		KUNIT_ASSERT_MEMEQ_MSG(test, actual, expected, sizeof(actual),
+				       "len=%zu", len);
+	}
+}
+
+static void test_polyval_partial_stride(struct kunit *test)
+{
+	/* Cover two 16-block strides and the x86 FPU chunk boundary. */
+	check_polyval_partial_stride(test, 0, 32 * POLYVAL_BLOCK_SIZE);
+	check_polyval_partial_stride(test, 32768, 32768 + POLYVAL_BLOCK_SIZE);
+}
+
 #define MAX_LEN_FOR_KEY_CHECK 1024
 
 /*
@@ -199,6 +230,7 @@ static struct kunit_case polyval_test_cases[] = {
 	HASH_KUNIT_CASES,
 	KUNIT_CASE(test_polyval_rfc8452_testvec),
 	KUNIT_CASE(test_polyval_allones_key_and_message),
+	KUNIT_CASE(test_polyval_partial_stride),
 	KUNIT_CASE(test_polyval_with_guarded_key),
 	KUNIT_CASE(test_polyval_with_minimally_aligned_key),
 	KUNIT_CASE(test_polyval_preparekey_in_irqs),
diff --git a/lib/crypto/x86/gf128hash-pclmul.S b/lib/crypto/x86/gf128hash-pclmul.S
index 5814a6aa1f1c..c84c64c8a1ab 100644
--- a/lib/crypto/x86/gf128hash-pclmul.S
+++ b/lib/crypto/x86/gf128hash-pclmul.S
@@ -160,7 +160,7 @@
 //   A * x^-64 mod G(x) lets dot(A, B) skip one reduction step.  preparekey
 //   precomputes H^1 * x^-64 mod G(x) for computing H^2..H^8 and stores it in
 //   key->h_times_xm64 for gf128hash_mul_pclmul{,_avx} and the 1-block path in
-//   {ghash,polyval}_blocks_pclmul{,_avx}.
+//   {ghash,polyval}_pclmul{,_avx}.
 
 #include <linux/linkage.h>
 
@@ -169,7 +169,12 @@
 	// operands (pshufb, movdqa, pand).
 .p2align 4
 
-	// pshufb mask that reverses the order of the bytes in a 16-byte block
+	// For an n-byte tail the mask at .Lpad-n selects the last n bytes
+	// and right-pads with zeros.  The mask at .Lpad+n also reverses
+	// the result for GHASH.  .Lbswap_mask reverses a whole block.
+	.octa	0x0f0e0d0c0b0a09080706050403020100
+.Lpad:
+	.fill	16, 1, 0x80
 .Lbswap_mask:
 	.octa	0x000102030405060708090a0b0c0d0e0f
 
@@ -342,19 +347,19 @@
 .endm
 
 // void
-// {ghash,polyval}_blocks_pclmul{,_avx}(struct polyval_elem *acc,
+// {ghash,polyval}_pclmul{,_avx}(struct polyval_elem *acc,
 //					const struct gf128hash_key_x86 *key,
-//					const u8 *data, size_t nblocks);
+//					const u8 *data, size_t len);
 //
-// Update the POLYVAL-format accumulator @acc with @nblocks >= 1 full 16-byte
-// blocks from @data.  If \bswap_data=1 (GHASH), each block is byte-reversed to
-// convert it to POLYVAL format.
-.macro	_gf128hash_blocks	bswap_data
+// Update the POLYVAL-format accumulator @acc with @len >= 16 bytes from
+// @data, zero-padding any final partial block.  If \bswap_data=1 (GHASH),
+// each block is byte-reversed to convert it to POLYVAL format.
+.macro	_gf128hash_bytes	bswap_data
 	.set	ACC_PTR,		%rdi
 	.set	KEY,			%rsi
 	.set	DATA,			%rdx
-	.set	NBLOCKS,		%rcx
-	.set	NBLOCKS_32,		%ecx
+	.set	NBYTES,		%rcx
+	.set	NBYTES_32,		%ecx
 	.set	POWERS_XORED_PTR,	%r8
 
 	// %rax and %r9d are used as loop/temporary registers.
@@ -373,14 +378,14 @@
 	movdqu		(ACC_PTR), ACC
 	movq		.Lgfpoly(%rip), GFPOLY
 
-	// Handle nblocks == 1 specially.  This case is common (e.g. for 1-block
+	// Handle len == 16 specially.  This case is common (e.g. for 1-block
 	// associated data, the incremental AES-GCM lengths block, and the HCTR2
 	// length and tweak blocks), and the stride loop below requires at least
 	// 2 blocks.
-	cmp		$1, NBLOCKS
+	cmp		$16, NBYTES
 	je		.Lblocks_1x\@
 
-	// Process the blocks in strides of 8, then process any remaining 2..7
+	// Process the blocks in strides of 8, then process any remaining 2..8
 	// blocks as one final stride (or 1 remaining block via .Lblocks_1x).
 	// For an n-block stride of POLYVAL-format message blocks M_0..M_{n-1},
 	// let B_0 = M_0 + acc, B_i = M_i for 1 <= i < n, and K_i = H^(n-i).
@@ -403,7 +408,7 @@
 	// non-VEX pclmulqdq also requires 16-byte alignment (while struct
 	// gf128hash_key_x86 is only 8-byte aligned).
 	lea		OFFSETOF_H_POWERS_XORED(KEY), POWERS_XORED_PTR
-	sub		$8, NBLOCKS
+	sub		$128, NBYTES
 	jb		.Lblocks_tail\@
 	mov		$7*8, %r9d
 .Lblocks_karatsuba\@:
@@ -430,6 +435,7 @@
 .if \bswap_data
 	pshufb		BSWAP_MASK, TMP1
 .endif
+.Lblocks_add_product\@:
 	_vpclmulqdq	$0x00, TMP0, TMP1, TMP2
 	pxor		TMP2, LO		// LO += (K_i)_L * (M_i)_L
 	pshufd		$0x4e, TMP1, TMP2
@@ -448,29 +454,70 @@
 	_gf128hash_reduce LO, MI, ACC, GFPOLY, TMP2
 
 	sub		$-128, DATA	// DATA += 128 (compact imm8)
-	sub		$8, NBLOCKS
+	sub		$128, NBYTES
 	jae		.Lblocks_karatsuba\@
 
 .Lblocks_tail\@:
-	add		$8, NBLOCKS
+	add		$128, NBYTES
 	jz		.Lblocks_done\@
-	cmp		$1, NBLOCKS
+	cmp		$16, NBYTES
 	je		.Lblocks_1x\@
 
-	// 2 <= n = NBLOCKS <= 7 blocks remain.  Process them as one more stride
-	// that starts with K_0 = H^n = h_powers[8-n]: advance KEY by 16*(8-n)
-	// and POWERS_XORED_PTR by 8*(8-n), and set %r9d = 8*(n-1).  Set
-	// NBLOCKS = 0 so that after the stride, the sub $8 underflows into
-	// .Lblocks_tail, where add $8 yields 0 and jumps to .Lblocks_done
-	// (over-advancing DATA by 128 is harmless since it is no longer used).
-	lea		-8(,NBLOCKS,8), %r9d	// 8*(n-1)
+	// With n full blocks left, start the key pointers at H^n for
+	// aligned input, or H^(n+1) if the partial block needs H^1.
+	mov		NBYTES_32, %eax
+	and		$15, %eax
+	jnz		.Lblocks_partial\@
+
+	// Process the remaining 2..7 full blocks as one more stride.
+	shr		$4, NBYTES
+	lea		-8(,NBYTES,8), %r9d	// 8*(n-1)
 	mov		$7*8, %eax
 	sub		%r9d, %eax		// 8*(8-n)
-	add		%rax, POWERS_XORED_PTR	// POWERS_XORED_PTR += 8*(8-n)
-	lea		(KEY,%rax,2), KEY	// KEY += 16*(8-n)
-	xor		NBLOCKS_32, NBLOCKS_32
+	add		%rax, POWERS_XORED_PTR
+	lea		(KEY,%rax,2), KEY
+	xor		NBYTES_32, NBYTES_32
 	jmp		.Lblocks_karatsuba\@
 
+.Lblocks_partial\@:
+	// Read the last 16 bytes of the input, overlapping the preceding
+	// full block.  Load the unaligned shuffle mask separately for SSE.
+	movdqu		-16(DATA,NBYTES), TMP0
+	lea		.Lpad(%rip), %r9
+.if !\bswap_data
+	neg		%rax
+.endif
+	movdqu		(%r9,%rax), TMP1
+	pshufb		TMP1, TMP0
+	shr		$4, NBYTES
+	jz		.Lblocks_mul_1x\@
+
+	// Start the sum with the padded block times H^1.  Keep the first
+	// full block XOR'd with the incoming accumulator in TMP1.
+	movdqu		(DATA), TMP1
+.if \bswap_data
+	pshufb		BSWAP_MASK, TMP1
+.endif
+	pxor		ACC, TMP1
+	movdqu		OFFSETOFEND_H_POWERS-16(KEY), ACC
+	pshufd		$0x4e, TMP0, MI
+	pxor		TMP0, MI
+	_vpclmulqdq	$0x00, TMP0, ACC, LO
+	pclmulqdq	$0x11, TMP0, ACC
+	movq		7*8(POWERS_XORED_PTR), TMP2
+	pclmulqdq	$0x00, TMP2, MI
+
+	// Add the n full blocks with H^(n+1)..H^2, then reduce once.
+	lea		-8(,NBYTES,8), %r9d	// 8*(n-1)
+	mov		$6*8, %eax
+	sub		%r9d, %eax		// 8*(7-n)
+	add		%rax, POWERS_XORED_PTR
+	lea		(KEY,%rax,2), KEY
+	xor		NBYTES_32, NBYTES_32
+	xor		%eax, %eax
+	movdqu		OFFSETOF_H_POWERS(KEY), TMP0
+	jmp		.Lblocks_add_product\@
+
 .Lblocks_1x\@:
 	// Process one block: ACC = dot(ACC + M_0, H^1), using H^1 and
 	// H^1 * x^-64 from KEY.
@@ -478,6 +525,7 @@
 .if \bswap_data
 	pshufb		BSWAP_MASK, TMP0
 .endif
+.Lblocks_mul_1x\@:
 	pxor		TMP0, ACC
 	movdqu		OFFSETOFEND_H_POWERS-16(KEY), TMP0	// H^1
 	movdqu		OFFSETOF_H_TIMES_XM64(KEY), TMP1	// H^1 * x^-64
@@ -498,12 +546,12 @@ SYM_FUNC_END(polyval_preparekey_pclmul)
 SYM_FUNC_START(gf128hash_mul_pclmul)
 	_gf128hash_mul_func
 SYM_FUNC_END(gf128hash_mul_pclmul)
-SYM_FUNC_START(ghash_blocks_pclmul)
-	_gf128hash_blocks	1
-SYM_FUNC_END(ghash_blocks_pclmul)
-SYM_FUNC_START(polyval_blocks_pclmul)
-	_gf128hash_blocks	0
-SYM_FUNC_END(polyval_blocks_pclmul)
+SYM_FUNC_START(ghash_pclmul)
+	_gf128hash_bytes	1
+SYM_FUNC_END(ghash_pclmul)
+SYM_FUNC_START(polyval_pclmul)
+	_gf128hash_bytes	0
+SYM_FUNC_END(polyval_pclmul)
 
 .set	USE_AVX, 1
 
@@ -551,9 +599,9 @@ SYM_FUNC_END(polyval_preparekey_pclmul_avx)
 SYM_FUNC_START(gf128hash_mul_pclmul_avx)
 	_gf128hash_mul_func
 SYM_FUNC_END(gf128hash_mul_pclmul_avx)
-SYM_FUNC_START(ghash_blocks_pclmul_avx)
-	_gf128hash_blocks	1
-SYM_FUNC_END(ghash_blocks_pclmul_avx)
-SYM_FUNC_START(polyval_blocks_pclmul_avx)
-	_gf128hash_blocks	0
-SYM_FUNC_END(polyval_blocks_pclmul_avx)
+SYM_FUNC_START(ghash_pclmul_avx)
+	_gf128hash_bytes	1
+SYM_FUNC_END(ghash_pclmul_avx)
+SYM_FUNC_START(polyval_pclmul_avx)
+	_gf128hash_bytes	0
+SYM_FUNC_END(polyval_pclmul_avx)
diff --git a/lib/crypto/x86/gf128hash-vpclmul-avx2.S b/lib/crypto/x86/gf128hash-vpclmul-avx2.S
index 57585f54a8f6..10edb5716d67 100644
--- a/lib/crypto/x86/gf128hash-vpclmul-avx2.S
+++ b/lib/crypto/x86/gf128hash-vpclmul-avx2.S
@@ -74,18 +74,17 @@
 //   where (H^k)_x = (H^k)_L + (H^k)_H, qwords are written low-to-high, and '|'
 //   separates lanes 0 and 1.  vpclmulqdq then selects either the low qword of
 //   each lane (for H_POW4 = [H^8, H^7] and H_POW2 = [H^4, H^3]) or the high
-//   qword (for H_POW3 = [H^6, H^5] and H_POW1 = [H^2, H^1]).  The final 2..7
-//   blocks use schoolbook multiplication instead, since when the number of
-//   remaining blocks is odd they need key power pairs (e.g. [H^5, H^4]) that
-//   this layout doesn't support.
+//   qword (for H_POW3 = [H^6, H^5] and H_POW1 = [H^2, H^1]).
+//   The final 2..8 blocks, including any partial block, use schoolbook
+//   multiplication since odd block counts need key power pairs (e.g.
+//   [H^5, H^4]) that this layout doesn't support.
 //
-// - Single-block multiplications (both nblocks == 1 and a single remaining
-//   block after the 8-block loop) use the precomputed H^1 * x^-64 mod G(x) from
+// - Single-block multiplications (both len == 16 and 1..16 bytes
+//   left after the 8-block loop) use the precomputed H^1 * x^-64 mod G(x) from
 //   key->h_times_xm64 so that only one reduction step is needed, matching
-//   gf128hash-pclmul.S.  When nblocks == 1 at entry, a dedicated xmm-only fast
-//   path is used to avoid ymm setup and vzeroupper; when 1 block remains after
-//   the 8-block loop, ymm registers are already dirty so .Lblocks_1x falls
-//   through to vzeroupper.
+//   gf128hash-pclmul.S.  When len == 16 at entry, a dedicated xmm-only fast
+//   path avoids ymm setup and vzeroupper.  After the 8-block loop, ymm
+//   registers are already dirty so .Lblocks_1x falls through to vzeroupper.
 //
 // - preparekey stores H^1 * x^-64 mod G(x) in key->h_times_xm64, squares H^1 to
 //   get H^2, precomputes H^2 * x^-64 mod G(x), and then computes [H^4, H^3],
@@ -97,6 +96,12 @@
 .section .rodata
 .p2align 4
 
+	// An unaligned 16-byte window starting at offset 16-n selects the
+	// last n input bytes and pads them on the right with zeros.
+.Lpad_mask:
+	.octa	0x0f0e0d0c0b0a09080706050403020100
+	.fill	16, 1, 0x80
+
 	// vpshufb mask that reverses the order of the bytes in a 16-byte block
 .Lbswap_mask:
 	.octa	0x000102030405060708090a0b0c0d0e0f
@@ -341,18 +346,19 @@
 	vpxor		TMP0_XMM, HI_XMM, ACC_XMM
 .endm
 
-// void {ghash,polyval}_blocks_vpclmul_avx2(struct polyval_elem *acc,
-//					    const struct gf128hash_key_x86 *key,
-//					    const u8 *data, size_t nblocks);
+// void {ghash,polyval}_vpclmul_avx2(struct polyval_elem *acc,
+//				     const struct gf128hash_key_x86 *key,
+//				     const u8 *data, size_t len);
 //
-// Update the POLYVAL-format accumulator @acc with @nblocks >= 1 full 16-byte
-// blocks from @data.  If \bswap_data=1 (GHASH), each block is byte-reversed to
-// convert it to POLYVAL format.
-.macro	_gf128hash_blocks	bswap_data
+// Update the POLYVAL-format accumulator @acc with @len >= 16 bytes from
+// @data, zero-padding any final partial block.  If \bswap_data=1 (GHASH),
+// each block is byte-reversed to convert it to POLYVAL format.
+.macro	_gf128hash_bytes	bswap_data
 	.set	ACC_PTR,	%rdi
 	.set	KEY,		%rsi
 	.set	DATA,		%rdx
-	.set	NBLOCKS,	%rcx
+	.set	NBYTES,		%rcx
+	.set	NBYTES_LO,	%cl
 	.set	POWERS_PTR,	%rax
 
 	.set	TMP0,		%ymm0
@@ -379,15 +385,13 @@
 	.set	BSWAP_MASK,	%ymm14
 	.set	BSWAP_MASK_XMM,	%xmm14
 
-	// Load the accumulator into lane 0 of ACC.  This zeroes lane 1.
-	vmovdqu		(ACC_PTR), ACC_XMM
-
-	// Handle nblocks == 1 specially, using only xmm registers.  This case
+	// Handle len == 16 specially, using only xmm registers.  This case
 	// is common (e.g. for 1-block associated data, the incremental AES-GCM
 	// lengths block, and the HCTR2 length and tweak blocks).
-	cmp		$1, NBLOCKS
+	cmp		$16, NBYTES
 	jne		.Lblocks_more_than_1block\@
 
+	vmovdqu		(ACC_PTR), ACC_XMM
 	vmovq		.Lgfpoly(%rip), GFPOLY_XMM
 	vmovdqu		(DATA), TMP0_XMM
 .if \bswap_data
@@ -403,13 +407,17 @@
 	RET
 
 .Lblocks_more_than_1block\@:
+	// Match the two 64-bit stores used to initialize the accumulator in
+	// C to allow store forwarding.  The VEX instructions clear lane 1.
+	vmovq		(ACC_PTR), ACC_XMM
+	vpinsrq		$1, 8(ACC_PTR), ACC_XMM, ACC_XMM
 .if \bswap_data
 	vbroadcasti128	.Lbswap_mask(%rip), BSWAP_MASK
 .endif
 	vpbroadcastq	.Lgfpoly(%rip), GFPOLY
 
 	// Process 8 blocks (128 bytes) at a time.
-	sub		$8, NBLOCKS
+	sub		$128, NBYTES
 	jb		.Lblocks_tail\@
 	// Load the XOR'd halves (in H^8,H^6|H^7,H^5 and H^4,H^2|H^3,H^1 order)
 	// and key powers.
@@ -422,42 +430,40 @@
 .Lblocks_loop_4x\@:
 	_gf128hash_4x	\bswap_data
 	sub		$-128, DATA	// DATA += 128 (compact imm8)
-	sub		$8, NBLOCKS
+	sub		$128, NBYTES
 	jae		.Lblocks_loop_4x\@
 
 .Lblocks_tail\@:
-	add		$8, NBLOCKS
+	add		$128, NBYTES
 	jz		.Lblocks_done\@
-	cmp		$1, NBLOCKS
+	cmp		$16, NBYTES
 	je		.Lblocks_1x\@
 
-	// 2 <= n = NBLOCKS <= 7 blocks remain.  Multiply them by H^n..H^1,
-	// starting at h_powers[8-n], using schoolbook multiplication.  Sum the
-	// unreduced products, and reduce the sum once at the end.
-	mov		NBLOCKS, POWERS_PTR
-	shl		$4, POWERS_PTR
+	// For n whole blocks, start at H^n and initialize the sum with the
+	// first pair.  Handle a partial block separately, outside the loop.
+	mov		NBYTES, POWERS_PTR
 	neg		POWERS_PTR
+	test		$15, NBYTES_LO
+	jnz		.Lblocks_partial\@
 	lea		OFFSETOFEND_H_POWERS(KEY,POWERS_PTR), POWERS_PTR
-
-	// Blocks 0 and 1.  Since lane 1 of ACC is zero, vpxor adds ACC to
-	// block 0 only.
 	vmovdqu		(DATA), TMP0
+	vmovdqu		(POWERS_PTR), TMP1
+	add		$32, DATA
+	add		$32, POWERS_PTR
+.Lblocks_first_pair\@:
+	// Lane 1 of ACC is zero, so vpxor adds ACC only to block 0.
 .if \bswap_data
 	vpshufb		BSWAP_MASK, TMP0, TMP0
 .endif
 	vpxor		ACC, TMP0, TMP0
-	vmovdqu		(POWERS_PTR), TMP1
 	vpclmulqdq	$0x00, TMP1, TMP0, LO
 	vpclmulqdq	$0x01, TMP1, TMP0, MI
 	vpclmulqdq	$0x10, TMP1, TMP0, TMP2
 	vpclmulqdq	$0x11, TMP1, TMP0, HI
 	vpxor		TMP2, MI, MI
-	add		$32, DATA
-	add		$32, POWERS_PTR
 
-	// Any further pairs of blocks (0, 1, or 2 iterations).  Subtract 4
-	// (2 for blocks 0..1 just processed, plus 2 for the next pair).
-	sub		$4, NBLOCKS
+	// Subtract 32 bytes for the first pair and 32 for the next pair.
+	sub		$64, NBYTES
 	jb		.Lblocks_tail_odd\@
 .Lblocks_tail_loop\@:
 	vmovdqu		(DATA), TMP0
@@ -475,14 +481,15 @@
 	vpxor		TMP2, HI, HI
 	add		$32, DATA
 	add		$32, POWERS_PTR
-	sub		$2, NBLOCKS
+	sub		$32, NBYTES
 	jae		.Lblocks_tail_loop\@
 .Lblocks_tail_odd\@:
-	add		$2, NBLOCKS
+	add		$32, NBYTES
 	jz		.Lblocks_tail_reduce\@
 
-	// Final block, if n is odd: multiply it by H^1 in lane 0.  The 128-bit
-	// vpclmulqdq zeroes lane 1 of TMP2, so lane 1 of LO, MI, and HI is
+	// Multiply the remaining full block by H^2 if the first pair
+	// included a partial block, or H^1 otherwise.  The 128-bit
+	// vpclmulqdq zeroes lane 1 of TMP2, leaving lane 1 of the sums
 	// unchanged.
 	vmovdqu		(DATA), TMP0_XMM
 .if \bswap_data
@@ -505,9 +512,35 @@
 	vpxor		TMP0_XMM, HI_XMM, ACC_XMM
 	jmp		.Lblocks_done\@
 
+.Lblocks_partial\@:
+	// Extract the partial block from the last 16 bytes of the input.
+	// The overlap is safe since the original length is at least 16.
+	mov		POWERS_PTR, %r8
+	and		$15, %r8d	// Bytes of padding
+	lea		.Lpad_mask(%rip), %r9
+	vmovdqu		-16(DATA,NBYTES), TMP0_XMM
+	vpshufb		(%r9,%r8), TMP0_XMM, TMP0_XMM
+	cmp		$16, NBYTES
+	jb		.Lblocks_1x_loaded\@
+
+	// With n blocks including the padded one, pair the first and last
+	// blocks with H^n and H^1.  The usual loop then handles the full
+	// blocks in between, starting at the second block and H^(n-1).
+	add		%r8, NBYTES
+	and		$-16, POWERS_PTR
+	lea		OFFSETOFEND_H_POWERS(KEY,POWERS_PTR), POWERS_PTR
+	vmovdqu		(DATA), TMP1_XMM
+	vinserti128	$1, TMP0_XMM, TMP1, TMP0
+	vmovdqu		(POWERS_PTR), TMP1_XMM
+	vinserti128	$1, OFFSETOFEND_H_POWERS-16(KEY), TMP1, TMP1
+	add		$16, DATA
+	add		$16, POWERS_PTR
+	jmp		.Lblocks_first_pair\@
+
 .Lblocks_1x\@:
 	// 1 block remains after 8-block stride(s): ACC = dot(ACC + M_0, H^1).
 	vmovdqu		(DATA), TMP0_XMM
+.Lblocks_1x_loaded\@:
 .if \bswap_data
 	vpshufb		BSWAP_MASK_XMM, TMP0_XMM, TMP0_XMM
 .endif
@@ -529,9 +562,9 @@ SYM_FUNC_END(ghash_preparekey_vpclmul_avx2)
 SYM_FUNC_START(polyval_preparekey_vpclmul_avx2)
 	_gf128hash_preparekey	0
 SYM_FUNC_END(polyval_preparekey_vpclmul_avx2)
-SYM_FUNC_START(ghash_blocks_vpclmul_avx2)
-	_gf128hash_blocks	1
-SYM_FUNC_END(ghash_blocks_vpclmul_avx2)
-SYM_FUNC_START(polyval_blocks_vpclmul_avx2)
-	_gf128hash_blocks	0
-SYM_FUNC_END(polyval_blocks_vpclmul_avx2)
+SYM_FUNC_START(ghash_vpclmul_avx2)
+	_gf128hash_bytes	1
+SYM_FUNC_END(ghash_vpclmul_avx2)
+SYM_FUNC_START(polyval_vpclmul_avx2)
+	_gf128hash_bytes	0
+SYM_FUNC_END(polyval_vpclmul_avx2)
diff --git a/lib/crypto/x86/gf128hash-vpclmul-avx512.S b/lib/crypto/x86/gf128hash-vpclmul-avx512.S
index af7c2d05ff98..33f4e18c73c3 100644
--- a/lib/crypto/x86/gf128hash-vpclmul-avx512.S
+++ b/lib/crypto/x86/gf128hash-vpclmul-avx512.S
@@ -75,12 +75,12 @@
 //   h_powers16[0..15] holds H^16..H^1 and is followed by 3 zeroized padding
 //   blocks, and then h_times_xm64 (H^1 * x^-64 mod G(x)).  h_powers16[15] and
 //   h_times_xm64 are at the same offsets as in the 8-power layout.  The padding
-//   allows any remaining 1..15 blocks after the 16-block loop to be processed
+//   allows any remaining 1..255 bytes after the 16-block loop to be processed
 //   in one masked loop (with a single deferred reduction at the end): on the
 //   last vector (with 1 <= r <= 4 blocks), a zero-masked load avoids reading
 //   past the end of the data, and an unmasked load reads [H^r..H^1, 0, ...].
 //
-// - The nblocks == 1 fast path uses only xmm registers (avoiding the overhead
+// - The len == 16 fast path uses only xmm registers (avoiding the overhead
 //   of zmm registers and of vzeroupper) and uses key->h_times_xm64 so that only
 //   one reduction step is needed, matching gf128hash-pclmul.S.
 //
@@ -349,19 +349,18 @@
 .endm
 
 // void
-// {ghash,polyval}_blocks_vpclmul_avx512(struct polyval_elem *acc,
+// {ghash,polyval}_vpclmul_avx512(struct polyval_elem *acc,
 //					 const struct gf128hash_key_x86 *key,
-//					 const u8 *data, size_t nblocks);
+//					 const u8 *data, size_t len);
 //
-// Update the POLYVAL-format accumulator @acc with @nblocks >= 1 full 16-byte
-// blocks from @data.  If \bswap_data=1 (GHASH), each block is byte-reversed to
-// convert it to POLYVAL format.
-.macro	_gf128hash_blocks	bswap_data
+// Update the POLYVAL-format accumulator @acc with @len >= 16 bytes from
+// @data, zero-padding any final partial block.  If \bswap_data=1 (GHASH),
+// each block is byte-reversed to convert it to POLYVAL format.
+.macro	_gf128hash_bytes	bswap_data
 	.set	ACC_PTR,	%rdi
 	.set	KEY,		%rsi
 	.set	DATA,		%rdx
-	.set	NBLOCKS,	%rcx
-	.set	NBYTES,		%rcx	// Reused as byte count in the tail loop
+	.set	NBYTES,		%rcx
 	.set	POWERS_PTR,	%rax
 	.set	ALL_ONES,	%r8
 
@@ -393,10 +392,10 @@
 	// Load the accumulator into lane 0 of ACC.  This zeroes lanes 1..3.
 	vmovdqu		(ACC_PTR), ACC_XMM
 
-	// Handle nblocks == 1 specially, using only xmm registers.  This case
+	// Handle len == 16 specially, using only xmm registers.  This case
 	// is common (e.g. for 1-block associated data, the incremental AES-GCM
 	// lengths block, and the HCTR2 length and tweak blocks).
-	cmp		$1, NBLOCKS
+	cmp		$16, NBYTES
 	jne		.Lblocks_more_than_1block\@
 
 	vmovq		.Lgfpoly(%rip), GFPOLY_XMM
@@ -420,7 +419,7 @@
 	vpbroadcastq	.Lgfpoly(%rip), GFPOLY
 
 	// Process 16 blocks (256 bytes) at a time.
-	sub		$16, NBLOCKS
+	sub		$256, NBYTES
 	jb		.Lblocks_tail\@
 	vmovdqu8	OFFSETOF_H_POWERS+0*64(KEY), H_POW4	// [H^16..H^13]
 	vmovdqu8	OFFSETOF_H_POWERS+1*64(KEY), H_POW3	// [H^12..H^9]
@@ -429,26 +428,20 @@
 .Lblocks_loop_4x\@:
 	_gf128hash_4x	\bswap_data
 	add		$256, DATA
-	sub		$16, NBLOCKS
+	sub		$256, NBYTES
 	jae		.Lblocks_loop_4x\@
 
 .Lblocks_tail\@:
-	add		$16, NBLOCKS
+	add		$256, NBYTES
 	jz		.Lblocks_done\@
 
-	// 1 <= n = NBLOCKS <= 15 blocks remain.  Multiply them by H^n..H^1,
-	// starting at h_powers16[16-n], using schoolbook multiplication.  Sum
-	// the unreduced products across all remaining vectors, and reduce once
-	// at the end.  After converting NBLOCKS to NBYTES (16*n <= 240 <= 255,
-	// so it fits in bzhi's 8-bit index), on each iteration bzhi builds a
-	// byte mask of all 1s if >= 64 bytes remain, or one bit per remaining
-	// data byte otherwise.  When fewer than 4 blocks remain, the
-	// zero-masked load doesn't access masked-out bytes, and the unmasked
-	// key-power load extends into the zeroized padding blocks; unused lanes
-	// of DATA0 are zero (vpshufb keeps them zero) and contribute 0.
-	shl		$4, NBLOCKS			// NBYTES = 16*n
+	// 1..255 bytes remain.  Round up the number of key powers to include
+	// the final partial block.  Use the exact byte count for bzhi, so the
+	// masked loads zero-pad that block without reading past the input.
+	// An unmasked key load can extend into the zeroized padding blocks.
 	mov		NBYTES, POWERS_PTR
 	neg		POWERS_PTR
+	and		$-16, POWERS_PTR
 	lea		OFFSETOFEND_H_POWERS(KEY,POWERS_PTR), POWERS_PTR
 	mov		$-1, ALL_ONES
 
@@ -508,9 +501,9 @@ SYM_FUNC_END(ghash_preparekey_vpclmul_avx512)
 SYM_FUNC_START(polyval_preparekey_vpclmul_avx512)
 	_gf128hash_preparekey	0
 SYM_FUNC_END(polyval_preparekey_vpclmul_avx512)
-SYM_FUNC_START(ghash_blocks_vpclmul_avx512)
-	_gf128hash_blocks	1
-SYM_FUNC_END(ghash_blocks_vpclmul_avx512)
-SYM_FUNC_START(polyval_blocks_vpclmul_avx512)
-	_gf128hash_blocks	0
-SYM_FUNC_END(polyval_blocks_vpclmul_avx512)
+SYM_FUNC_START(ghash_vpclmul_avx512)
+	_gf128hash_bytes	1
+SYM_FUNC_END(ghash_vpclmul_avx512)
+SYM_FUNC_START(polyval_vpclmul_avx512)
+	_gf128hash_bytes	0
+SYM_FUNC_END(polyval_vpclmul_avx512)
diff --git a/lib/crypto/x86/gf128hash.h b/lib/crypto/x86/gf128hash.h
index b97e52a80da1..5cf1ae76792f 100644
--- a/lib/crypto/x86/gf128hash.h
+++ b/lib/crypto/x86/gf128hash.h
@@ -49,30 +49,30 @@ void polyval_preparekey_vpclmul_avx2(struct gf128hash_key_x86 *key,
 void polyval_preparekey_vpclmul_avx512(struct gf128hash_key_x86 *key,
 				       const u8 raw_key[POLYVAL_BLOCK_SIZE]);
 
-void ghash_blocks_pclmul(struct polyval_elem *acc,
-			 const struct gf128hash_key_x86 *key, const u8 *data,
-			 size_t nblocks);
-void ghash_blocks_pclmul_avx(struct polyval_elem *acc,
-			     const struct gf128hash_key_x86 *key,
-			     const u8 *data, size_t nblocks);
-void ghash_blocks_vpclmul_avx2(struct polyval_elem *acc,
-			       const struct gf128hash_key_x86 *key,
-			       const u8 *data, size_t nblocks);
-void ghash_blocks_vpclmul_avx512(struct polyval_elem *acc,
-				 const struct gf128hash_key_x86 *key,
-				 const u8 *data, size_t nblocks);
-void polyval_blocks_pclmul(struct polyval_elem *acc,
-			   const struct gf128hash_key_x86 *key, const u8 *data,
-			   size_t nblocks);
-void polyval_blocks_pclmul_avx(struct polyval_elem *acc,
-			       const struct gf128hash_key_x86 *key,
-			       const u8 *data, size_t nblocks);
-void polyval_blocks_vpclmul_avx2(struct polyval_elem *acc,
-				 const struct gf128hash_key_x86 *key,
-				 const u8 *data, size_t nblocks);
-void polyval_blocks_vpclmul_avx512(struct polyval_elem *acc,
-				   const struct gf128hash_key_x86 *key,
-				   const u8 *data, size_t nblocks);
+void ghash_pclmul(struct polyval_elem *acc,
+		  const struct gf128hash_key_x86 *key,
+		  const u8 *data, size_t len);
+void ghash_pclmul_avx(struct polyval_elem *acc,
+		      const struct gf128hash_key_x86 *key,
+		      const u8 *data, size_t len);
+void ghash_vpclmul_avx2(struct polyval_elem *acc,
+			const struct gf128hash_key_x86 *key,
+			const u8 *data, size_t len);
+void ghash_vpclmul_avx512(struct polyval_elem *acc,
+			  const struct gf128hash_key_x86 *key,
+			  const u8 *data, size_t len);
+void polyval_pclmul(struct polyval_elem *acc,
+		    const struct gf128hash_key_x86 *key,
+		    const u8 *data, size_t len);
+void polyval_pclmul_avx(struct polyval_elem *acc,
+			const struct gf128hash_key_x86 *key,
+			const u8 *data, size_t len);
+void polyval_vpclmul_avx2(struct polyval_elem *acc,
+			  const struct gf128hash_key_x86 *key,
+			  const u8 *data, size_t len);
+void polyval_vpclmul_avx512(struct polyval_elem *acc,
+			    const struct gf128hash_key_x86 *key,
+			    const u8 *data, size_t len);
 
 static __always_inline void
 __gf128hash_mul_x86_fpu(struct polyval_elem *acc,
@@ -85,18 +85,28 @@ __gf128hash_mul_x86_fpu(struct polyval_elem *acc,
 }
 
 static __always_inline void
-__ghash_blocks_x86_fpu(struct polyval_elem *acc,
-		       const struct gf128hash_key_x86 *key, const u8 *data,
-		       size_t nblocks)
+gf128hash_x86_fpu(struct polyval_elem *acc, const struct gf128hash_key_x86 *key,
+		  const u8 *data, size_t len, bool is_ghash)
 {
-	if (static_branch_likely(&have_vpclmul_avx512))
-		ghash_blocks_vpclmul_avx512(acc, key, data, nblocks);
-	else if (static_branch_likely(&have_vpclmul_avx2))
-		ghash_blocks_vpclmul_avx2(acc, key, data, nblocks);
-	else if (static_branch_likely(&have_pclmul_avx))
-		ghash_blocks_pclmul_avx(acc, key, data, nblocks);
-	else
-		ghash_blocks_pclmul(acc, key, data, nblocks);
+	if (is_ghash) {
+		if (static_branch_likely(&have_vpclmul_avx512))
+			ghash_vpclmul_avx512(acc, key, data, len);
+		else if (static_branch_likely(&have_vpclmul_avx2))
+			ghash_vpclmul_avx2(acc, key, data, len);
+		else if (static_branch_likely(&have_pclmul_avx))
+			ghash_pclmul_avx(acc, key, data, len);
+		else
+			ghash_pclmul(acc, key, data, len);
+	} else {
+		if (static_branch_likely(&have_vpclmul_avx512))
+			polyval_vpclmul_avx512(acc, key, data, len);
+		else if (static_branch_likely(&have_vpclmul_avx2))
+			polyval_vpclmul_avx2(acc, key, data, len);
+		else if (static_branch_likely(&have_pclmul_avx))
+			polyval_pclmul_avx(acc, key, data, len);
+		else
+			polyval_pclmul(acc, key, data, len);
+	}
 }
 
 /*
@@ -118,7 +128,7 @@ void ghash_blocks_x86_fpu(struct polyval_elem *acc,
 			  const struct gf128hash_key_x86 *key, const u8 *data,
 			  size_t nblocks)
 {
-	__ghash_blocks_x86_fpu(acc, key, data, nblocks);
+	gf128hash_x86_fpu(acc, key, data, nblocks * GHASH_BLOCK_SIZE, true);
 }
 EXPORT_SYMBOL_FOR_MODULES(ghash_blocks_x86_fpu, "libaes");
 
@@ -259,44 +269,48 @@ static void polyval_mul_arch(struct polyval_elem *acc,
 	gf128hash_mul_x86(acc, &key->k);
 }
 
-static __always_inline void
-gf128hash_blocks_x86(struct polyval_elem *acc,
-		     const struct gf128hash_key_x86 *key, const u8 *data,
-		     size_t nblocks, bool is_ghash)
+/* One-shot calls can include a partial block in the last FPU section. */
+static __always_inline bool
+gf128hash_x86(struct polyval_elem *acc, const struct gf128hash_key_x86 *key,
+	      const u8 *data, size_t len, bool is_ghash)
 {
-	if (static_branch_likely(&have_pclmul) && likely(irq_fpu_usable())) {
-		static_assert(GHASH_BLOCK_SIZE == POLYVAL_BLOCK_SIZE);
-		do {
-			/* Allow rescheduling every 32 KiB. */
-			size_t n = min_t(size_t, nblocks,
-					 32768 / GHASH_BLOCK_SIZE);
+	static_assert(GHASH_BLOCK_SIZE == POLYVAL_BLOCK_SIZE);
+	if (len < GHASH_BLOCK_SIZE || !static_branch_likely(&have_pclmul) ||
+	    unlikely(!irq_fpu_usable()))
+		return false;
 
-			kernel_fpu_begin_mask(0);
-			if (is_ghash)
-				__ghash_blocks_x86_fpu(acc, key, data, n);
-			else if (static_branch_likely(&have_vpclmul_avx512))
-				polyval_blocks_vpclmul_avx512(acc, key, data,
-							      n);
-			else if (static_branch_likely(&have_vpclmul_avx2))
-				polyval_blocks_vpclmul_avx2(acc, key, data, n);
-			else if (static_branch_likely(&have_pclmul_avx))
-				polyval_blocks_pclmul_avx(acc, key, data, n);
-			else
-				polyval_blocks_pclmul(acc, key, data, n);
-			kernel_fpu_end();
-			data += n * GHASH_BLOCK_SIZE;
-			nblocks -= n;
-		} while (nblocks);
-	} else {
-		if (is_ghash)
-			ghash_blocks_generic(acc,
-					     &key->h_powers[NUM_H_POWERS - 1],
-					     data, nblocks);
-		else
-			polyval_blocks_generic(acc,
-					       &key->h_powers[NUM_H_POWERS - 1],
-					       data, nblocks);
-	}
+	do {
+		/*
+		 * Allow rescheduling every 32 KiB.  Leave at least one full
+		 * block for the final load if another call is needed.
+		 */
+		size_t n = min_t(size_t, len, 32768);
+
+		if (len > n && len - n < GHASH_BLOCK_SIZE)
+			n -= GHASH_BLOCK_SIZE;
+		kernel_fpu_begin_mask(0);
+		gf128hash_x86_fpu(acc, key, data, n, is_ghash);
+		kernel_fpu_end();
+		data += n;
+		len -= n;
+	} while (len);
+	return true;
+}
+
+#define ghash_arch ghash_arch
+static __always_inline bool
+ghash_arch(struct polyval_elem *acc, const struct ghash_key *key,
+	   const u8 *data, size_t len)
+{
+	return gf128hash_x86(acc, &key->k, data, len, true);
+}
+
+#define polyval_arch polyval_arch
+static __always_inline bool
+polyval_arch(struct polyval_elem *acc, const struct polyval_key *key,
+	     const u8 *data, size_t len)
+{
+	return gf128hash_x86(acc, &key->k, data, len, false);
 }
 
 #define ghash_blocks_arch ghash_blocks_arch
@@ -304,7 +318,9 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 			      const struct ghash_key *key, const u8 *data,
 			      size_t nblocks)
 {
-	gf128hash_blocks_x86(acc, &key->k, data, nblocks, true);
+	if (!ghash_arch(acc, key, data, nblocks * GHASH_BLOCK_SIZE))
+		ghash_blocks_generic(acc, &key->k.h_powers[NUM_H_POWERS - 1],
+				     data, nblocks);
 }
 
 #define polyval_blocks_arch polyval_blocks_arch
@@ -312,7 +328,9 @@ static void polyval_blocks_arch(struct polyval_elem *acc,
 				const struct polyval_key *key,
 				const u8 *data, size_t nblocks)
 {
-	gf128hash_blocks_x86(acc, &key->k, data, nblocks, false);
+	if (!polyval_arch(acc, key, data, nblocks * POLYVAL_BLOCK_SIZE))
+		polyval_blocks_generic(acc, &key->k.h_powers[NUM_H_POWERS - 1],
+				       data, nblocks);
 }
 
 #define gf128hash_mod_init_arch gf128hash_mod_init_arch
-- 
2.56.1

