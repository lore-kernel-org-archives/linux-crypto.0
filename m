Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414286;
	b=i3YUPRMFofHqL32KBrptdJSJnNWB3PSrXXDcpM6tf4cWBTgeef5ho4BHKQsHWPiNEmBv
	 JzdSAF9eooG2TJarBl/nUH2QE2278CCYOc8xGp5JGQ7IgL26dkLv02FSCDmDfyiaLD7Wx
	 RTjS07OxczlE3uYTWMPy+iJDvOyk5dUDok5A+zVA/B6Tb4hCDpRJgY0XbObnpjnnQ9D0d
	 jSCB9vsEjyCUwmSvpV+Rm8K9xBPRsKhLsXFY3IQsLK6Uby8pfEzxBCaay213aTbcHgk+T
	 EtsMxDgDxUsOpCoQdT25uojmzV5f61e0KhAyMA5Fp/2Zo8CVJY74m/Kek3OZTgs4Eyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EelIr4c06bYn2g6idiFjJRvyqetNN0oZLDrd7AECWz8=;
	b=aLGg2I8jv5vfLiLoDYDIqm8E0the6EJrk5N3kmmmT8e9m43Vp7d5/XB50KeFWcqfos39
	 5T06FzoGpuN26dKm/FKKsIRkCYDPhi/eO9dpRlPcMxnGlVM2/v3ykWQd18fMrm6s3TOwa
	 VJYQTIZiu2hmxtdNneqmsu7tPypayH29jr8WMUr825FymTsEGA+2H/4KN7dbQCXIKgcnv
	 7bIZr6ZSX2XYr0juPWROYpvtuHypEdE4rKxJtvFQ5AkVWR4BkYj0WRBAK2aeeCh0zbNOa
	 zMgsiqDfu/F+TjTzqVIeb5+pDyPkkUq1qeH4gWaamLjgsIrRACFAs1oH5/kS1iYW5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=dJurKwmi;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3508606A31F
	for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 23:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3508606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20210105 header.b=dJurKwmi
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bb88bc379dso2170792a91.3
        for <linux-crypto@vger.kernel.org>; Sun, 27 Dec 2026 15:31:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414285; x=1799019085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EelIr4c06bYn2g6idiFjJRvyqetNN0oZLDrd7AECWz8=;
        b=tKuTIu/qVaDkwR+6F3L0xnJV/JIvA2U16QWMquU7SvwvnpjS+GNr7seRjhIlxPFZQZ
         89fbFMYrwfLkIcM1u5GUBngTEw2T29tbyWdlEwUhUoetWOGoONvBqIR/MpVQ2OIqZcdt
         ZsgOd9daDWKQt3NXsOE8yODKxxSnJsSuExfRbbq8rGfyj1YV5X8Bf4c/avdBDahBWKz8
         1TwHJDjVSp0kCgla4iv/fVowbs+PJGNMks/rITZQ9QpBevCW6AiLkqzzMNDaYpmkJQi/
         wRkxcDhUJtdoFhMs8JZ5fHARLOipikHKG5Nh6Pknnt+7OPLm7F4rjQalHzLwJOgyrHO7
         l4xg==
X-Forwarded-Encrypted: i=1; AL+hErFFhUw8/hO1SdNwHnM/zTPlh6Emd38HUSO+AVdHnjIrLIcvegUQUNe0k46BS72KOfZR7DeBN6Bkja7ESjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXhSq0jj5QFdvKw5cnQdTaGUf6tnK8AVg/gdNZWlSe4/U4GCGj
	XmyUQJ/MxRAE9g2IlijsvvKm5lKbnuWMdOl+XN2UlzLryn81/iXLi3rP+kY3dPS1yBjNOhwrd6k
	jdMrJRkyAeafKzDmQx3BB11iBKn6/wVSf+78BFtw=
X-Gm-Gg: AZFdTZfLBub/UTY9MOe6YNnp2gbsxv2kv1Lor6PLSUXDb2hXM+zfsJabCwVOlxH4NAW
	Ncp58JCSDWIRk1mcWmh+o4s9pcDgduf2cNPDyhwdR/UtEcdij/7I1+R05pCogl2vQw16kiTHo5O
	RFGemYxi24CruDtX9CB39McYGsBLGz80VhH6B348r/zMp1dj2L8zwt6Z9Tv6ILfboJy0JoqurQQ
	xLBJMPGwKClPR5DVufZ3aQf+u7j8asCaZ0fOYnlUK3/JtQRb9POu5kLDP1KWsnHLjJ382SygJq2
	jsLho9mn2s8OnHLIvDkWixeZNiU+4zIB7fzDtY+fb0AblOHy5a4vdzDB+/y4SMqomh1WyLS5T8s
	NbLdAQWmtrX6p
X-Received: by 2002:a17:90a:fb52:b0:3ba:d4e:f344 with SMTP id 98e67ed59e1d1-3bbbb421d15mr10389811a91.29.1798414284990;
        Sun, 27 Dec 2026 15:31:24 -0800 (PST)
Received: from zx2c4.com (mail.zx2c4.com. [104.131.123.232])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb6b9960absm16820650a91.5.2026.12.27.15.31.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:31:24 -0800 (PST)
X-Relaying-Domain: zx2c4.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zx2c4.com; s=20210105;
	t=1798414279;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EelIr4c06bYn2g6idiFjJRvyqetNN0oZLDrd7AECWz8=;
	b=dJurKwmicLtDl7kf2OhMBtxdIewJj8+rrySRS94sHos9bNB1C+qdyZCgSZRW4n7hP0NIqB
	w6iUpHRiYa/r3qFEfVJZrIowWrJwDrVNcUKVEHTVVKbzZnDjK4cu1d52srC9F5rI+JKW3m
	mW7dnnKKvGJe2zfMmmxK7TnMmsogflg=
Received: 
	by mail.zx2c4.com (OpenSMTPD) with ESMTPSA id 01e88964 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Sun, 27 Dec 2026 23:31:18 +0000 (UTC)
From: "Jason A. Donenfeld" <Jason@zx2c4.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	linux-crypto@vger.kernel.org
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>
Subject: [PATCH crypto 2/3] crypto: x86 - process eight GHASH blocks at a time with PCLMUL and AVX
Date: Mon, 28 Dec 2026 00:31:03 +0100
Message-ID: <20261227233104.250660-3-Jason@zx2c4.com>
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

The POLYVAL implementation is really fast, by doing eight-way evaluation
with AVX. By reorganizing things, we can get basically the same
improvement with GHASH, because it already holds both H and the
accumulator in POLYVAL format. We just have to reverse each input block
before XORing in the accumulator.

Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
---
 include/crypto/gf128hash.h          |  5 ++
 lib/crypto/x86/gf128hash.h          | 50 ++++++++++++-----
 lib/crypto/x86/polyval-pclmul-avx.S | 86 ++++++++++++++++++++---------
 3 files changed, 101 insertions(+), 40 deletions(-)

diff --git a/include/crypto/gf128hash.h b/include/crypto/gf128hash.h
index 41c557d55965..5431e8652c9e 100644
--- a/include/crypto/gf128hash.h
+++ b/include/crypto/gf128hash.h
@@ -40,6 +40,10 @@ struct polyval_elem {
  * Use ghash_preparekey() to initialize this.
  */
 struct ghash_key {
+#if defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_X86)
+	/** @h_powers: Powers H^8 through H^1 in POLYVAL format */
+	struct polyval_elem h_powers[8];
+#else
 #if defined(CONFIG_CRYPTO_LIB_GF128HASH_ARCH) && defined(CONFIG_PPC64)
 	/** @htable: GHASH key format used by the POWER8 assembly code */
 	u64 htable[4][2];
@@ -50,6 +54,7 @@ struct ghash_key {
 #endif
 	/** @h: The hash key H, in POLYVAL format */
 	struct polyval_elem h;
+#endif
 };
 
 /**
diff --git a/lib/crypto/x86/gf128hash.h b/lib/crypto/x86/gf128hash.h
index 1957cd698c12..861977fe7292 100644
--- a/lib/crypto/x86/gf128hash.h
+++ b/lib/crypto/x86/gf128hash.h
@@ -20,34 +20,49 @@ asmlinkage void polyval_mul_pclmul_avx(struct polyval_elem *a,
 asmlinkage void ghash_blocks_pclmul(struct polyval_elem *acc,
 				    const struct polyval_elem *key,
 				    const u8 *data, size_t nblocks);
+asmlinkage void ghash_blocks_pclmul_avx(struct polyval_elem *acc,
+					const struct ghash_key *key,
+					const u8 *data, size_t nblocks);
 asmlinkage void polyval_blocks_pclmul_avx(struct polyval_elem *acc,
 					  const struct polyval_key *key,
 					  const u8 *data, size_t nblocks);
 
-#define polyval_preparekey_arch polyval_preparekey_arch
-static void polyval_preparekey_arch(struct polyval_key *key,
-				    const u8 raw_key[POLYVAL_BLOCK_SIZE])
+/* The last entry already holds H in POLYVAL representation. */
+static void precompute_powers(struct polyval_elem *h)
 {
-	static_assert(ARRAY_SIZE(key->h_powers) == NUM_H_POWERS);
-	memcpy(&key->h_powers[NUM_H_POWERS - 1], raw_key, POLYVAL_BLOCK_SIZE);
 	if (static_branch_likely(&have_pclmul_avx) && irq_fpu_usable()) {
 		kernel_fpu_begin();
 		for (int i = NUM_H_POWERS - 2; i >= 0; i--) {
-			key->h_powers[i] = key->h_powers[i + 1];
-			polyval_mul_pclmul_avx(
-				&key->h_powers[i],
-				&key->h_powers[NUM_H_POWERS - 1]);
+			h[i] = h[i + 1];
+			polyval_mul_pclmul_avx(&h[i], &h[NUM_H_POWERS - 1]);
 		}
 		kernel_fpu_end();
 	} else {
 		for (int i = NUM_H_POWERS - 2; i >= 0; i--) {
-			key->h_powers[i] = key->h_powers[i + 1];
-			polyval_mul_generic(&key->h_powers[i],
-					    &key->h_powers[NUM_H_POWERS - 1]);
+			h[i] = h[i + 1];
+			polyval_mul_generic(&h[i], &h[NUM_H_POWERS - 1]);
 		}
 	}
 }
 
+#define ghash_preparekey_arch ghash_preparekey_arch
+static void ghash_preparekey_arch(struct ghash_key *key,
+				  const u8 raw_key[GHASH_BLOCK_SIZE])
+{
+	static_assert(ARRAY_SIZE(key->h_powers) == NUM_H_POWERS);
+	ghash_key_to_polyval(raw_key, &key->h_powers[NUM_H_POWERS - 1]);
+	precompute_powers(key->h_powers);
+}
+
+#define polyval_preparekey_arch polyval_preparekey_arch
+static void polyval_preparekey_arch(struct polyval_key *key,
+				    const u8 raw_key[POLYVAL_BLOCK_SIZE])
+{
+	static_assert(ARRAY_SIZE(key->h_powers) == NUM_H_POWERS);
+	memcpy(&key->h_powers[NUM_H_POWERS - 1], raw_key, POLYVAL_BLOCK_SIZE);
+	precompute_powers(key->h_powers);
+}
+
 static void polyval_mul_x86(struct polyval_elem *a,
 			    const struct polyval_elem *b)
 {
@@ -67,7 +82,7 @@ static void polyval_mul_x86(struct polyval_elem *a,
 static void ghash_mul_arch(struct polyval_elem *acc,
 			   const struct ghash_key *key)
 {
-	polyval_mul_x86(acc, &key->h);
+	polyval_mul_x86(acc, &key->h_powers[NUM_H_POWERS - 1]);
 }
 
 #define polyval_mul_arch polyval_mul_arch
@@ -82,6 +97,8 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 			      const struct ghash_key *key,
 			      const u8 *data, size_t nblocks)
 {
+	const struct polyval_elem *h = &key->h_powers[NUM_H_POWERS - 1];
+
 	if (static_branch_likely(&have_pclmul) && irq_fpu_usable()) {
 		do {
 			/* Allow rescheduling every 4 KiB. */
@@ -89,13 +106,16 @@ static void ghash_blocks_arch(struct polyval_elem *acc,
 					 4096 / GHASH_BLOCK_SIZE);
 
 			kernel_fpu_begin();
-			ghash_blocks_pclmul(acc, &key->h, data, n);
+			if (static_branch_likely(&have_pclmul_avx))
+				ghash_blocks_pclmul_avx(acc, key, data, n);
+			else
+				ghash_blocks_pclmul(acc, h, data, n);
 			kernel_fpu_end();
 			data += n * GHASH_BLOCK_SIZE;
 			nblocks -= n;
 		} while (nblocks);
 	} else {
-		ghash_blocks_generic(acc, &key->h, data, nblocks);
+		ghash_blocks_generic(acc, h, data, nblocks);
 	}
 }
 
diff --git a/lib/crypto/x86/polyval-pclmul-avx.S b/lib/crypto/x86/polyval-pclmul-avx.S
index 7f739465ad35..7c42eebf9187 100644
--- a/lib/crypto/x86/polyval-pclmul-avx.S
+++ b/lib/crypto/x86/polyval-pclmul-avx.S
@@ -30,6 +30,7 @@
 #define GSTAR %xmm7
 #define PL %xmm8
 #define PH %xmm9
+#define BSWAP %xmm10
 #define TMP_XMM %xmm11
 #define LO %xmm12
 #define HI %xmm13
@@ -48,8 +49,21 @@
 .Lgstar:
 	.quad 0xc200000000000000, 0xc200000000000000
 
+.section .rodata.cst16.bswap_mask, "aM", @progbits, 16
+.align 16
+.Lbswap_mask:
+	.octa 0x000102030405060708090a0b0c0d0e0f
+
 .text
 
+/* GHASH uses the same powers and accumulator in POLYVAL representation. */
+.macro load_msg offset
+	movups \offset(MSG), %xmm0
+	.if .Lghash
+	vpshufb BSWAP, %xmm0, %xmm0
+	.endif
+.endm
+
 /*
  * Performs schoolbook1_iteration on two lists of 128-bit polynomials of length
  * count pointed to by MSG and KEY_POWERS.
@@ -85,14 +99,23 @@
  * extra multiplication of SUM and h^8.
  */
 .macro schoolbook1_iteration i xor_sum
-	movups (16*\i)(MSG), %xmm0
+	load_msg (16*\i)
 	.if (\i == 0 && \xor_sum == 1)
 		pxor SUM, %xmm0
 	.endif
-	vpclmulqdq $0x01, (16*\i)(KEY_POWERS), %xmm0, %xmm2
-	vpclmulqdq $0x00, (16*\i)(KEY_POWERS), %xmm0, %xmm1
-	vpclmulqdq $0x10, (16*\i)(KEY_POWERS), %xmm0, %xmm3
-	vpclmulqdq $0x11, (16*\i)(KEY_POWERS), %xmm0, %xmm4
+	.if .Lghash
+	movups (16*\i)(KEY_POWERS), %xmm5
+	mul_add %xmm5
+	.else
+	mul_add (16*\i)(KEY_POWERS)
+	.endif
+.endm
+
+.macro mul_add key
+	vpclmulqdq $0x01, \key, %xmm0, %xmm2
+	vpclmulqdq $0x00, \key, %xmm0, %xmm1
+	vpclmulqdq $0x10, \key, %xmm0, %xmm3
+	vpclmulqdq $0x11, \key, %xmm0, %xmm4
 	vpxor %xmm2, MI, MI
 	vpxor %xmm1, LO, LO
 	vpxor %xmm4, HI, HI
@@ -232,7 +255,7 @@
 	addq $(16*STRIDE_BLOCKS), KEY_POWERS
 	subq TMP, KEY_POWERS
 
-	movups (MSG), %xmm0
+	load_msg 0
 	pxor SUM, %xmm0
 	movups (KEY_POWERS), %xmm1
 	schoolbook1_noload
@@ -241,21 +264,21 @@
 	addq $16, KEY_POWERS
 
 	test $4, BLOCKS_LEFT
-	jz .Lpartial4BlocksDone
+	jz .Lpartial4BlocksDone\@
 	schoolbook1 4
 	addq $(4*16), MSG
 	addq $(4*16), KEY_POWERS
-.Lpartial4BlocksDone:
+.Lpartial4BlocksDone\@:
 	test $2, BLOCKS_LEFT
-	jz .Lpartial2BlocksDone
+	jz .Lpartial2BlocksDone\@
 	schoolbook1 2
 	addq $(2*16), MSG
 	addq $(2*16), KEY_POWERS
-.Lpartial2BlocksDone:
+.Lpartial2BlocksDone\@:
 	test $1, BLOCKS_LEFT
-	jz .LpartialDone
+	jz .LpartialDone\@
 	schoolbook1 1
-.LpartialDone:
+.LpartialDone\@:
 	schoolbook2
 	montgomery_reduction SUM
 .endm
@@ -289,31 +312,44 @@ SYM_FUNC_END(polyval_mul_pclmul_avx)
  * rdx - pointer to message blocks
  * rcx - number of blocks to hash
  *
- * void polyval_blocks_pclmul_avx(struct polyval_elem *acc,
- *				  const struct polyval_key *key,
- *				  const u8 *data, size_t nblocks);
+ * GHASH additionally reverses the bytes of each input block.
  */
-SYM_FUNC_START(polyval_blocks_pclmul_avx)
-	FRAME_BEGIN
+.macro hash_blocks ghash
+	.set .Lghash, \ghash
 	vmovdqa .Lgstar(%rip), GSTAR
+	.if \ghash
+	movaps .Lbswap_mask(%rip), BSWAP
+	.endif
 	movups (ACCUMULATOR), SUM
 	subq $STRIDE_BLOCKS, BLOCKS_LEFT
-	js .LstrideLoopExit
+	js .LstrideLoopExit\@
 	full_stride 0
 	subq $STRIDE_BLOCKS, BLOCKS_LEFT
-	js .LstrideLoopExitReduce
-.LstrideLoop:
+	js .LstrideLoopExitReduce\@
+.LstrideLoop\@:
 	full_stride 1
 	subq $STRIDE_BLOCKS, BLOCKS_LEFT
-	jns .LstrideLoop
-.LstrideLoopExitReduce:
+	jns .LstrideLoop\@
+.LstrideLoopExitReduce\@:
 	montgomery_reduction SUM
-.LstrideLoopExit:
+.LstrideLoopExit\@:
 	add $STRIDE_BLOCKS, BLOCKS_LEFT
-	jz .LskipPartial
+	jz .LskipPartial\@
 	partial_stride
-.LskipPartial:
+.LskipPartial\@:
 	movups SUM, (ACCUMULATOR)
+.endm
+
+SYM_FUNC_START(polyval_blocks_pclmul_avx)
+	FRAME_BEGIN
+	hash_blocks 0
 	FRAME_END
 	RET
 SYM_FUNC_END(polyval_blocks_pclmul_avx)
+
+SYM_FUNC_START(ghash_blocks_pclmul_avx)
+	FRAME_BEGIN
+	hash_blocks 1
+	FRAME_END
+	RET
+SYM_FUNC_END(ghash_blocks_pclmul_avx)
-- 
2.56.1

