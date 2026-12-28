Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496536;
	b=a6pRTp5dNodhEMNZODN/5ORFpHI4Cl5/VZpomyIN2upxpMCvpuKi7aILnJ451Z4BOM61
	 j5dO7YeqK7J/AyTg19yaCHv8HTcvx0QEC/4uMJSRe8w9jHZ9v88Kt36M3efkp/tPY3WQi
	 TEr6Il+gTpnT8H3xbMrMjQcn1lSHSIjYyb7aeRqtTuk4D3riUIEa4UaWRENFWNfTaH73V
	 rHSwBok01OPXmmsgvqzKCbVH6t3PiRA/DsVVp8i/T1Y0cVUkKdj8CNq5i4OfCNvbY+myf
	 8fRzcgMTtTpvCSA5ZRPNUBl1+TUU9CCXdjQ4fb/prqir348UgIO5RU0zeV6cArMm5KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KnDdZzZujWQwWfiUv7oG4cHSqr8sSrElYHSzzqr3IbE=;
	b=o2BvvF51iyMGRyrGluuW00ptbWgsPbmx7890A6cLFmSl7noSFH2s4NsqkKBg9y0X3meX
	 T72i1ePcl4Kgg9pxam9nfZMQEOw2j5y8XiL/uCIPMUM2t/Dnvh83dDMp3sKS5N4orti8U
	 7Gsc4DzDnNjAClPgycT0pksRmX/RE0u3Z1S0FsIQ13/36XUinAha7pr038V4gMP5kHcFt
	 0Il/SuBTJsFA+DF0O7eGrJmXE0C0rwh4BCDCN8VrnnBdgu7llPuF0rAa89vn2vLzvv8jp
	 AnQHwzgK3mgPqvmhVmqMek9iJKAjUdinhYoLdO4BNL2HzZ3/DVufVAvtpfYFvuTljRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnOELOS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA9F606A686;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnOELOS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18ECF1F000DA;
	Mon, 28 Dec 2026 22:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496536;
	bh=KnDdZzZujWQwWfiUv7oG4cHSqr8sSrElYHSzzqr3IbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DnOELOS4H1voQZvbwXW+03UDZOzvhcUndsKY1p3uyj/9racJEZEv24TYhHKZyE/h9
	 QyhVOKbkPAizWvb2gihkX5/UDfsg28MZE5j2SyozCLGxdgy2AemZUckrN5elDee1+V
	 L6NTfM+4b+hVRheZ+0oYISQnYKZ6SfNGBKhcwuXTwmv47OPN8qBuDvU3+ZjcokZy93
	 vseLX4QHUrQ8LKTSd53NqCQrMHk9fYVdBw+OxChs2lyIfBvuyYsJlw2c/XrprF/6XH
	 96TnWgCE+omhvDKJD/8bGewt73AqkH3446czCyTwBvlPS4ySDCH7Olwj/fFnv9tBrs
	 5fbJtQ6J7sBGA==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-s390@vger.kernel.org,
	=?UTF-8?q?Breno=20Leit=C3=A3o?= <leitao@debian.org>,
	Nayna Jain <nayna@linux.ibm.com>,
	Paulo Flabiano Smorigo <pfsmorigo@gmail.com>,
	Harald Freudenberger <freude@linux.ibm.com>,
	Holger Dengler <dengler@linux.ibm.com>,
	Eric Biggers <ebiggers@kernel.org>
Subject: [PATCH 06/40] lib/crypto: aes-ccm: Keep CBC-MAC accumulator unencrypted
Date: Mon, 28 Dec 2026 14:21:09 -0800
Message-ID: <20261228222145.1157409-7-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228222145.1157409-1-ebiggers@kernel.org>
References: <20261228222145.1157409-1-ebiggers@kernel.org>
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

Change the AES-CCM library to leave the CBC-MAC accumulator unencrypted
on block boundaries rather than encrypting it immediately.

This prepares for stitched implementations such as arm64's, which
process AES-CTR and CBC-MAC in parallel.  Because decryption cannot
encrypt the current CBC-MAC block until AES-CTR produces the plaintext,
the parallel loop instead encrypts the previous CBC-MAC block alongside
the current counter block.  This leaves the CBC-MAC block unencrypted on
block boundaries.

This change also slightly simplifies the generic code.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 include/crypto/aes-ccm.h | 11 ++++---
 lib/crypto/aes.c         | 66 +++++++++++++++++++++-------------------
 2 files changed, 41 insertions(+), 36 deletions(-)

diff --git a/include/crypto/aes-ccm.h b/include/crypto/aes-ccm.h
index c52982dd91d2c..cd33844a24898 100644
--- a/include/crypto/aes-ccm.h
+++ b/include/crypto/aes-ccm.h
@@ -38,9 +38,10 @@ struct aes_ccm_ctx {
 	 */
 	const struct aes_ccm_key *key;
 	/*
-	 * The current CBC-MAC chaining value.  When not on a block boundary,
-	 * the partial block has been XOR'ed into this.  The number of partial
-	 * bytes is 'partial_len'.
+	 * The current CBC-MAC chaining value.  When partial_len == 0, this
+	 * holds a full block awaiting encryption.  Otherwise, the previous
+	 * block has already been encrypted and the first 'partial_len' bytes of
+	 * the current block have been XOR'ed into the result.
 	 */
 	u8 mac[AES_BLOCK_SIZE] __aligned(__alignof__(__be64));
 	/* The current counter, a 128-bit big endian value */
@@ -55,8 +56,8 @@ struct aes_ccm_ctx {
 	u64 data_remaining;
 	/* Current partial block length, 0 <= partial_len < AES_BLOCK_SIZE */
 	u32 partial_len;
-	/* True if associated data padding has been done */
-	bool ad_padded;
+	/* True once en/decrypted data processing has started */
+	bool data_started;
 };
 
 /**
diff --git a/lib/crypto/aes.c b/lib/crypto/aes.c
index dc045a31c70de..82410ed593f0e 100644
--- a/lib/crypto/aes.c
+++ b/lib/crypto/aes.c
@@ -1895,7 +1895,7 @@ int aes_ccm_init(struct aes_ccm_ctx *ctx, u64 data_len, u64 ad_len,
 	ctx->key = key;
 	ctx->ad_remaining = ad_len;
 	ctx->data_remaining = data_len;
-	ctx->ad_padded = false;
+	ctx->data_started = false;
 
 	/*
 	 * Initialize the zero-th counter block to:
@@ -1916,19 +1916,18 @@ int aes_ccm_init(struct aes_ccm_ctx *ctx, u64 data_len, u64 ad_len,
 
 	/*
 	 * Generate S_0 by encrypting the counter (this is used to encrypt the
-	 * auth tag later), and encrypt the zero-th CBC-MAC block.
+	 * auth tag later).  Then increment the counter from 0 to 1.
 	 */
 	aes_encrypt(&key->aes, ctx->s0, ctx->ctr);
-	aes_encrypt(&key->aes, ctx->mac, ctx->mac);
-
-	/* Increment the counter from 0 to 1. */
 	ctx->ctr[15] = 1;
 
 	if (ad_len) {
 		/*
-		 * Update CBC-MAC with the associated data length, represented
-		 * using either 2, 6, or 10 bytes depending on the length.
+		 * Encrypt the zero-th CBC-MAC block.  Then update CBC-MAC with
+		 * the associated data length, represented using either 2, 6, or
+		 * 10 bytes depending on the length.
 		 */
+		aes_encrypt(&key->aes, ctx->mac, ctx->mac);
 		if (likely(ad_len < 0xff00)) {
 			*(__be16 *)&ctx->mac[0] ^= cpu_to_be16(ad_len);
 			ctx->partial_len = 2;
@@ -1948,6 +1947,7 @@ int aes_ccm_init(struct aes_ccm_ctx *ctx, u64 data_len, u64 ad_len,
 			ctx->partial_len = 10;
 		}
 	} else {
+		/* Leave the zero-th CBC-MAC block unencrypted in ctx->mac. */
 		ctx->partial_len = 0;
 	}
 	return 0;
@@ -1957,10 +1957,12 @@ EXPORT_SYMBOL_GPL(aes_ccm_init);
 void aes_ccm_auth_update(struct aes_ccm_ctx *ctx, const u8 *ad, size_t len)
 {
 	size_t partial_len = ctx->partial_len;
-	bool enc_before = false;
 	size_t nblocks;
 
-	WARN_ON_ONCE(ctx->ad_padded);
+	WARN_ON_ONCE(ctx->data_started);
+
+	if (unlikely(len == 0))
+		return;
 
 	/*
 	 * We could warn on len > ad_remaining here, but underflow will be
@@ -1976,21 +1978,20 @@ void aes_ccm_auth_update(struct aes_ccm_ctx *ctx, const u8 *ad, size_t len)
 		ad += n;
 		len -= n;
 		partial_len += n;
-		if (partial_len < AES_BLOCK_SIZE) {
-			ctx->partial_len = partial_len;
+		if (len == 0) {
+			ctx->partial_len = partial_len % AES_BLOCK_SIZE;
 			return;
 		}
-		enc_before = true;
 	}
 
 	nblocks = len / AES_BLOCK_SIZE;
 	len %= AES_BLOCK_SIZE;
 	if (nblocks == 0) {
-		if (enc_before)
-			aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	} else {
 		aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, ad, nblocks,
-				  enc_before, /* enc_after= */ true);
+				  /* enc_before= */ true,
+				  /* enc_after= */ len != 0);
 		ad += nblocks * AES_BLOCK_SIZE;
 	}
 	crypto_xor(ctx->mac, ad, len);
@@ -2017,10 +2018,14 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 	 */
 	ctx->data_remaining -= len;
 
-	if (!ctx->ad_padded) {
-		ctx->ad_padded = true;
-		if (partial_len)
-			aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+	if (!ctx->data_started) {
+		/*
+		 * On the first data update, finish the associated data phase by
+		 * treating ctx->mac as a full block awaiting encryption.  If
+		 * the last associated data block was partial, this implicitly
+		 * zero-pads it.  Ignore any leftover partial_len.
+		 */
+		ctx->data_started = true;
 	} else if (partial_len) {
 		/*
 		 * The previous call ended on a non-block-aligned data_len, so
@@ -2040,7 +2045,6 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 			ctx->partial_len = partial_len;
 			return;
 		}
-		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	}
 
 	if (len >= AES_BLOCK_SIZE) {
@@ -2048,13 +2052,13 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 		nblocks = len / AES_BLOCK_SIZE;
 		if (enc)
 			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, src,
-					  nblocks, /* enc_before= */ false,
-					  /* enc_after= */ true);
+					  nblocks, /* enc_before= */ true,
+					  /* enc_after= */ false);
 		aes_ctr(dst, src, n, ctx->ctr, &ctx->key->aes);
 		if (!enc)
 			aes_cbcmac_blocks(ctx->mac, &ctx->key->aes, dst,
-					  nblocks, /* enc_before= */ false,
-					  /* enc_after= */ true);
+					  nblocks, /* enc_before= */ true,
+					  /* enc_after= */ false);
 		dst += n;
 		src += n;
 		len -= n;
@@ -2062,10 +2066,12 @@ static __always_inline void aes_ccm_crypt_update(struct aes_ccm_ctx *ctx,
 
 	if (len) {
 		/*
-		 * Ending on a non-block aligned data_len.  Generate the next
-		 * keystream block, use the needed portion of it, and leave it
-		 * cached in ctx->keystream in case this isn't the final call.
+		 * Ending on a non-block-aligned data_len.  Encrypt the pending
+		 * block in ctx->mac.  Then generate the next keystream block,
+		 * use the needed portion of it, and leave it cached in
+		 * ctx->keystream in case this isn't the final call.
 		 */
+		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 		aes_encrypt(&ctx->key->aes, ctx->keystream, ctx->ctr);
 		inc_be128_ctr(ctx->ctr);
 		if (enc)
@@ -2095,8 +2101,7 @@ void aes_ccm_encrypt_final(struct aes_ccm_ctx *ctx, u8 *authtag)
 {
 	WARN_ON_ONCE(ctx->ad_remaining != 0);
 	WARN_ON_ONCE(ctx->data_remaining != 0);
-	if (ctx->partial_len)
-		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+	aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	crypto_xor_cpy(authtag, ctx->mac, ctx->s0, ctx->key->authtag_len);
 	aes_ccm_zeroize_ctx(ctx);
 }
@@ -2112,8 +2117,7 @@ int aes_ccm_decrypt_final(struct aes_ccm_ctx *ctx, const u8 *authtag)
 		goto out;
 	}
 
-	if (ctx->partial_len)
-		aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
+	aes_encrypt(&ctx->key->aes, ctx->mac, ctx->mac);
 	crypto_xor(ctx->mac, ctx->s0, ctx->key->authtag_len);
 	err = crypto_memneq(ctx->mac, authtag, ctx->key->authtag_len) ?
 		      -EBADMSG :
-- 
2.98.0

