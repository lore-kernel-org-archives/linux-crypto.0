Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666792;
	b=KRDrLfhW5RLc5z6ozPj7XdAj7p0ZhftPQ93b4kCX+1gzU3LSzPXfSj1f7VdCfkEMZAfB
	 FAqm105AFMPlHWH5zgG8potid4BgN/ZEOwXT53yc0Mc0hg7AGJn/3TU4yakoeOuLV9PK8
	 xqr609NxZpXobv/hiIpdiUst7uMqsf7jd/HF609UIXKwnn1sV4M+V8dauaNOz7JyI6J3/
	 DpOmE91LXYsoLBBZ3lwryqik7pvPHmVWZwOn7kSpa9Ibk3EXKStdyoNlPQQZRTvgKzz7B
	 XKnktJN8cc9V4SRxpPIRMCUEABBTv22x3X76VMLQOpAPOTvypaPsBQQgXrpuHQG32sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666792;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=kLklrhwTUwGVs2r/AK00TrID5Y+1i7vK0duL8CUJhYk=;
	b=HInUCwkD3gJkgHsg7rUhPMs0gC7Y0bsKBYza2avTZxAaP2JFMYGztBuBEEhYg8OaQ7qg
	 W5Q5J5QZbfVLgHwt03TrJpRDu7LCP8eiiJ1n/gFZNV5t0sF+Sk7zWMMDa/jjK9Op0gWUB
	 5/33d6xNg27F1GnKnWa0g/RgISyyBVvQwpUT0mxVFyI6AdYlclJRhGcQHV6BO2A7Bc8Sa
	 QkQyDOv1tEDNtUBZzLoLXtIaAEkFNqZ3Cl4vzFQdFe0JmrnKsZMXCnFeRMu7E4uxO4CcD
	 duyfDPZDQ8TfKB2M7d4r1w7qhjBDj83T5KQO7lxYVNYk7CQK04209NiU7O3plAWkcPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b="K5oid/kS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.15
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com [165.173.182.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92382606A31D;
	Mon,  7 Dec 2026 18:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=K5oid/kS
ARC-Seal: i=1; a=rsa-sha256; t=1796666779; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DcdXB9dnY2tfzHDI8zsxMxDvxYn9CXA6Tecg7jEXVAdyJIwwTyo+0QzvtX62072j3YtxxYKgCuekVequIPFwhx8UAP24XAV6dmIYxZj/9SKnT3sLbDa1X0G3N33g6viwtRXylKEutBECOInWo9bK8TqButcwok42EVeBLe2HoYs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796666779; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=kLklrhwTUwGVs2r/AK00TrID5Y+1i7vK0duL8CUJhYk=; 
	b=NbcEBF6dKNaXSkldeOznXm/rYNsdDmPWXhXYHrThooOvFpEjrY3Ynwkti4W6knT5v6CH4DketFjQqwDUhpqW/PYaNvKk8SSBWqYxv3hKl2Xr/uu7pHRCfwxrnwREy4BCACkUwRl/LhxYIduU8han+7MAUKNuhP91NzquvFHKwFY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=K5oid/kSw3VZAUwBHi70rr0drtToutIhgXBG1YT5gI34Sktd06So8jo3QLErYqvKpYH5rA9H0Srj8OOJY+sDywJBvWPxVgvuOaMCIhn45Zps+yHp6dJA6uAWSzRo2D3PjeFAOwQgdEESVbn5juOHU5y97FgarZ/g6ynN50+tzKc=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=kLklrhwTUwGVs2r/AK00TrID5Y+1i7vK0duL8CUJhYk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796666777081234.2522510132237;
	Mon, 7 Dec 2026 10:06:17 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] lib/crypto: Add an Adiantum library
Date: Mon,  7 Dec 2026 10:06:00 -0800
Message-ID: <20261207180601.58663-2-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
References: <20261207180601.58663-1-laveeshb@laveeshbansal.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

Add an Adiantum library to lib/crypto, with an interface like the AES-XTS
library: it works on contiguous buffers. The code is moved from
crypto/adiantum.c.

crypto/adiantum.c becomes a wrapper around the library. The algorithm and
driver names do not change. The single-page fast path is now taken only
when both the source and the destination are in one page; the old code
checked them separately.

Signed-off-by: Laveesh Bansal <laveeshb@laveeshbansal.com>
---
Notes:

1. I tested this on arm64, x86_64, i386 (with HIGHMEM) and
s390x (all in QEMU). The functional tests passed.

2. For the speed test, I ran tcrypt for sizes from 16 to 4096 bytes
on x86_64 and arm64 (both KVM guests). These are the ones where I found
notable differences with the patch compared to the base:
(the numbers are median time per request)

 - 16 bytes x86_64 Ice Lake: went up from 75.8 ns to 84.4 ns
 - 16 bytes x86_64 Kaby Lake: went up from 132.3 ns to 152.4 ns
 - 16 bytes arm64: went up from 36.3 ns to 41.8 ns

The rest were within 4% of the base on Ice Lake and arm64,
and within 8% on Kaby Lake. I can share full test results if needed.

 .../crypto/libcrypto-unauth-encryption.rst    |   7 +
 crypto/Kconfig                                |   6 +-
 crypto/adiantum.c                             | 512 ++++--------------
 include/crypto/adiantum.h                     | 107 ++++
 include/crypto/internal/adiantum.h            |  69 +++
 lib/crypto/Kconfig                            |  10 +
 lib/crypto/Makefile                           |   3 +
 lib/crypto/adiantum.c                         | 369 +++++++++++++
 8 files changed, 658 insertions(+), 425 deletions(-)
 create mode 100644 include/crypto/adiantum.h
 create mode 100644 include/crypto/internal/adiantum.h
 create mode 100644 lib/crypto/adiantum.c

diff --git a/Documentation/crypto/libcrypto-unauth-encryption.rst b/Documentation/crypto/libcrypto-unauth-encryption.rst
index b4639b8927c6c..60fc0785db783 100644
--- a/Documentation/crypto/libcrypto-unauth-encryption.rst
+++ b/Documentation/crypto/libcrypto-unauth-encryption.rst
@@ -20,6 +20,13 @@ block ciphers in XTS mode.  The legitimate use cases for these algorithms are:
 
 Besides the above, these shouldn't be used.
 
+Adiantum
+--------
+
+This API provides support for the Adiantum length-preserving encryption mode.
+
+.. kernel-doc:: include/crypto/adiantum.h
+
 AES-CBC and AES-CBC-CTS
 -----------------------
 
diff --git a/crypto/Kconfig b/crypto/Kconfig
index 19195d646fe7d..550a55ea5234d 100644
--- a/crypto/Kconfig
+++ b/crypto/Kconfig
@@ -589,11 +589,7 @@ menu "Length-preserving ciphers and modes"
 
 config CRYPTO_ADIANTUM
 	tristate "Adiantum"
-	select CRYPTO_LIB_AES
-	select CRYPTO_LIB_CHACHA
-	select CRYPTO_LIB_NH
-	select CRYPTO_LIB_POLY1305
-	select CRYPTO_LIB_POLY1305_GENERIC
+	select CRYPTO_LIB_ADIANTUM
 	select CRYPTO_SKCIPHER
 	help
 	  Adiantum tweakable, length-preserving encryption mode
diff --git a/crypto/adiantum.c b/crypto/adiantum.c
index 93abfe32e913c..2657e58de1fd3 100644
--- a/crypto/adiantum.c
+++ b/crypto/adiantum.c
@@ -5,126 +5,18 @@
  * Copyright 2018 Google LLC
  */
 
-/*
- * Adiantum is a tweakable, length-preserving encryption mode designed for fast
- * and secure disk encryption, especially on CPUs without dedicated crypto
- * instructions.  Adiantum encrypts each sector using the XChaCha12 stream
- * cipher, two passes of an ε-almost-∆-universal (ε-∆U) hash function based on
- * NH and Poly1305, and an invocation of the AES-256 block cipher on a single
- * 16-byte block.  See the paper for details:
- *
- *	Adiantum: length-preserving encryption for entry-level processors
- *      (https://eprint.iacr.org/2018/720.pdf)
- *
- * This implementation also allows XChaCha20 to be used instead of XChaCha12.
- */
-
-#include <crypto/aes.h>
-#include <crypto/b128ops.h>
-#include <crypto/chacha.h>
-#include <crypto/internal/poly1305.h>
+#include <crypto/internal/adiantum.h>
 #include <crypto/internal/skcipher.h>
-#include <crypto/nh.h>
 #include <crypto/scatterwalk.h>
 #include <linux/module.h>
-#include <linux/unaligned.h>
-
-/* Size of the hash key (K_H) in bytes */
-#define HASH_KEY_SIZE		(2 * POLY1305_BLOCK_SIZE + NH_KEY_BYTES)
-
-/*
- * The specification allows variable-length tweaks, but Linux's crypto API
- * currently only allows algorithms to support a single length.  The "natural"
- * tweak length for Adiantum is 16, since that fits into one Poly1305 block for
- * the best performance.  But longer tweaks are useful for fscrypt, to avoid
- * needing to derive per-file keys.  So instead we use two blocks, or 32 bytes.
- */
-#define TWEAK_SIZE		32
-
-struct adiantum_tfm_ctx {
-	struct aes_key aes;
-	u32 stream_key[CHACHA_KEY_WORDS];
-	int nrounds;
-	union {
-		struct {
-			struct poly1305_core_key header_hash_key;
-			struct poly1305_core_key msg_poly_key;
-			u32 nh_key[NH_KEY_WORDS];
-		};
-		/* Used only during adiantum_setkey() */
-		u8 derived_keys[AES_KEYSIZE_256 + HASH_KEY_SIZE];
-	};
-};
-
-struct nhpoly1305_ctx {
-	/* Running total of polynomial evaluation */
-	struct poly1305_state poly_state;
 
-	/* Partial block buffer */
-	u8 buffer[NH_MESSAGE_UNIT];
-	unsigned int buflen;
-
-	/*
-	 * Number of bytes remaining until the current NH message reaches
-	 * NH_MESSAGE_BYTES.  When nonzero, 'nh_hash' holds the partial NH hash.
-	 */
-	unsigned int nh_remaining;
-
-	__le64 nh_hash[NH_NUM_PASSES];
-};
-
-/*
- * Given the XChaCha stream key K_S, derive the block cipher key K_E and the
- * hash key K_H as follows:
- *
- *     K_E || K_H || ... = XChaCha(key=K_S, nonce=1||0^191)
- *
- * Note that this denotes using bits from the XChaCha keystream, which here we
- * get indirectly by encrypting a buffer containing all 0's.
- */
-static int adiantum_setkey(struct crypto_skcipher *tfm,
-			   const u8 key[CHACHA_KEY_SIZE], int nrounds)
+static int adiantum_setkey(struct crypto_skcipher *tfm, const u8 *raw_key,
+			   int nrounds)
 {
-	struct adiantum_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-	u8 poly_keys[2 * POLY1305_BLOCK_SIZE];
-	static const u8 nonce[XCHACHA_NONCE_SIZE] = { 1 };
-	struct chacha_state state;
-	int err;
-
-	tctx->nrounds = nrounds;
-
-	/* Set the stream cipher key (K_S) */
-	for (int i = 0; i < CHACHA_KEY_WORDS; i++)
-		tctx->stream_key[i] = get_unaligned_le32(key + 4 * i);
-
-	/* Derive the subkeys */
-	memset(tctx->derived_keys, 0, sizeof(tctx->derived_keys));
-	xchacha_init(&state, tctx->stream_key, nonce, nrounds);
-	chacha_crypt(&state, tctx->derived_keys, tctx->derived_keys,
-		     sizeof(tctx->derived_keys), nrounds);
-	chacha_zeroize_state(&state);
-
-	/* Set the block cipher key (K_E) */
-	err = aes_preparekey(&tctx->aes, tctx->derived_keys, AES_KEYSIZE_256);
-	if (WARN_ON_ONCE(err))
-		goto out;
-
-	/* Set the hash key (K_H) */
-	memcpy(poly_keys, &tctx->derived_keys[AES_KEYSIZE_256],
-	       2 * POLY1305_BLOCK_SIZE);
-	memmove(tctx->nh_key,
-		&tctx->derived_keys[AES_KEYSIZE_256 + 2 * POLY1305_BLOCK_SIZE],
-		NH_KEY_BYTES);
-	poly1305_core_setkey(&tctx->header_hash_key, &poly_keys[0]);
-	poly1305_core_setkey(&tctx->msg_poly_key,
-			     &poly_keys[POLY1305_BLOCK_SIZE]);
-	le32_to_cpu_array(tctx->nh_key, NH_KEY_WORDS);
-	memzero_explicit(poly_keys, sizeof(poly_keys));
-out:
-	if (err)
-		memzero_explicit(tctx->derived_keys,
-				 sizeof(tctx->derived_keys));
-	return err;
+	struct adiantum_key *key = crypto_skcipher_ctx(tfm);
+
+	adiantum_preparekey(key, raw_key, nrounds);
+	return 0;
 }
 
 static int adiantum_setkey_xchacha12(struct crypto_skcipher *tfm, const u8 *key,
@@ -139,203 +31,27 @@ static int adiantum_setkey_xchacha20(struct crypto_skcipher *tfm, const u8 *key,
 	return adiantum_setkey(tfm, key, 20);
 }
 
-/* Addition in Z/(2^{128}Z) */
-static inline void le128_add(le128 *r, const le128 *v1, const le128 *v2)
-{
-	u64 x = le64_to_cpu(v1->b);
-	u64 y = le64_to_cpu(v2->b);
-
-	r->b = cpu_to_le64(x + y);
-	r->a = cpu_to_le64(le64_to_cpu(v1->a) + le64_to_cpu(v2->a) +
-			   (x + y < x));
-}
-
-/* Subtraction in Z/(2^{128}Z) */
-static inline void le128_sub(le128 *r, const le128 *v1, const le128 *v2)
-{
-	u64 x = le64_to_cpu(v1->b);
-	u64 y = le64_to_cpu(v2->b);
-
-	r->b = cpu_to_le64(x - y);
-	r->a = cpu_to_le64(le64_to_cpu(v1->a) - le64_to_cpu(v2->a) -
-			   (x - y > x));
-}
-
-/*
- * Apply the Poly1305 ε-∆U hash function to (bulk length, tweak) and save the
- * result to @out.  This is the calculation
- *
- *	H_T ← Poly1305_{K_T}(bin_{128}(|L|) || T)
- *
- * from the procedure in section 6.4 of the Adiantum paper.  The resulting value
- * is reused in both the first and second hash steps.  Specifically, it's added
- * to the result of an independently keyed ε-∆U hash function (for equal length
- * inputs only) taken over the left-hand part (the "bulk") of the message, to
- * give the overall Adiantum hash of the (tweak, left-hand part) pair.
- */
-static void adiantum_hash_header(struct skcipher_request *req, le128 *out)
+static void adiantum_hash_message(struct adiantum_ctx *ctx,
+				  struct skcipher_request *req,
+				  struct scatterlist *sgl)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct adiantum_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-	const unsigned int bulk_len = req->cryptlen - AES_BLOCK_SIZE;
-	struct {
-		__le64 message_bits;
-		__le64 padding;
-	} header = {
-		.message_bits = cpu_to_le64((u64)bulk_len * 8)
-	};
-	struct poly1305_state state;
-
-	poly1305_core_init(&state);
-
-	BUILD_BUG_ON(sizeof(header) % POLY1305_BLOCK_SIZE != 0);
-	poly1305_core_blocks(&state, &tctx->header_hash_key,
-			     &header, sizeof(header) / POLY1305_BLOCK_SIZE, 1);
-
-	BUILD_BUG_ON(TWEAK_SIZE % POLY1305_BLOCK_SIZE != 0);
-	poly1305_core_blocks(&state, &tctx->header_hash_key, req->iv,
-			     TWEAK_SIZE / POLY1305_BLOCK_SIZE, 1);
-
-	poly1305_core_emit(&state, NULL, out);
-}
-
-/* Pass the next NH hash value through Poly1305 */
-static void process_nh_hash_value(struct nhpoly1305_ctx *ctx,
-				  const struct adiantum_tfm_ctx *key)
-{
-	static_assert(NH_HASH_BYTES % POLY1305_BLOCK_SIZE == 0);
-
-	poly1305_core_blocks(&ctx->poly_state, &key->msg_poly_key, ctx->nh_hash,
-			     NH_HASH_BYTES / POLY1305_BLOCK_SIZE, 1);
-}
-
-/*
- * Feed the next portion of the message data, as a whole number of 16-byte
- * "NH message units", through NH and Poly1305.  Each NH hash is taken over
- * 1024 bytes, except possibly the final one which is taken over a multiple of
- * 16 bytes up to 1024.  Also, in the case where data is passed in misaligned
- * chunks, we combine partial hashes; the end result is the same either way.
- */
-static void nhpoly1305_units(struct nhpoly1305_ctx *ctx,
-			     const struct adiantum_tfm_ctx *key,
-			     const u8 *data, size_t len)
-{
-	do {
-		unsigned int bytes;
-
-		if (ctx->nh_remaining == 0) {
-			/* Starting a new NH message */
-			bytes = min(len, NH_MESSAGE_BYTES);
-			nh(key->nh_key, data, bytes, ctx->nh_hash);
-			ctx->nh_remaining = NH_MESSAGE_BYTES - bytes;
-		} else {
-			/* Continuing a previous NH message */
-			__le64 tmp_hash[NH_NUM_PASSES];
-			unsigned int pos;
-
-			pos = NH_MESSAGE_BYTES - ctx->nh_remaining;
-			bytes = min(len, ctx->nh_remaining);
-			nh(&key->nh_key[pos / 4], data, bytes, tmp_hash);
-			for (int i = 0; i < NH_NUM_PASSES; i++)
-				le64_add_cpu(&ctx->nh_hash[i],
-					     le64_to_cpu(tmp_hash[i]));
-			ctx->nh_remaining -= bytes;
-		}
-		if (ctx->nh_remaining == 0)
-			process_nh_hash_value(ctx, key);
-		data += bytes;
-		len -= bytes;
-	} while (len);
-}
-
-static void nhpoly1305_init(struct nhpoly1305_ctx *ctx)
-{
-	poly1305_core_init(&ctx->poly_state);
-	ctx->buflen = 0;
-	ctx->nh_remaining = 0;
-}
-
-static void nhpoly1305_update(struct nhpoly1305_ctx *ctx,
-			      const struct adiantum_tfm_ctx *key,
-			      const u8 *data, size_t len)
-{
-	unsigned int bytes;
-
-	if (ctx->buflen) {
-		bytes = min(len, (int)NH_MESSAGE_UNIT - ctx->buflen);
-		memcpy(&ctx->buffer[ctx->buflen], data, bytes);
-		ctx->buflen += bytes;
-		if (ctx->buflen < NH_MESSAGE_UNIT)
-			return;
-		nhpoly1305_units(ctx, key, ctx->buffer, NH_MESSAGE_UNIT);
-		ctx->buflen = 0;
-		data += bytes;
-		len -= bytes;
-	}
-
-	if (len >= NH_MESSAGE_UNIT) {
-		bytes = round_down(len, NH_MESSAGE_UNIT);
-		nhpoly1305_units(ctx, key, data, bytes);
-		data += bytes;
-		len -= bytes;
-	}
-
-	if (len) {
-		memcpy(ctx->buffer, data, len);
-		ctx->buflen = len;
-	}
-}
-
-static void nhpoly1305_final(struct nhpoly1305_ctx *ctx,
-			     const struct adiantum_tfm_ctx *key, le128 *out)
-{
-	if (ctx->buflen) {
-		memset(&ctx->buffer[ctx->buflen], 0,
-		       NH_MESSAGE_UNIT - ctx->buflen);
-		nhpoly1305_units(ctx, key, ctx->buffer, NH_MESSAGE_UNIT);
-	}
-
-	if (ctx->nh_remaining)
-		process_nh_hash_value(ctx, key);
-
-	poly1305_core_emit(&ctx->poly_state, NULL, out);
-}
-
-/*
- * Hash the left-hand part (the "bulk") of the message as follows:
- *
- *	H_L ← Poly1305_{K_L}(NH_{K_N}(pad_{128}(L)))
- *
- * See section 6.4 of the Adiantum paper.  This is an ε-almost-∆-universal
- * (ε-∆U) hash function for equal-length inputs over Z/(2^{128}Z), where the "∆"
- * operation is addition.  It hashes 1024-byte chunks of the input with the NH
- * hash function, reducing the input length by 32x.  The resulting NH hashes are
- * evaluated as a polynomial in GF(2^{130}-5), like in the Poly1305 MAC.  Note
- * that the polynomial evaluation by itself would suffice to achieve the ε-∆U
- * property; NH is used for performance since it's much faster than Poly1305.
- */
-static void adiantum_hash_message(struct skcipher_request *req,
-				  struct scatterlist *sgl, le128 *out)
-{
-	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct adiantum_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-	struct nhpoly1305_ctx *hash_ctx = skcipher_request_ctx(req);
-	unsigned int len = req->cryptlen - AES_BLOCK_SIZE;
+	const struct adiantum_key *key = crypto_skcipher_ctx(tfm);
+	unsigned int len = req->cryptlen - ADIANTUM_MIN_LEN;
 	struct scatter_walk walk;
 
-	nhpoly1305_init(hash_ctx);
 	scatterwalk_start(&walk, sgl);
 	while (len) {
 		unsigned int n = scatterwalk_next(&walk, len);
 
-		nhpoly1305_update(hash_ctx, tctx, walk.addr, n);
+		adiantum_hash_update(ctx, key, walk.addr, n);
 		scatterwalk_done_src(&walk, n);
 		len -= n;
 	}
-	nhpoly1305_final(hash_ctx, tctx, out);
 }
 
-static void adiantum_stream_xor(struct chacha_state *state, int nrounds,
+static void adiantum_stream_xor(struct adiantum_ctx *ctx,
+				const struct adiantum_key *key,
 				struct scatterlist *src,
 				struct scatterlist *dst, unsigned int len)
 {
@@ -372,7 +88,7 @@ static void adiantum_stream_xor(struct chacha_state *state, int nrounds,
 				src_virt = swalk.addr;
 			}
 
-			chacha_crypt(state, dst_virt, src_virt, n, nrounds);
+			adiantum_stream_crypt(ctx, key, dst_virt, src_virt, n);
 
 			if (src_virt != dst_virt)
 				scatterwalk_unmap(&swalk);
@@ -385,7 +101,7 @@ static void adiantum_stream_xor(struct chacha_state *state, int nrounds,
 			n = min(len, CHACHA_BLOCK_SIZE);
 
 			memcpy_from_scatterwalk(buf, &swalk, n);
-			chacha_crypt(state, buf, buf, n, nrounds);
+			adiantum_stream_crypt(ctx, key, buf, buf, n);
 			memcpy_to_scatterwalk(&dwalk, buf, n);
 
 			memzero_explicit(buf, sizeof(buf));
@@ -394,126 +110,83 @@ static void adiantum_stream_xor(struct chacha_state *state, int nrounds,
 	}
 }
 
-static int adiantum_crypt(struct skcipher_request *req, bool enc)
+static inline bool
+adiantum_request_is_single_page(const struct skcipher_request *req)
+{
+	const struct scatterlist *src = req->src, *dst = req->dst;
+
+	return req->cryptlen <= PAGE_SIZE &&
+	       src->length >= req->cryptlen &&
+	       src->offset <= PAGE_SIZE - req->cryptlen &&
+	       dst->length >= req->cryptlen &&
+	       dst->offset <= PAGE_SIZE - req->cryptlen;
+}
+
+static noinline_for_stack int
+adiantum_crypt_sg(struct skcipher_request *req, bool enc)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
-	const struct adiantum_tfm_ctx *tctx = crypto_skcipher_ctx(tfm);
-	struct nhpoly1305_ctx *hash_ctx = skcipher_request_ctx(req);
-	const unsigned int bulk_len = req->cryptlen - AES_BLOCK_SIZE;
-	struct scatterlist *src = req->src, *dst = req->dst;
-	/*
-	 * Buffer for right-hand part of data, i.e.
-	 *
-	 *    P_L => P_M => C_M => C_R when encrypting, or
-	 *    C_R => C_M => P_M => P_L when decrypting.
-	 *
-	 * Also used to build the nonce for the stream cipher.
-	 */
-	union {
-		u8 bytes[XCHACHA_NONCE_SIZE];
-		__le32 words[XCHACHA_NONCE_SIZE / sizeof(__le32)];
-		le128 bignum; /* interpret as element of Z/(2^{128}Z) */
-	} rbuf;
-	le128 header_hash, msg_hash;
-
-	if (req->cryptlen < AES_BLOCK_SIZE)
-		return -EINVAL;
+	const struct adiantum_key *key = crypto_skcipher_ctx(tfm);
+	const unsigned int bulk_len = req->cryptlen - ADIANTUM_MIN_LEN;
+	struct adiantum_ctx ctx;
+	u8 last[ADIANTUM_MIN_LEN];
 
-	/*
-	 * First hash step
-	 *	enc: P_M = P_R + H_{K_H}(T, P_L)
-	 *	dec: C_M = C_R + H_{K_H}(T, C_L)
-	 */
-	adiantum_hash_header(req, &header_hash);
-	if (src->length >= req->cryptlen &&
-	    src->offset + req->cryptlen <= PAGE_SIZE) {
-		/* Fast path for single-page source */
-		void *virt = kmap_local_page(sg_page(src)) + src->offset;
-
-		nhpoly1305_init(hash_ctx);
-		nhpoly1305_update(hash_ctx, tctx, virt, bulk_len);
-		nhpoly1305_final(hash_ctx, tctx, &msg_hash);
-		memcpy(&rbuf.bignum, virt + bulk_len, sizeof(le128));
-		kunmap_local(virt);
-	} else {
-		/* Slow path that works for any source scatterlist */
-		adiantum_hash_message(req, src, &msg_hash);
-		memcpy_from_sglist(&rbuf.bignum, src, bulk_len, sizeof(le128));
-	}
-	le128_add(&rbuf.bignum, &rbuf.bignum, &header_hash);
-	le128_add(&rbuf.bignum, &rbuf.bignum, &msg_hash);
+	adiantum_begin(&ctx, key, req->iv, req->cryptlen);
 
-	/* If encrypting, encrypt P_M with the block cipher to get C_M */
-	if (enc)
-		aes_encrypt(&tctx->aes, rbuf.bytes, rbuf.bytes);
+	adiantum_hash_message(&ctx, req, req->src);
+	memcpy_from_sglist(last, req->src, bulk_len, sizeof(last));
+	adiantum_start_stream(&ctx, key, last, enc);
 
-	/* Initialize the rest of the XChaCha nonce (first part is C_M) */
-	BUILD_BUG_ON(AES_BLOCK_SIZE != 16);
-	rbuf.words[4] = cpu_to_le32(1);
-	rbuf.words[5] = 0;
+	if (bulk_len)
+		adiantum_stream_xor(&ctx, key, req->src, req->dst,
+				    adiantum_stream_len(req->cryptlen));
 
-	if (bulk_len) {
-		struct chacha_state state;
-		unsigned int stream_len = bulk_len;
+	adiantum_hash_message(&ctx, req, req->dst);
+	adiantum_finish(&ctx, key, last);
+	memcpy_to_sglist(req->dst, bulk_len, last, sizeof(last));
+	return 0;
+}
 
-		/*
-		 * XChaCha needs to be done on all the data except the last
-		 * 16 bytes; for disk encryption that usually means 4080 or 496
-		 * bytes.  But ChaCha implementations tend to be most efficient
-		 * when passed a whole number of 64-byte ChaCha blocks, or
-		 * sometimes even a multiple of 256 bytes.  And here it doesn't
-		 * matter whether the last 16 bytes are written to, as the
-		 * second hash step will overwrite them.  Thus, round the
-		 * XChaCha length up to the next 64-byte boundary if possible.
-		 */
-		if (round_up(stream_len, CHACHA_BLOCK_SIZE) <= req->cryptlen)
-			stream_len = round_up(stream_len, CHACHA_BLOCK_SIZE);
-
-		xchacha_init(&state, tctx->stream_key, rbuf.bytes,
-			     tctx->nrounds);
-		adiantum_stream_xor(&state, tctx->nrounds, src, dst,
-				    stream_len);
-		chacha_zeroize_state(&state);
-	}
+static int adiantum_crypt(struct skcipher_request *req, bool enc)
+{
+	if (req->cryptlen < ADIANTUM_MIN_LEN)
+		return -EINVAL;
 
-	/* If decrypting, decrypt C_M with the block cipher to get P_M */
-	if (!enc)
-		aes_decrypt(&tctx->aes, rbuf.bytes, rbuf.bytes);
-
-	/*
-	 * Second hash step
-	 *	enc: C_R = C_M - H_{K_H}(T, C_L)
-	 *	dec: P_R = P_M - H_{K_H}(T, P_L)
-	 */
-	le128_sub(&rbuf.bignum, &rbuf.bignum, &header_hash);
-	if (dst->length >= req->cryptlen &&
-	    dst->offset + req->cryptlen <= PAGE_SIZE) {
-		/* Fast path for single-page destination */
-		struct page *page = sg_page(dst);
-		void *virt = kmap_local_page(page) + dst->offset;
-
-		nhpoly1305_init(hash_ctx);
-		nhpoly1305_update(hash_ctx, tctx, virt, bulk_len);
-		nhpoly1305_final(hash_ctx, tctx, &msg_hash);
-		le128_sub(&rbuf.bignum, &rbuf.bignum, &msg_hash);
-		memcpy(virt + bulk_len, &rbuf.bignum, sizeof(le128));
-		flush_dcache_page(page);
-		kunmap_local(virt);
-	} else {
-		/* Slow path that works for any destination scatterlist */
-		adiantum_hash_message(req, dst, &msg_hash);
-		le128_sub(&rbuf.bignum, &rbuf.bignum, &msg_hash);
-		memcpy_to_sglist(dst, bulk_len, &rbuf.bignum, sizeof(le128));
+	if (likely(adiantum_request_is_single_page(req))) {
+		struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(req);
+		const struct adiantum_key *key = crypto_skcipher_ctx(tfm);
+		struct page *src_page = sg_page(req->src);
+		struct page *dst_page = sg_page(req->dst);
+		void *src_base, *dst_base;
+		const u8 *src;
+		u8 *dst;
+
+		dst_base = kmap_local_page(dst_page);
+		src_base = src_page == dst_page ?
+			   dst_base : kmap_local_page(src_page);
+		dst = dst_base + req->dst->offset;
+		src = src_base + req->src->offset;
+
+		if (enc)
+			adiantum_encrypt(dst, src, req->cryptlen, req->iv, key);
+		else
+			adiantum_decrypt(dst, src, req->cryptlen, req->iv, key);
+
+		if (src_base != dst_base)
+			kunmap_local(src_base);
+		flush_dcache_page(dst_page);
+		kunmap_local(dst_base);
+		return 0;
 	}
-	return 0;
+	return adiantum_crypt_sg(req, enc);
 }
 
-static int adiantum_encrypt(struct skcipher_request *req)
+static int adiantum_skcipher_encrypt(struct skcipher_request *req)
 {
 	return adiantum_crypt(req, true);
 }
 
-static int adiantum_decrypt(struct skcipher_request *req)
+static int adiantum_skcipher_decrypt(struct skcipher_request *req)
 {
 	return adiantum_crypt(req, false);
 }
@@ -524,29 +197,27 @@ static struct skcipher_alg adiantum_algs[] = {
 		.base.cra_driver_name = "adiantum(xchacha12-lib,aes-lib)",
 		.base.cra_priority = 300,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
-		.base.cra_ctxsize = sizeof(struct adiantum_tfm_ctx),
-		.base.cra_reqsize = sizeof(struct nhpoly1305_ctx),
+		.base.cra_ctxsize = sizeof(struct adiantum_key),
 		.base.cra_module = THIS_MODULE,
 		.setkey = adiantum_setkey_xchacha12,
-		.encrypt = adiantum_encrypt,
-		.decrypt = adiantum_decrypt,
-		.min_keysize = CHACHA_KEY_SIZE,
-		.max_keysize = CHACHA_KEY_SIZE,
-		.ivsize = TWEAK_SIZE,
+		.encrypt = adiantum_skcipher_encrypt,
+		.decrypt = adiantum_skcipher_decrypt,
+		.min_keysize = ADIANTUM_KEY_SIZE,
+		.max_keysize = ADIANTUM_KEY_SIZE,
+		.ivsize = ADIANTUM_TWEAK_SIZE,
 	}, {
 		.base.cra_name = "adiantum(xchacha20,aes)",
 		.base.cra_driver_name = "adiantum(xchacha20-lib,aes-lib)",
 		.base.cra_priority = 300,
 		.base.cra_blocksize = AES_BLOCK_SIZE,
-		.base.cra_ctxsize = sizeof(struct adiantum_tfm_ctx),
-		.base.cra_reqsize = sizeof(struct nhpoly1305_ctx),
+		.base.cra_ctxsize = sizeof(struct adiantum_key),
 		.base.cra_module = THIS_MODULE,
 		.setkey = adiantum_setkey_xchacha20,
-		.encrypt = adiantum_encrypt,
-		.decrypt = adiantum_decrypt,
-		.min_keysize = CHACHA_KEY_SIZE,
-		.max_keysize = CHACHA_KEY_SIZE,
-		.ivsize = TWEAK_SIZE,
+		.encrypt = adiantum_skcipher_encrypt,
+		.decrypt = adiantum_skcipher_decrypt,
+		.min_keysize = ADIANTUM_KEY_SIZE,
+		.max_keysize = ADIANTUM_KEY_SIZE,
+		.ivsize = ADIANTUM_TWEAK_SIZE,
 	}
 };
 
@@ -567,6 +238,7 @@ module_exit(adiantum_module_exit);
 MODULE_DESCRIPTION("Adiantum length-preserving encryption mode");
 MODULE_LICENSE("GPL v2");
 MODULE_AUTHOR("Eric Biggers <ebiggers@google.com>");
+MODULE_IMPORT_NS("CRYPTO_INTERNAL");
 MODULE_ALIAS_CRYPTO("adiantum(xchacha12,aes)");
 MODULE_ALIAS_CRYPTO("adiantum(xchacha12-lib,aes-lib)");
 MODULE_ALIAS_CRYPTO("adiantum(xchacha20,aes)");
diff --git a/include/crypto/adiantum.h b/include/crypto/adiantum.h
new file mode 100644
index 0000000000000..e3816173cc319
--- /dev/null
+++ b/include/crypto/adiantum.h
@@ -0,0 +1,107 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Adiantum encryption
+ *
+ * Copyright 2018 Google LLC
+ */
+#ifndef _CRYPTO_ADIANTUM_H
+#define _CRYPTO_ADIANTUM_H
+
+#include <crypto/aes.h>
+#include <crypto/chacha.h>
+#include <crypto/nh.h>
+#include <crypto/poly1305.h>
+#include <linux/string.h>
+#include <linux/types.h>
+
+#define ADIANTUM_KEY_SIZE	CHACHA_KEY_SIZE
+
+/*
+ * The specification allows variable-length tweaks, but Linux's crypto API
+ * currently only allows algorithms to support a single length.  The "natural"
+ * tweak length for Adiantum is 16, since that fits into one Poly1305 block for
+ * the best performance.  But longer tweaks are useful for fscrypt, to avoid
+ * needing to derive per-file keys.  So instead we use two blocks, or 32 bytes.
+ */
+#define ADIANTUM_TWEAK_SIZE	32
+
+#define ADIANTUM_MIN_LEN	AES_BLOCK_SIZE
+
+/**
+ * struct adiantum_key - A key prepared for Adiantum encryption and decryption
+ */
+struct adiantum_key {
+	/* private: */
+	struct aes_key aes;
+	u32 stream_key[CHACHA_KEY_WORDS];
+	int nrounds;
+	union {
+		struct {
+			struct poly1305_core_key header_hash_key;
+			struct poly1305_core_key msg_poly_key;
+			u32 nh_key[NH_KEY_WORDS];
+		};
+		/* Used only during adiantum_preparekey() */
+		u8 derived_keys[AES_KEYSIZE_256 + 2 * POLY1305_BLOCK_SIZE +
+				NH_KEY_BYTES];
+	};
+};
+
+/**
+ * adiantum_zeroize_key() - Zeroize an adiantum_key structure
+ * @key: The adiantum_key to zeroize
+ */
+static inline void adiantum_zeroize_key(struct adiantum_key *key)
+{
+	memzero_explicit(key, sizeof(*key));
+}
+
+/**
+ * adiantum_preparekey() - Prepare a key for Adiantum encryption and decryption
+ * @key: (output) The key structure to initialize
+ * @raw_key: The raw key, of length ADIANTUM_KEY_SIZE
+ * @nrounds: The number of XChaCha rounds to use: 12 or 20. Adiantum as
+ *	     specified uses 12.
+ *
+ * Users should use adiantum_zeroize_key() to zeroize the key struct at the end
+ * of its lifetime.
+ *
+ * Context: Any context.
+ */
+void adiantum_preparekey(struct adiantum_key *key,
+			 const u8 raw_key[at_least ADIANTUM_KEY_SIZE],
+			 int nrounds);
+
+/**
+ * adiantum_encrypt() - Encrypt a message using Adiantum
+ * @dst: The destination buffer, of length @len. Can be in-place or
+ *	 out-of-place. For other overlaps the behavior is unspecified.
+ * @src: The plaintext, of length @len
+ * @len: The message length in bytes. It must be at least ADIANTUM_MIN_LEN and
+ *	 at most 256 GiB, as the ChaCha block counter is 32 bits.
+ * @tweak: The tweak, of length ADIANTUM_TWEAK_SIZE
+ * @key: The key, already prepared using adiantum_preparekey()
+ *
+ * Context: Any context.
+ */
+void adiantum_encrypt(u8 *dst, const u8 *src, size_t len,
+		      const u8 tweak[at_least ADIANTUM_TWEAK_SIZE],
+		      const struct adiantum_key *key);
+
+/**
+ * adiantum_decrypt() - Decrypt a message using Adiantum
+ * @dst: The destination buffer, of length @len. Can be in-place or
+ *	 out-of-place. For other overlaps the behavior is unspecified.
+ * @src: The ciphertext, of length @len
+ * @len: The message length in bytes. It must be at least ADIANTUM_MIN_LEN and
+ *	 at most 256 GiB, as the ChaCha block counter is 32 bits.
+ * @tweak: The tweak, of length ADIANTUM_TWEAK_SIZE
+ * @key: The key, already prepared using adiantum_preparekey()
+ *
+ * Context: Any context.
+ */
+void adiantum_decrypt(u8 *dst, const u8 *src, size_t len,
+		      const u8 tweak[at_least ADIANTUM_TWEAK_SIZE],
+		      const struct adiantum_key *key);
+
+#endif
diff --git a/include/crypto/internal/adiantum.h b/include/crypto/internal/adiantum.h
new file mode 100644
index 0000000000000..e401fa32b7657
--- /dev/null
+++ b/include/crypto/internal/adiantum.h
@@ -0,0 +1,69 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Adiantum incremental API
+ *
+ * Copyright 2018 Google LLC
+ */
+#ifndef _CRYPTO_INTERNAL_ADIANTUM_H
+#define _CRYPTO_INTERNAL_ADIANTUM_H
+
+#include <crypto/adiantum.h>
+#include <crypto/b128ops.h>
+#include <linux/math.h>
+
+struct adiantum_ctx {
+	struct poly1305_state poly_state;
+	u8 buffer[NH_MESSAGE_UNIT];
+	unsigned int buflen;
+
+	/*
+	 * Number of bytes remaining until the current NH message reaches
+	 * NH_MESSAGE_BYTES.  When nonzero, 'nh_hash' holds the partial NH hash.
+	 */
+	unsigned int nh_remaining;
+
+	__le64 nh_hash[NH_NUM_PASSES];
+
+	le128 header_hash;
+	le128 last_out;
+	bool has_stream;
+	struct chacha_state chacha;
+};
+
+/* Round up to whole ChaCha blocks when that fits, as it is faster. */
+static inline size_t adiantum_stream_len(size_t len)
+{
+	size_t stream_len = len - ADIANTUM_MIN_LEN;
+
+	if (round_up(stream_len, CHACHA_BLOCK_SIZE) <= len)
+		stream_len = round_up(stream_len, CHACHA_BLOCK_SIZE);
+	return stream_len;
+}
+
+void adiantum_begin(struct adiantum_ctx *ctx, const struct adiantum_key *key,
+		    const u8 tweak[at_least ADIANTUM_TWEAK_SIZE], size_t len);
+
+void adiantum_hash_update(struct adiantum_ctx *ctx,
+			  const struct adiantum_key *key, const u8 *data,
+			  size_t len);
+
+void adiantum_start_stream(struct adiantum_ctx *ctx,
+			   const struct adiantum_key *key,
+			   const u8 last[at_least ADIANTUM_MIN_LEN], bool enc);
+
+/*
+ * Every call except the last must pass a whole number of ChaCha blocks. The
+ * total is the message length minus 16 or adiantum_stream_len(). Do not call
+ * this for a 16-byte message.
+ */
+static inline void adiantum_stream_crypt(struct adiantum_ctx *ctx,
+					 const struct adiantum_key *key,
+					 u8 *dst, const u8 *src, size_t len)
+{
+	chacha_crypt(&ctx->chacha, dst, src, len, key->nrounds);
+}
+
+void adiantum_finish(struct adiantum_ctx *ctx, const struct adiantum_key *key,
+		     u8 out[at_least ADIANTUM_MIN_LEN]);
+
+#endif
diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 56f308dd02731..f71ac9e1799d7 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -6,6 +6,16 @@ config CRYPTO_HASH_INFO
 config CRYPTO_LIB_UTILS
 	tristate
 
+config CRYPTO_LIB_ADIANTUM
+	tristate
+	select CRYPTO_LIB_AES
+	select CRYPTO_LIB_CHACHA
+	select CRYPTO_LIB_NH
+	select CRYPTO_LIB_POLY1305
+	select CRYPTO_LIB_POLY1305_GENERIC
+	help
+	  The Adiantum encryption library functions.
+
 config CRYPTO_LIB_AES
 	tristate
 	# Select dependencies of modes that are part of libaes.
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index 832d170cab941..5baedea56c4fd 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -21,6 +21,9 @@ libcryptoutils-y				:= memneq.o utils.o
 
 ################################################################################
 
+obj-$(CONFIG_CRYPTO_LIB_ADIANTUM) += libadiantum.o
+libadiantum-y := adiantum.o
+
 obj-$(CONFIG_CRYPTO_LIB_AES) += libaes.o
 libaes-y := aes.o
 ifeq ($(CONFIG_CRYPTO_LIB_AES_ARCH),y)
diff --git a/lib/crypto/adiantum.c b/lib/crypto/adiantum.c
new file mode 100644
index 0000000000000..0047f67b50fe6
--- /dev/null
+++ b/lib/crypto/adiantum.c
@@ -0,0 +1,369 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Adiantum length-preserving encryption mode
+ *
+ * Copyright 2018 Google LLC
+ */
+
+/*
+ * Adiantum is a tweakable, length-preserving encryption mode designed for fast
+ * and secure disk encryption, especially on CPUs without dedicated crypto
+ * instructions.  Adiantum encrypts each sector using the XChaCha12 stream
+ * cipher, two passes of an ε-almost-∆-universal (ε-∆U) hash function based on
+ * NH and Poly1305, and an invocation of the AES-256 block cipher on a single
+ * 16-byte block.  See the paper for details:
+ *
+ *	Adiantum: length-preserving encryption for entry-level processors
+ *      (https://eprint.iacr.org/2018/720.pdf)
+ *
+ * This implementation also allows XChaCha20 to be used instead of XChaCha12.
+ */
+
+#include <crypto/internal/adiantum.h>
+#include <crypto/internal/poly1305.h>
+#include <linux/bug.h>
+#include <linux/export.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/string.h>
+#include <linux/unaligned.h>
+
+/* Size of the hash key (K_H) in bytes */
+#define HASH_KEY_SIZE		(2 * POLY1305_BLOCK_SIZE + NH_KEY_BYTES)
+
+/*
+ * Given the XChaCha stream key K_S, derive the block cipher key K_E and the
+ * hash key K_H as follows:
+ *
+ *     K_E || K_H || ... = XChaCha(key=K_S, nonce=1||0^191)
+ *
+ * Note that this denotes using bits from the XChaCha keystream, which here we
+ * get indirectly by encrypting a buffer containing all 0's.
+ */
+void adiantum_preparekey(struct adiantum_key *key,
+			 const u8 raw_key[at_least ADIANTUM_KEY_SIZE],
+			 int nrounds)
+{
+	u8 poly_keys[2 * POLY1305_BLOCK_SIZE];
+	static const u8 nonce[XCHACHA_NONCE_SIZE] = { 1 };
+	struct chacha_state state;
+
+	static_assert(sizeof(key->derived_keys) ==
+		      AES_KEYSIZE_256 + HASH_KEY_SIZE);
+
+	WARN_ON_ONCE(nrounds != 12 && nrounds != 20);
+	key->nrounds = nrounds;
+
+	/* Set the stream cipher key (K_S) */
+	for (int i = 0; i < CHACHA_KEY_WORDS; i++)
+		key->stream_key[i] = get_unaligned_le32(raw_key + 4 * i);
+
+	memset(key->derived_keys, 0, sizeof(key->derived_keys));
+	xchacha_init(&state, key->stream_key, nonce, nrounds);
+	chacha_crypt(&state, key->derived_keys, key->derived_keys,
+		     sizeof(key->derived_keys), nrounds);
+	chacha_zeroize_state(&state);
+
+	/* Set the block cipher key (K_E) */
+	WARN_ON_ONCE(aes_preparekey(&key->aes, key->derived_keys,
+				    AES_KEYSIZE_256));
+
+	/* Set the hash key (K_H) */
+	memcpy(poly_keys, &key->derived_keys[AES_KEYSIZE_256],
+	       2 * POLY1305_BLOCK_SIZE);
+	memmove(key->nh_key,
+		&key->derived_keys[AES_KEYSIZE_256 + 2 * POLY1305_BLOCK_SIZE],
+		NH_KEY_BYTES);
+	poly1305_core_setkey(&key->header_hash_key, &poly_keys[0]);
+	poly1305_core_setkey(&key->msg_poly_key,
+			     &poly_keys[POLY1305_BLOCK_SIZE]);
+	le32_to_cpu_array(key->nh_key, NH_KEY_WORDS);
+	memzero_explicit(poly_keys, sizeof(poly_keys));
+}
+EXPORT_SYMBOL_GPL(adiantum_preparekey);
+
+/* Addition in Z/(2^{128}Z) */
+static inline void le128_add(le128 *r, const le128 *v1, const le128 *v2)
+{
+	u64 x = le64_to_cpu(v1->b);
+	u64 y = le64_to_cpu(v2->b);
+
+	r->b = cpu_to_le64(x + y);
+	r->a = cpu_to_le64(le64_to_cpu(v1->a) + le64_to_cpu(v2->a) +
+			   (x + y < x));
+}
+
+/* Subtraction in Z/(2^{128}Z) */
+static inline void le128_sub(le128 *r, const le128 *v1, const le128 *v2)
+{
+	u64 x = le64_to_cpu(v1->b);
+	u64 y = le64_to_cpu(v2->b);
+
+	r->b = cpu_to_le64(x - y);
+	r->a = cpu_to_le64(le64_to_cpu(v1->a) - le64_to_cpu(v2->a) -
+			   (x - y > x));
+}
+
+/*
+ * Apply the Poly1305 ε-∆U hash function to (bulk length, tweak) and save the
+ * result to @out.  This is the calculation
+ *
+ *	H_T ← Poly1305_{K_T}(bin_{128}(|L|) || T)
+ *
+ * from the procedure in section 6.4 of the Adiantum paper.  The resulting value
+ * is reused in both the first and second hash steps.  Specifically, it's added
+ * to the result of an independently keyed ε-∆U hash function (for equal length
+ * inputs only) taken over the left-hand part (the "bulk") of the message, to
+ * give the overall Adiantum hash of the (tweak, left-hand part) pair.
+ */
+static void adiantum_hash_header(const struct adiantum_key *key,
+				 const u8 *tweak, size_t bulk_len, le128 *out)
+{
+	struct {
+		__le64 message_bits;
+		__le64 padding;
+	} header = {
+		.message_bits = cpu_to_le64((u64)bulk_len * 8)
+	};
+	struct poly1305_state state;
+
+	poly1305_core_init(&state);
+
+	BUILD_BUG_ON(sizeof(header) % POLY1305_BLOCK_SIZE != 0);
+	poly1305_core_blocks(&state, &key->header_hash_key,
+			     &header, sizeof(header) / POLY1305_BLOCK_SIZE, 1);
+
+	BUILD_BUG_ON(ADIANTUM_TWEAK_SIZE % POLY1305_BLOCK_SIZE != 0);
+	poly1305_core_blocks(&state, &key->header_hash_key, tweak,
+			     ADIANTUM_TWEAK_SIZE / POLY1305_BLOCK_SIZE, 1);
+
+	poly1305_core_emit(&state, NULL, out);
+}
+
+/* Pass the next NH hash value through Poly1305 */
+static void process_nh_hash_value(struct adiantum_ctx *ctx,
+				  const struct adiantum_key *key)
+{
+	static_assert(NH_HASH_BYTES % POLY1305_BLOCK_SIZE == 0);
+
+	poly1305_core_blocks(&ctx->poly_state, &key->msg_poly_key, ctx->nh_hash,
+			     NH_HASH_BYTES / POLY1305_BLOCK_SIZE, 1);
+}
+
+/*
+ * Feed the next portion of the message data, as a whole number of 16-byte
+ * "NH message units", through NH and Poly1305.  Each NH hash is taken over
+ * 1024 bytes, except possibly the final one which is taken over a multiple of
+ * 16 bytes up to 1024.  Also, in the case where data is passed in misaligned
+ * chunks, we combine partial hashes; the end result is the same either way.
+ */
+static void nhpoly1305_units(struct adiantum_ctx *ctx,
+			     const struct adiantum_key *key,
+			     const u8 *data, size_t len)
+{
+	do {
+		unsigned int bytes;
+
+		if (ctx->nh_remaining == 0) {
+			/* Starting a new NH message */
+			bytes = min(len, NH_MESSAGE_BYTES);
+			nh(key->nh_key, data, bytes, ctx->nh_hash);
+			ctx->nh_remaining = NH_MESSAGE_BYTES - bytes;
+		} else {
+			/* Continuing a previous NH message */
+			__le64 tmp_hash[NH_NUM_PASSES];
+			unsigned int pos;
+
+			pos = NH_MESSAGE_BYTES - ctx->nh_remaining;
+			bytes = min(len, ctx->nh_remaining);
+			nh(&key->nh_key[pos / 4], data, bytes, tmp_hash);
+			for (int i = 0; i < NH_NUM_PASSES; i++)
+				le64_add_cpu(&ctx->nh_hash[i],
+					     le64_to_cpu(tmp_hash[i]));
+			ctx->nh_remaining -= bytes;
+		}
+		if (ctx->nh_remaining == 0)
+			process_nh_hash_value(ctx, key);
+		data += bytes;
+		len -= bytes;
+	} while (len);
+}
+
+static void nhpoly1305_init(struct adiantum_ctx *ctx)
+{
+	poly1305_core_init(&ctx->poly_state);
+	ctx->buflen = 0;
+	ctx->nh_remaining = 0;
+}
+
+/*
+ * Hash the left-hand part (the "bulk") of the message as follows:
+ *
+ *	H_L ← Poly1305_{K_L}(NH_{K_N}(pad_{128}(L)))
+ *
+ * See section 6.4 of the Adiantum paper.  This is an ε-almost-∆-universal
+ * (ε-∆U) hash function for equal-length inputs over Z/(2^{128}Z), where the "∆"
+ * operation is addition.  It hashes 1024-byte chunks of the input with the NH
+ * hash function, reducing the input length by 32x.  The resulting NH hashes are
+ * evaluated as a polynomial in GF(2^{130}-5), like in the Poly1305 MAC.  Note
+ * that the polynomial evaluation by itself would suffice to achieve the ε-∆U
+ * property; NH is used for performance since it's much faster than Poly1305.
+ */
+void adiantum_hash_update(struct adiantum_ctx *ctx,
+			  const struct adiantum_key *key, const u8 *data,
+			  size_t len)
+{
+	size_t bytes;
+
+	if (ctx->buflen) {
+		bytes = min(len, (size_t)NH_MESSAGE_UNIT - ctx->buflen);
+		memcpy(&ctx->buffer[ctx->buflen], data, bytes);
+		ctx->buflen += bytes;
+		if (ctx->buflen < NH_MESSAGE_UNIT)
+			return;
+		nhpoly1305_units(ctx, key, ctx->buffer, NH_MESSAGE_UNIT);
+		ctx->buflen = 0;
+		data += bytes;
+		len -= bytes;
+	}
+
+	if (len >= NH_MESSAGE_UNIT) {
+		bytes = round_down(len, NH_MESSAGE_UNIT);
+		nhpoly1305_units(ctx, key, data, bytes);
+		data += bytes;
+		len -= bytes;
+	}
+
+	if (len) {
+		memcpy(ctx->buffer, data, len);
+		ctx->buflen = len;
+	}
+}
+EXPORT_SYMBOL_NS_GPL(adiantum_hash_update, "CRYPTO_INTERNAL");
+
+static void nhpoly1305_final(struct adiantum_ctx *ctx,
+			     const struct adiantum_key *key, le128 *out)
+{
+	if (ctx->buflen) {
+		memset(&ctx->buffer[ctx->buflen], 0,
+		       NH_MESSAGE_UNIT - ctx->buflen);
+		nhpoly1305_units(ctx, key, ctx->buffer, NH_MESSAGE_UNIT);
+	}
+
+	if (ctx->nh_remaining)
+		process_nh_hash_value(ctx, key);
+
+	poly1305_core_emit(&ctx->poly_state, NULL, out);
+}
+
+void adiantum_begin(struct adiantum_ctx *ctx, const struct adiantum_key *key,
+		    const u8 tweak[at_least ADIANTUM_TWEAK_SIZE], size_t len)
+{
+	adiantum_hash_header(key, tweak, len - ADIANTUM_MIN_LEN,
+			     &ctx->header_hash);
+	nhpoly1305_init(ctx);
+	ctx->has_stream = len > ADIANTUM_MIN_LEN;
+}
+EXPORT_SYMBOL_NS_GPL(adiantum_begin, "CRYPTO_INTERNAL");
+
+void adiantum_start_stream(struct adiantum_ctx *ctx,
+			   const struct adiantum_key *key,
+			   const u8 last[at_least ADIANTUM_MIN_LEN], bool enc)
+{
+	union {
+		u8 bytes[XCHACHA_NONCE_SIZE];
+		__le32 words[XCHACHA_NONCE_SIZE / sizeof(__le32)];
+		le128 bignum; /* interpret as element of Z/(2^{128}Z) */
+	} rbuf;
+	le128 msg_hash;
+
+	/*
+	 * First hash step
+	 *	enc: P_M = P_R + H_{K_H}(T, P_L)
+	 *	dec: C_M = C_R + H_{K_H}(T, C_L)
+	 */
+	nhpoly1305_final(ctx, key, &msg_hash);
+	memcpy(&rbuf.bignum, last, sizeof(le128));
+	le128_add(&rbuf.bignum, &rbuf.bignum, &ctx->header_hash);
+	le128_add(&rbuf.bignum, &rbuf.bignum, &msg_hash);
+
+	/* If encrypting, encrypt P_M with the block cipher to get C_M */
+	if (enc)
+		aes_encrypt(&key->aes, rbuf.bytes, rbuf.bytes);
+
+	/* Initialize the rest of the XChaCha nonce (first part is C_M) */
+	BUILD_BUG_ON(AES_BLOCK_SIZE != 16);
+	rbuf.words[4] = cpu_to_le32(1);
+	rbuf.words[5] = 0;
+	if (ctx->has_stream)
+		xchacha_init(&ctx->chacha, key->stream_key, rbuf.bytes,
+			     key->nrounds);
+
+	/* If decrypting, decrypt C_M with the block cipher to get P_M */
+	if (!enc)
+		aes_decrypt(&key->aes, rbuf.bytes, rbuf.bytes);
+
+	/*
+	 * Second hash step
+	 *	enc: C_R = C_M - H_{K_H}(T, C_L)
+	 *	dec: P_R = P_M - H_{K_H}(T, P_L)
+	 */
+	le128_sub(&ctx->last_out, &rbuf.bignum, &ctx->header_hash);
+	nhpoly1305_init(ctx);
+}
+EXPORT_SYMBOL_NS_GPL(adiantum_start_stream, "CRYPTO_INTERNAL");
+
+void adiantum_finish(struct adiantum_ctx *ctx, const struct adiantum_key *key,
+		     u8 out[at_least ADIANTUM_MIN_LEN])
+{
+	le128 msg_hash;
+
+	nhpoly1305_final(ctx, key, &msg_hash);
+	le128_sub(&ctx->last_out, &ctx->last_out, &msg_hash);
+	memcpy(out, &ctx->last_out, sizeof(le128));
+	if (ctx->has_stream)
+		chacha_zeroize_state(&ctx->chacha);
+}
+EXPORT_SYMBOL_NS_GPL(adiantum_finish, "CRYPTO_INTERNAL");
+
+static void adiantum_crypt(const struct adiantum_key *key, u8 *dst,
+			   const u8 *src, size_t len,
+			   const u8 tweak[at_least ADIANTUM_TWEAK_SIZE],
+			   bool enc)
+{
+	const size_t bulk_len = len - ADIANTUM_MIN_LEN;
+	struct adiantum_ctx ctx;
+
+	if (WARN_ON_ONCE(len < ADIANTUM_MIN_LEN))
+		return;
+
+	adiantum_begin(&ctx, key, tweak, len);
+	if (bulk_len)
+		adiantum_hash_update(&ctx, key, src, bulk_len);
+	adiantum_start_stream(&ctx, key, src + bulk_len, enc);
+	if (bulk_len) {
+		adiantum_stream_crypt(&ctx, key, dst, src,
+				      adiantum_stream_len(len));
+		adiantum_hash_update(&ctx, key, dst, bulk_len);
+	}
+	adiantum_finish(&ctx, key, dst + bulk_len);
+}
+
+void adiantum_encrypt(u8 *dst, const u8 *src, size_t len,
+		      const u8 tweak[at_least ADIANTUM_TWEAK_SIZE],
+		      const struct adiantum_key *key)
+{
+	adiantum_crypt(key, dst, src, len, tweak, true);
+}
+EXPORT_SYMBOL_GPL(adiantum_encrypt);
+
+void adiantum_decrypt(u8 *dst, const u8 *src, size_t len,
+		      const u8 tweak[at_least ADIANTUM_TWEAK_SIZE],
+		      const struct adiantum_key *key)
+{
+	adiantum_crypt(key, dst, src, len, tweak, false);
+}
+EXPORT_SYMBOL_GPL(adiantum_decrypt);
+
+MODULE_DESCRIPTION("Adiantum length-preserving encryption mode");
+MODULE_LICENSE("GPL");
-- 
2.43.0

