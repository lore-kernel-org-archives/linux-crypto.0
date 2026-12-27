Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798404458;
	b=hHAGvtC+AXeW/D7DjvxEETVEYt4+TBmPl1cXMRC/Lt+EAB/EztpJnQPwfLrmLUZiU3E1
	 CifnwMdX2/Ktq1zrSdsVB9kHrTEoxKvO65L95NLNZZMnvFitsWxqsAVdw/6XXP1QoyC5c
	 0tf42sNpZwVldbSMXhVrm2791me0Ecg9P0CMo1DPFkNXUUda5eXWOReQECbsy4AI5UnD8
	 O/QmPsLfin3m74e+QFaxQMh05NhiK4eMBX/eO2sSTIDxTG2JduGQwKTxaB6D8/7weB7OE
	 hZZg5lSDNCqb2g6q40DKwKrdSs0M2UpespSZCtgAKUVmlRNoCBywt7QTOAr9oOeyUzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798404458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C0qCGQC7HV/4tcwC5ekLoI7y8C+UCw66ns30Q9Mgq1c=;
	b=deNpZ8iPOWdYZag3qMYnPCFrdJwvVELHky4LwVG0bWJBxvsAoCJXgl6C0vCXKgXsXb7W
	 Lzal66qQxvnBBPMF8hZVOO3/AgU4ELX9sJHtpmVEPkRoMi3O/Dhv5PUIBER+qQFMSKZuy
	 usvOdHk91oGK7e+3BMwB43WRrvL+zd1yHHlDBgej8Wa248cJ2oewF3YYZO5waTxb6e3PT
	 2j6hgigAOW2ZkJKmwZGTM7ARYnlavFcUVmVUdqOJ+8fPuln9ZV1o4+ehphgeTr4mpsyyN
	 9BxuahV8JtS0WzL+5kMsUiGDjbsZR3fItIQsnqYGPMOq0+a54/FTdNqksZHUiRm4cdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4YdIR2a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F33606A31A
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 20:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b4YdIR2a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 884AE1F000D9;
	Sun, 27 Dec 2026 20:47:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798404457;
	bh=C0qCGQC7HV/4tcwC5ekLoI7y8C+UCw66ns30Q9Mgq1c=;
	h=From:To:Cc:Subject:Date;
	b=b4YdIR2a+AM0Y0Qj5m7pzlpKzzCWmhgMhhBJfI0MAoSJ7qIHjB6U4x1B+zoDqBW41
	 mWG0s3eFUc0DEVSn/M7ywnX/uME57y+UkUU7ybHVbv/z+NsdozUnKJbtKw7mjGVLOS
	 SyITg3buQVhIPjyZq02y8ydLhdH2qmvulQFxDU7cLPP7q0yOL/q1xSk83b5xtxaeFn
	 EZ6VpxugToDjvQwk6Nz+pOEc8+6eqwJcM33M4Pppn3NsNwMOREhp1XfsrUGBytNqms
	 uToEZ2jvY8Gnc5gcLuH2Gyb1Xnam0SritIqMdzO3/kLpYkjXtMjvWvtCohUCY8Y116
	 FG1YejtN0ONRQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH] lib/crypto: tests: Add long-length incremental AEAD and skcipher tests
Date: Sun, 27 Dec 2026 12:47:21 -0800
Message-ID: <20261227204721.177922-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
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

To bound preemption latency while using kernel-mode SIMD/FPU,
arch-optimized symmetric cipher implementations can process data in
chunks, often 4 KiB or 32 KiB.  Of the code tested by
{aead,skcipher}-test-template.h, currently only the x86 AES-GCM code
actually does this, but more code is expected to do it soon.

Commit 50f027997152 ("lib/crypto: tests: Test some longer lengths in
AEAD tests") and commit 048d80634195 ("lib/crypto: tests: Test some
longer lengths in skcipher tests") helped, but testing gaps remain such
as AES-{GCM,CCM} incremental updates and AES-XTS continuation calls.

Therefore, add test_aead_incremental_long() and
test_skcipher_incremental_long() to cover these cases.

Do this instead of simply increasing the max_data_len of
test_aead_incremental_updates() and test_skcipher_incremental() so that
the test runtime does not greatly increase and so that specific edge
cases are tested.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---

This patch is targeting libcrypto-fixes

 lib/crypto/tests/aead-test-template.h     | 146 ++++++++++++++++++++++
 lib/crypto/tests/skcipher-test-template.h | 137 +++++++++++++++-----
 2 files changed, 251 insertions(+), 32 deletions(-)

diff --git a/lib/crypto/tests/aead-test-template.h b/lib/crypto/tests/aead-test-template.h
index 3971ba0223c24..dfc0840d5a855 100644
--- a/lib/crypto/tests/aead-test-template.h
+++ b/lib/crypto/tests/aead-test-template.h
@@ -544,6 +544,151 @@ static void test_aead_incremental_updates(struct kunit *test)
 	}
 }
 
+static size_t aead_min_nonce_len(void)
+{
+	size_t min_len = AEAD_VALID_NONCE_LENS[0];
+
+	for (size_t i = 1; i < ARRAY_SIZE(AEAD_VALID_NONCE_LENS); i++)
+		min_len = min(min_len, AEAD_VALID_NONCE_LENS[i]);
+	return min_len;
+}
+
+/*
+ * Test incremental encryption and decryption with long updates up to 64 KiB,
+ * focusing on common SIMD chunk boundaries of 4 KiB and 32 KiB.  Each length is
+ * tested as a single update, after a small partial-block prefix, and before a
+ * small suffix.  Exact-size guarded buffers are used to detect overruns.
+ */
+static void test_aead_incremental_long(struct kunit *test)
+{
+	static const size_t lens[] = {
+		4095, 4096, 4097, 16384, 32767, 32768, 32769, 65535, 65536,
+	};
+	static const struct {
+		size_t prefix_len;
+		size_t suffix_len;
+	} splits[] = {
+		{ 0, 0 },
+		{ 7, 0 },
+		{ 0, 7 },
+	};
+	const size_t max_len = 7 + 65536;
+	/*
+	 * Use the shortest valid nonce length.  For AES-CCM, longer nonces
+	 * restrict the maximum message length to as little as 65535 bytes.
+	 */
+	const size_t nonce_len = aead_min_nonce_len();
+	size_t tag_len;
+	struct AEAD_KEY *key = aead_alloc_random_key(test, &tag_len);
+	struct AEAD_CTX *ctx = alloc_buf(test, sizeof(*ctx));
+	const u8 *pt_end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	const u8 *ad_end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	const u8 *nonce = alloc_rand_buf(test, nonce_len);
+	u8 *ct_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 *out_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 *tag = alloc_buf(test, tag_len);
+	u8 *tag2 = alloc_buf(test, tag_len);
+	int err;
+
+	for (size_t i = 0; i < ARRAY_SIZE(lens); i++) {
+		const size_t len = lens[i];
+
+		for (size_t j = 0; j < ARRAY_SIZE(splits); j++) {
+			const size_t prefix_len = splits[j].prefix_len;
+			const size_t suffix_len = splits[j].suffix_len;
+			const size_t total_len = prefix_len + len + suffix_len;
+			const u8 *pt, *ad;
+			u8 *ct, *out;
+
+			KUNIT_ASSERT_LE(test, total_len, max_len);
+			pt = pt_end - total_len;
+			ad = ad_end - total_len;
+			ct = ct_end - total_len;
+			out = out_end - total_len;
+
+			/* One-shot encryption and decryption. */
+			memset(ct, 0, total_len);
+			memset(tag, 0, tag_len);
+			err = AEAD_ENCRYPT(ct, pt, total_len, tag, ad,
+					   total_len, nonce, nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			memset(out, 0, total_len);
+			err = AEAD_DECRYPT(out, ct, total_len, tag, ad,
+					   total_len, nonce, nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, pt, out, total_len,
+				"Decryption didn't invert encryption; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+
+			/* Incremental encryption. */
+			memset(out, 0, total_len);
+			memset(tag2, 0, tag_len);
+			err = AEAD_INIT(ctx, total_len, total_len, nonce,
+					nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			if (prefix_len)
+				AEAD_AUTH_UPDATE(ctx, ad, prefix_len);
+			AEAD_AUTH_UPDATE(ctx, ad + prefix_len, len);
+			if (suffix_len)
+				AEAD_AUTH_UPDATE(ctx, ad + prefix_len + len,
+						 suffix_len);
+			if (prefix_len)
+				AEAD_ENCRYPT_UPDATE(ctx, out, pt, prefix_len);
+			AEAD_ENCRYPT_UPDATE(ctx, out + prefix_len,
+					    pt + prefix_len, len);
+			if (suffix_len)
+				AEAD_ENCRYPT_UPDATE(ctx, out + prefix_len + len,
+						    pt + prefix_len + len,
+						    suffix_len);
+			AEAD_ENCRYPT_FINAL(ctx, tag2);
+			KUNIT_ASSERT_TRUE_MSG(
+				test, mem_is_zero(ctx, sizeof(*ctx)),
+				"encrypt_final didn't zeroize context");
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, ct, out, total_len,
+				"One-shot and incremental encryption gave different ciphertexts; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, tag, tag2, tag_len,
+				"One-shot and incremental encryption gave different auth tags; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+
+			/* Incremental decryption. */
+			memset(out, 0, total_len);
+			err = AEAD_INIT(ctx, total_len, total_len, nonce,
+					nonce_len, key);
+			KUNIT_ASSERT_EQ(test, 0, err);
+			if (prefix_len)
+				AEAD_AUTH_UPDATE(ctx, ad, prefix_len);
+			AEAD_AUTH_UPDATE(ctx, ad + prefix_len, len);
+			if (suffix_len)
+				AEAD_AUTH_UPDATE(ctx, ad + prefix_len + len,
+						 suffix_len);
+			if (prefix_len)
+				AEAD_DECRYPT_UPDATE(ctx, out, ct, prefix_len);
+			AEAD_DECRYPT_UPDATE(ctx, out + prefix_len,
+					    ct + prefix_len, len);
+			if (suffix_len)
+				AEAD_DECRYPT_UPDATE(ctx, out + prefix_len + len,
+						    ct + prefix_len + len,
+						    suffix_len);
+			err = AEAD_DECRYPT_FINAL(ctx, tag);
+			KUNIT_ASSERT_EQ_MSG(
+				test, 0, err,
+				"Incremental decryption failed; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+			KUNIT_ASSERT_TRUE_MSG(
+				test, mem_is_zero(ctx, sizeof(*ctx)),
+				"decrypt_final didn't zeroize context");
+			KUNIT_ASSERT_MEMEQ_MSG(
+				test, pt, out, total_len,
+				"One-shot and incremental decryption gave different plaintexts; len=%zu prefix_len=%zu suffix_len=%zu",
+				len, prefix_len, suffix_len);
+		}
+	}
+}
+
 /*
  * Test using guarded buffers for the plaintext, ciphertext, and associated
  * data.  This detects out-of-bounds accesses, even in assembly code.
@@ -1018,6 +1163,7 @@ static void benchmark_aead(struct kunit *test)
 	KUNIT_CASE(test_aead_all_nonce_lens),		\
 	KUNIT_CASE(test_aead_all_tag_lens),		\
 	KUNIT_CASE(test_aead_incremental_updates),	\
+	KUNIT_CASE(test_aead_incremental_long),		\
 	KUNIT_CASE(test_aead_data_buffer_overruns),	\
 	KUNIT_CASE(test_aead_alignment_consistency),	\
 	KUNIT_CASE(test_aead_inplace),			\
diff --git a/lib/crypto/tests/skcipher-test-template.h b/lib/crypto/tests/skcipher-test-template.h
index 6053bc407c001..e1ff8fdaef985 100644
--- a/lib/crypto/tests/skcipher-test-template.h
+++ b/lib/crypto/tests/skcipher-test-template.h
@@ -570,6 +570,106 @@ static void test_skcipher_incremental(struct kunit *test)
 	}
 }
 
+static void skcipher_check_split(struct kunit *test,
+				 const struct SKCIPHER_KEY *key, const u8 *pt,
+				 const u8 *ct, u8 *out, size_t data_len,
+				 size_t split, const u8 *orig_iv,
+				 const u8 *next_iv_enc, const u8 *next_iv_dec)
+{
+	const bool check_iv = skcipher_is_next_iv_defined(data_len);
+	u8 iv[SKCIPHER_IV_BUF_SIZE];
+
+	memset(out, 0, data_len);
+	skcipher_copy_iv(iv, orig_iv);
+	SKCIPHER_ENCRYPT(out, pt, split, iv, key, false);
+	SKCIPHER_ENCRYPT(&out[split], &pt[split], data_len - split, iv, key,
+			 true);
+	KUNIT_ASSERT_MEMEQ_MSG(test, ct, out, data_len,
+			       "Wrong ciphertext with data_len=%zu split=%zu",
+			       data_len, split);
+	if (check_iv)
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, next_iv_enc, iv, SKCIPHER_IV_LEN,
+			"Wrong next IV after encryption with data_len=%zu split=%zu",
+			data_len, split);
+
+	memset(out, 0, data_len);
+	skcipher_copy_iv(iv, orig_iv);
+	SKCIPHER_DECRYPT(out, ct, split, iv, key, false);
+	SKCIPHER_DECRYPT(&out[split], &ct[split], data_len - split, iv, key,
+			 true);
+	KUNIT_ASSERT_MEMEQ_MSG(test, pt, out, data_len,
+			       "Wrong plaintext with data_len=%zu split=%zu",
+			       data_len, split);
+	if (check_iv)
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, next_iv_dec, iv, SKCIPHER_IV_LEN,
+			"Wrong next IV after decryption with data_len=%zu split=%zu",
+			data_len, split);
+}
+
+/*
+ * Test incremental encryption and decryption with long updates up to 64 KiB,
+ * focusing on common SIMD chunk boundaries of 4 KiB and 32 KiB.  Each length is
+ * tested after a minimal non-final prefix and, when aligned, before a minimal
+ * suffix.  Exact-size guarded buffers are used to detect overruns.
+ */
+static void test_skcipher_incremental_long(struct kunit *test)
+{
+	static const size_t lens[] = {
+		4080,  4095,  4096,  4097,  4112,  16384, 32752,
+		32767, 32768, 32769, 32784, 65520, 65535, 65536,
+	};
+	const size_t prefix_len =
+		max(SKCIPHER_MIN_DATA_LEN, SKCIPHER_NONFINAL_DATA_LEN_ALIGN);
+	const size_t max_len = prefix_len + 65536;
+	const struct skcipher_test_keys *keys = skcipher_alloc_test_keys(test);
+	const u8 *pt_end = alloc_guarded_rand_buf(test, max_len) + max_len;
+	u8 *ct_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 *out_end = alloc_guarded_buf(test, max_len) + max_len;
+	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
+	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
+	u8 next_iv_dec[SKCIPHER_IV_BUF_SIZE];
+
+	for (size_t i = 0; i < ARRAY_SIZE(lens); i++) {
+		const size_t len = lens[i];
+		const size_t data_len = prefix_len + len;
+		const struct SKCIPHER_KEY *key = skcipher_pick_key(keys, i);
+		const u8 *pt;
+		u8 *ct, *out;
+
+		if (!skcipher_is_data_len_valid(len))
+			continue;
+
+		KUNIT_ASSERT_LE(test, data_len, max_len);
+		pt = pt_end - data_len;
+		ct = ct_end - data_len;
+		out = out_end - data_len;
+
+		rand_bytes(orig_iv, sizeof(orig_iv));
+
+		/* Compute the expected results using one-shot en/decryption. */
+		memset(ct, 0, data_len);
+		skcipher_copy_iv(next_iv_enc, orig_iv);
+		SKCIPHER_ENCRYPT(ct, pt, data_len, next_iv_enc, key, false);
+		memset(out, 0, data_len);
+		skcipher_copy_iv(next_iv_dec, orig_iv);
+		SKCIPHER_DECRYPT(out, ct, data_len, next_iv_dec, key, false);
+		KUNIT_ASSERT_MEMEQ_MSG(
+			test, pt, out, data_len,
+			"Decryption didn't invert encryption; data_len=%zu",
+			data_len);
+
+		skcipher_check_split(test, key, pt, ct, out, data_len,
+				     prefix_len, orig_iv, next_iv_enc,
+				     next_iv_dec);
+		if (len % SKCIPHER_NONFINAL_DATA_LEN_ALIGN == 0)
+			skcipher_check_split(test, key, pt, ct, out, data_len,
+					     len, orig_iv, next_iv_enc,
+					     next_iv_dec);
+	}
+}
+
 static void skcipher_check_all_splits(struct kunit *test,
 				      const struct SKCIPHER_KEY *key,
 				      const u8 *pt, u8 *ct, u8 *out,
@@ -578,13 +678,10 @@ static void skcipher_check_all_splits(struct kunit *test,
 	u8 orig_iv[SKCIPHER_IV_BUF_SIZE];
 	u8 next_iv_enc[SKCIPHER_IV_BUF_SIZE];
 	u8 next_iv_dec[SKCIPHER_IV_BUF_SIZE];
-	u8 iv[SKCIPHER_IV_BUF_SIZE];
 
 	rand_bytes(orig_iv, sizeof(orig_iv));
 
 	for (size_t data_len = 0; data_len <= max_data_len; data_len++) {
-		bool check_iv = skcipher_is_next_iv_defined(data_len);
-
 		if (!skcipher_is_data_len_valid(data_len))
 			continue;
 
@@ -597,35 +694,10 @@ static void skcipher_check_all_splits(struct kunit *test,
 
 		for (size_t split = SKCIPHER_MIN_DATA_LEN;
 		     split + SKCIPHER_MIN_DATA_LEN <= data_len;
-		     split += SKCIPHER_NONFINAL_DATA_LEN_ALIGN) {
-			skcipher_copy_iv(iv, orig_iv);
-			SKCIPHER_ENCRYPT(out, pt, split, iv, key, false);
-			SKCIPHER_ENCRYPT(&out[split], &pt[split],
-					 data_len - split, iv, key, true);
-			KUNIT_ASSERT_MEMEQ_MSG(
-				test, ct, out, data_len,
-				"Wrong ciphertext with data_len=%zu split=%zu",
-				data_len, split);
-			if (check_iv)
-				KUNIT_ASSERT_MEMEQ_MSG(
-					test, next_iv_enc, iv, SKCIPHER_IV_LEN,
-					"Wrong next IV after encryption with data_len=%zu split=%zu",
-					data_len, split);
-
-			skcipher_copy_iv(iv, orig_iv);
-			SKCIPHER_DECRYPT(out, ct, split, iv, key, false);
-			SKCIPHER_DECRYPT(&out[split], &ct[split],
-					 data_len - split, iv, key, true);
-			KUNIT_ASSERT_MEMEQ_MSG(
-				test, pt, out, data_len,
-				"Wrong plaintext with data_len=%zu split=%zu",
-				data_len, split);
-			if (check_iv)
-				KUNIT_ASSERT_MEMEQ_MSG(
-					test, next_iv_dec, iv, SKCIPHER_IV_LEN,
-					"Wrong next IV after decryption with data_len=%zu split=%zu",
-					data_len, split);
-		}
+		     split += SKCIPHER_NONFINAL_DATA_LEN_ALIGN)
+			skcipher_check_split(test, key, pt, ct, out, data_len,
+					     split, orig_iv, next_iv_enc,
+					     next_iv_dec);
 	}
 }
 
@@ -1223,6 +1295,7 @@ static void benchmark_skcipher(struct kunit *test)
 #ifdef SKCIPHER_INCREMENTAL
 #define SKCIPHER_INCREMENTAL_KUNIT_CASES			\
 	KUNIT_CASE(test_skcipher_incremental),			\
+	KUNIT_CASE(test_skcipher_incremental_long),		\
 	KUNIT_CASE(test_skcipher_incremental_all_splits),
 #else
 #define SKCIPHER_INCREMENTAL_KUNIT_CASES

base-commit: a79bf1f88dfcc4669a7b8c8dd1dcf354deda32bc
-- 
2.98.0

