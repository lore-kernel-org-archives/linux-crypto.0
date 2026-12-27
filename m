Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414286;
	b=oqLUTCRz2zyW8YBKSGVEKlzgrfwGxQmWvK2GMfNXqQxpYGkfX3m/DdhwHUe2mjQV8+Hw
	 AZz3OoXjqwnRsms1d4mBG2eIzbpKiGf7cD/tvV3mhbHfhtYDyaUDUDYrm4iwevGgJJxnc
	 JHpwrdTLnk5ok78A7ZeYTMy2J/2pyxvPgHUEwtiI++B9RVJnx/XGQjVA3c2WKSjUuHn9a
	 z05LXfuawiKbSVEUgGz/+Oiyflr5OAD9QXTXczzj+OkcOmTLuJQHCnTySVFKBomAeJN8e
	 TI5jvw3WpE6pbnnbpcacSilhx5jpGHVqphgRj3tPVvkpvtqt/DXFoBcsNPy+JVef0/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t11vZkV8P9B8dWojpuZufsHuxNV2jIt3fFlMc2qwKHo=;
	b=Asw+F13uE9UzlSN0d7SQ8CXgcEYp29tTCb+OraZT1340oDkc7utwOCGhOumsBlbqPrCt
	 9/yX1xL7ZukvwP0swaKfRqBtSWrw205+CPcQUXyfADbfAJPexxDxR2KltGjvAcMcZ0B4I
	 UiAzPW9OJlMQIUT7+RPnLDqgV1PsxKzmdVYXhSqrA+d236icHlYpd42ICz/z+zKLm3S7r
	 J10XL5mjZWwIo11Y1KD9AVpzJtqS9lNgSGkYbni+NvX7mcfRLMEGMSEWGGfrHaBlvepNq
	 fR40Slbt0I4qkeVsuimTeW+itPD3kUi5YqGflL3QCRR4D4rR+5ZoWfXb/cRRCDna6kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=hcKr4Ed6;
	arc=none smtp.remote-ip=209.85.210.225
Received: from mail-pf1-f225.google.com (mail-pf1-f225.google.com [209.85.210.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D2C606A32C
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D2C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=hcKr4Ed6
Received: by mail-pf1-f225.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso2998721b3a.1
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 15:31:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414286; x=1799019086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t11vZkV8P9B8dWojpuZufsHuxNV2jIt3fFlMc2qwKHo=;
        b=edQDEZ65zmD0yAbju9RFO2rAORMdmLP3Ww9HKyM6AL8376sNWwbu+MC/GM9xepkewg
         3FYaQ/ckFBV/8vK+Xc7hPd0o83beAWP1iJcI01DS5/r3G20JYLb8Y8ylSjC4BlDo6nrJ
         9ZjlVq8SiFaHzyVBzO4JwpbLGb49sswAXbDn4JVgD/8QVYa7WqlARLD+wJ3lLGw1YPIC
         v+UsFpkNimcyuzFXdG86WNW3o7Jq0qM+pBhqVANarYE/iBYW96Uv9i0NK6m2q4lsdrb+
         CkaGNUdyd3/Oo6Q3Aq0S80s6ai4aaiRIf1GHmdefGJqF5NT8VaV5k0FeU2vPXW2I5d8t
         aFaQ==
X-Forwarded-Encrypted: i=1; AL+hErG73K87nUmyhn8LL+7wBovXBC0sMgfZOyCjpO7Xvl2mX04i/bwDtudxssi6g/JF+z5WjDYagXHdaKEiLUI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDNPJ9iKS4nOydnD/lC6YajV6zjrrfCl1lUvonklFpa+YAw1Aa
	mMwL4T+Dwtgx2VxrDNSFkSyF32ZcnJfQaMDmeu4azaf6AONPRkpP8XEsINFCtrvspjs64vbkC4v
	vViStQwLfUVJL3AJeuh564C/NEuYNggbx6F+PQW4=
X-Gm-Gg: AZFdTZcEM8k3ozPdWSAP5nQaF1QnQ+rxSQgpuG61EZvymfX793XQv9c9qM6eZvRzJ7i
	t4iISqiUo+bTHqPKEjIKOQ13qtMSFy6yBOzFFAEjSJFXVeruMuyBRHqsJrC7mg3FHrV7+SkC3OE
	0muDT32PNMUQfMjM9RCEBKlNaXvm9xTfQa5nqhVNdIV99v+sgJndj7PUrZ/JLk6CO+vf09s3Fir
	kHf3quHr9kznZ8vmjpGLWQxcscvUu1/K0xbWyRgrcg8NjxYxYnbnl5qVo6FeeAMVMc80M4UjsbI
	nwaIxMeMrS1Wuj4t3QQ2aR5iTbIV7yjZ+0z2xAoVNp3oMiv0oY2Jkug4ona2szd69X5o2lMFJ/I
	ddVoN60DtJU99
X-Received: by 2002:a17:90b:3a43:b0:3bb:7853:57e7 with SMTP id 98e67ed59e1d1-3bbbb443edfmr10029892a91.9.1798414285788;
        Sun, 27 Dec 2026 15:31:25 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm16820650a91.5.2026.12.27.15.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:31:25 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798414282;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=t11vZkV8P9B8dWojpuZufsHuxNV2jIt3fFlMc2qwKHo=;
	b=hcKr4Ed6qrKrW/H61jJQ46xQ6tcOf9BVkUFiGQNdzRAJuTt29JnlgcMEPpasIsMTfpU+5C
	M2AqUCxcBMO1QC/7wBtaid6e0RYSf9SHA6Vyp4JlDtyysHnkIoKDS3Wg0pphxd4tRLfZtB
	NV2cUiMv3e8p8EERdafoEm2QDEF9W1c=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id 17d65579 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sun, 27 Dec 2026 23:31:22 +0000 (UTC)
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Subject: [PATCH crypto 3/3] crypto: x86 - fold GHASH and POLYVAL tails into the last reduction
Date: Mon, 28 Dec 2026 00:31:04 +0100
Message-ID: <20261227233104.250660-4-Jason@zx2c4.com>
In-Reply-To: <20261227233104.250660-1-Jason@zx2c4.com>
References: <20261227233104.250660-1-Jason@zx2c4.com>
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

A final partial block normally costs a second FPU twiddle and a
dependent multiplication, but we can make things much faster by just
folding the tail into the main calculation. To do this we let the AVX
routines take a byte count, instead of the block count, and then
zero-pad the final fragment.

Also add a kunit test for each of these, to exercise every alignment and
stride remainder up to two eight-block strides, and also make sure to
not read out of bounds bytes beyond the tail.

Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
---
 include/crypto/gf128hash.h          | 23 ++-------
 lib/crypto/gf128hash.c              | 34 ++++++++++++++
 lib/crypto/tests/ghash_kunit.c      | 26 ++++++++++
 lib/crypto/tests/polyval_kunit.c    | 26 ++++++++++
 lib/crypto/x86/gf128hash.h          | 50 ++++++++++++++++----
 lib/crypto/x86/polyval-pclmul-avx.S | 73 ++++++++++++++++++++++++-----
 6 files changed, 193 insertions(+), 39 deletions(-)

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 5431e8652c9e..555ba0d38a5c 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -248,15 +248,8 @@ void polyval_final(struct polyval_ctx *ctx, u8 out[POLYVAL_BLOCK_SIZE]);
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
@@ -267,15 +260,7 @@ static inline void ghash(const struct ghash_key *key, const u8 *data,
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
index 2650603d8ba8..216f9be77a7b 100644
--- a/lib/crypto/gf128hash.c
+++ b/lib/crypto/gf128hash.c
@@ -339,6 +339,23 @@ void ghash_final(struct ghash_ctx *ctx, u8 out[GHASH_BLOCK_SIZE])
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
@@ -416,6 +433,23 @@ void polyval_final(struct polyval_ctx *ctx, u8 out[POLYVAL_BLOCK_SIZE])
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
index 68b3837a3607..648da7d2a2fa 100644
--- a/lib/crypto/tests/ghash_kunit.c
+++ b/lib/crypto/tests/ghash_kunit.c
@@ -57,6 +57,31 @@ static void test_ghash_allones_key_and_message(struct kunit *test)
 			   sizeof(hash));
 }
 
+/* Test the one-shot interface with doing the update interface a single byte at
+ * a time. The input data is always right next to the unmapped guard page, to
+ * make sure that ghash() isn't reading too much, and to test alignments.
+ */
+static void test_ghash_partial_stride(struct kunit *test)
+{
+	u8 expected[GHASH_BLOCK_SIZE], actual[GHASH_BLOCK_SIZE];
+	const size_t max_len = 16 * GHASH_BLOCK_SIZE;
+	u8 *end = test_buf + TEST_BUF_LEN;
+	struct ghash_ctx ctx;
+
+	rand_bytes(end - max_len, max_len);
+	for (size_t len = 0; len <= max_len; len++) {
+		u8 *data = end - len;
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
 #define MAX_LEN_FOR_KEY_CHECK 1024
 
 /*
@@ -175,6 +200,7 @@ static void ghash_suite_exit(struct kunit_suite *suite)
 static struct kunit_case ghash_test_cases[] = {
 	HASH_KUNIT_CASES,
 	KUNIT_CASE(test_ghash_allones_key_and_message),
+	KUNIT_CASE(test_ghash_partial_stride),
 	KUNIT_CASE(test_ghash_with_guarded_key),
 	KUNIT_CASE(test_ghash_with_minimally_aligned_key),
 	KUNIT_CASE(test_ghash_preparekey_in_irqs),
diff --git a/lib/crypto/tests/polyval_kunit.c b/lib/crypto/tests/polyval_kunit.c
index d1f53a690ab8..c97758a617c4 100644
--- a/lib/crypto/tests/polyval_kunit.c
+++ b/lib/crypto/tests/polyval_kunit.c
@@ -84,6 +84,31 @@ static void test_polyval_allones_key_and_message(struct kunit *test)
 			   sizeof(hash));
 }
 
+/* Test the one-shot interface with doing the update interface a single byte at
+ * a time. The input data is always right next to the unmapped guard page, to
+ * make sure that polyval() isn't reading too much, and to test alignments.
+ */
+static void test_polyval_partial_stride(struct kunit *test)
+{
+	u8 expected[POLYVAL_BLOCK_SIZE], actual[POLYVAL_BLOCK_SIZE];
+	const size_t max_len = 16 * POLYVAL_BLOCK_SIZE;
+	u8 *end = test_buf + TEST_BUF_LEN;
+	struct polyval_ctx ctx;
+
+	rand_bytes(end - max_len, max_len);
+	for (size_t len = 0; len <= max_len; len++) {
+		u8 *data = end - len;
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
 #define MAX_LEN_FOR_KEY_CHECK 1024
 
 /*
@@ -204,6 +229,7 @@ static struct kunit_case polyval_test_cases[] = {
 	HASH_KUNIT_CASES,
 	KUNIT_CASE(test_polyval_rfc8452_testvec),
 	KUNIT_CASE(test_polyval_allones_key_and_message),
+	KUNIT_CASE(test_polyval_partial_stride),
 	KUNIT_CASE(test_polyval_with_guarded_key),
 	KUNIT_CASE(test_polyval_with_minimally_aligned_key),
 	KUNIT_CASE(test_polyval_preparekey_in_irqs),
diff --git a/lib/crypto/x86/gf128hash.h b/lib/crypto/x86/gf128hash.h
index 861977fe7292..99ac835ec89b 100644
--- a/lib/crypto/x86/gf128hash.h
+++ b/lib/crypto/x86/gf128hash.h
@@ -20,12 +20,12 @@ asmlinkage void polyval_mul_pclmul_avx(struct polyval_elem *a,
 asmlinkage void ghash_blocks_pclmul(struct polyval_elem *acc,
 				    const struct polyval_elem *key,
 				    const u8 *data, size_t nblocks);
-asmlinkage void ghash_blocks_pclmul_avx(struct polyval_elem *acc,
-					const struct ghash_key *key,
-					const u8 *data, size_t nblocks);
-asmlinkage void polyval_blocks_pclmul_avx(struct polyval_elem *acc,
-					  const struct polyval_key *key,
-					  const u8 *data, size_t nblocks);
+asmlinkage void ghash_pclmul_avx(struct polyval_elem *acc,
+				 const struct ghash_key *key,
+				 const u8 *data, size_t len);
+asmlinkage void polyval_pclmul_avx(struct polyval_elem *acc,
+				   const struct polyval_key *key,
+				   const u8 *data, size_t len);
 
 /* The last entry already holds H in POLYVAL representation. */
 static void precompute_powers(struct polyval_elem *h)
@@ -92,6 +92,39 @@ static void polyval_mul_arch(struct polyval_elem *acc,
 	polyval_mul_x86(acc, &key->h_powers[NUM_H_POWERS - 1]);
 }
 
+static bool gf128hash_can_use_avx(size_t len)
+{
+	static_assert(GHASH_BLOCK_SIZE == POLYVAL_BLOCK_SIZE);
+	return len >= GHASH_BLOCK_SIZE && len <= 4096 &&
+	       static_branch_likely(&have_pclmul_avx) && irq_fpu_usable();
+}
+
+#define ghash_arch ghash_arch
+static bool ghash_arch(struct polyval_elem *acc, const struct ghash_key *key,
+		       const u8 *data, size_t len)
+{
+	if (!gf128hash_can_use_avx(len))
+		return false;
+
+	kernel_fpu_begin();
+	ghash_pclmul_avx(acc, key, data, len);
+	kernel_fpu_end();
+	return true;
+}
+
+#define polyval_arch polyval_arch
+static bool polyval_arch(struct polyval_elem *acc, const struct polyval_key *key,
+			 const u8 *data, size_t len)
+{
+	if (!gf128hash_can_use_avx(len))
+		return false;
+
+	kernel_fpu_begin();
+	polyval_pclmul_avx(acc, key, data, len);
+	kernel_fpu_end();
+	return true;
+}
+
 #define ghash_blocks_arch ghash_blocks_arch
 static void ghash_blocks_arch(struct polyval_elem *acc,
 			      const struct ghash_key *key,
@@ -107,7 +140,8 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 
 			kernel_fpu_begin();
 			if (static_branch_likely(&have_pclmul_avx))
-				ghash_blocks_pclmul_avx(acc, key, data, n);
+				ghash_pclmul_avx(acc, key, data,
+						 n * GHASH_BLOCK_SIZE);
 			else
 				ghash_blocks_pclmul(acc, h, data, n);
 			kernel_fpu_end();
@@ -131,7 +165,7 @@ static void polyval_blocks_arch(struct polyval_elem *acc,
 					 4096 / POLYVAL_BLOCK_SIZE);
 
 			kernel_fpu_begin();
-			polyval_blocks_pclmul_avx(acc, key, data, n);
+			polyval_pclmul_avx(acc, key, data, n * POLYVAL_BLOCK_SIZE);
 			kernel_fpu_end();
 			data += n * POLYVAL_BLOCK_SIZE;
 			nblocks -= n;
diff --git a/lib/crypto/x86/polyval-pclmul-avx.S b/lib/crypto/x86/polyval-pclmul-avx.S
index 7c42eebf9187..fe2590ed3723 100644
--- a/lib/crypto/x86/polyval-pclmul-avx.S
+++ b/lib/crypto/x86/polyval-pclmul-avx.S
@@ -27,6 +27,7 @@
 
 #define STRIDE_BLOCKS 8
 
+#define TAIL %xmm6
 #define GSTAR %xmm7
 #define PL %xmm8
 #define PH %xmm9
@@ -40,8 +41,11 @@
 #define ACCUMULATOR %rdi
 #define KEY_POWERS %rsi
 #define MSG %rdx
-#define BLOCKS_LEFT %rcx
+#define LEN %rcx
+#define BLOCKS_LEFT %rcx /* after splitting LEN */
 #define TMP %rax
+#define TAIL_LEN %r8
+#define H_PTR %r9
 
 .section    .rodata.cst16.gstar, "aM", @progbits, 16
 .align 16
@@ -49,8 +53,12 @@
 .Lgstar:
 	.quad 0xc200000000000000, 0xc200000000000000
 
-.section .rodata.cst16.bswap_mask, "aM", @progbits, 16
+.section .rodata
 .align 16
+/* Index from .Lpad by -tail_len for POLYVAL, +tail_len for GHASH. */
+	.octa 0x0f0e0d0c0b0a09080706050403020100
+.Lpad:
+	.fill 16, 1, 0x80
 .Lbswap_mask:
 	.octa 0x000102030405060708090a0b0c0d0e0f
 
@@ -247,14 +255,28 @@
 .endm
 
 /*
- * Process BLOCKS_LEFT blocks, where 0 < BLOCKS_LEFT < STRIDE_BLOCKS
+ * Process up to seven full blocks and an optional zero-padded block.
  */
 .macro partial_stride
+	test BLOCKS_LEFT, BLOCKS_LEFT
+	jnz 1f
+	/* Only the zero-padded block remains. */
+	vpxor SUM, TAIL, %xmm0
+	movups (H_PTR), %xmm1
+	schoolbook1_noload
+	jmp .Lreduce\@
+1:
 	mov BLOCKS_LEFT, TMP
 	shlq $4, TMP
 	addq $(16*STRIDE_BLOCKS), KEY_POWERS
 	subq TMP, KEY_POWERS
 
+	/* Reserve H^1 for the zero-padded block. */
+	test TAIL_LEN, TAIL_LEN
+	jz 1f
+	subq $16, KEY_POWERS
+1:
+
 	load_msg 0
 	pxor SUM, %xmm0
 	movups (KEY_POWERS), %xmm1
@@ -279,6 +301,11 @@
 	jz .LpartialDone\@
 	schoolbook1 1
 .LpartialDone\@:
+	test TAIL_LEN, TAIL_LEN
+	jz .Lreduce\@
+	movaps TAIL, %xmm0
+	mul_add (H_PTR)
+.Lreduce\@:
 	schoolbook2
 	montgomery_reduction SUM
 .endm
@@ -305,21 +332,40 @@ SYM_FUNC_END(polyval_mul_pclmul_avx)
 /*
  * Perform polynomial evaluation as specified by POLYVAL.  This computes:
  *	h^n * accumulator + h^n * m_0 + ... + h^1 * m_{n-1}
- * where n=nblocks, h is the hash key, and m_i are the message blocks.
+ * where n=ceil(len/16), h is the hash key, and m_i are the message blocks.
  *
  * rdi - pointer to the accumulator
  * rsi - pointer to precomputed key powers h^8 ... h^1
  * rdx - pointer to message blocks
- * rcx - number of blocks to hash
+ * rcx - length in bytes, at least 16.
  *
  * GHASH additionally reverses the bytes of each input block.
  */
-.macro hash_blocks ghash
+.macro hash_bytes ghash
 	.set .Lghash, \ghash
 	vmovdqa .Lgstar(%rip), GSTAR
 	.if \ghash
 	movaps .Lbswap_mask(%rip), BSWAP
 	.endif
+	mov LEN, TAIL_LEN
+	and $15, TAIL_LEN
+	jz 1f
+	/*
+	 * Read the last 16 bytes, overlapping the preceding full block.
+	 * Select only the final TAIL_LEN bytes, padding on the right for
+	 * POLYVAL or reversing and padding on the left for GHASH.
+	 */
+	movups -16(MSG,LEN), TAIL
+	lea .Lpad(%rip), TMP
+	.if \ghash
+	vpshufb (TMP,TAIL_LEN), TAIL, TAIL
+	.else
+	sub TAIL_LEN, TMP
+	vpshufb (TMP), TAIL, TAIL
+	.endif
+	lea (16*(STRIDE_BLOCKS-1))(KEY_POWERS), H_PTR
+1:
+	shr $4, LEN
 	movups (ACCUMULATOR), SUM
 	subq $STRIDE_BLOCKS, BLOCKS_LEFT
 	js .LstrideLoopExit\@
@@ -334,22 +380,25 @@ SYM_FUNC_END(polyval_mul_pclmul_avx)
 	montgomery_reduction SUM
 .LstrideLoopExit\@:
 	add $STRIDE_BLOCKS, BLOCKS_LEFT
+	/* Skip the partial stride only if both counts are zero. */
+	mov BLOCKS_LEFT, TMP
+	or TAIL_LEN, TMP
 	jz .LskipPartial\@
 	partial_stride
 .LskipPartial\@:
 	movups SUM, (ACCUMULATOR)
 .endm
 
-SYM_FUNC_START(polyval_blocks_pclmul_avx)
+SYM_FUNC_START(polyval_pclmul_avx)
 	FRAME_BEGIN
-	hash_blocks 0
+	hash_bytes 0
 	FRAME_END
 	RET
-SYM_FUNC_END(polyval_blocks_pclmul_avx)
+SYM_FUNC_END(polyval_pclmul_avx)
 
-SYM_FUNC_START(ghash_blocks_pclmul_avx)
+SYM_FUNC_START(ghash_pclmul_avx)
 	FRAME_BEGIN
-	hash_blocks 1
+	hash_bytes 1
 	FRAME_END
 	RET
-SYM_FUNC_END(ghash_blocks_pclmul_avx)
+SYM_FUNC_END(ghash_pclmul_avx)
-- 
2.56.1

