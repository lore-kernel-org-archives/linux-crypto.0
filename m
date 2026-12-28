Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496538;
	b=zxYHoNbvIRU6Lu+tgej44QSxT1EuYPC6SWGOCKlvTS8Y93hGoeE8Tx8fN0+p2a/E9k97
	 nkiR9jVGWQlktzOvZaPOGzOAjE1qhAINek8tyiJzTnKvY7E8MfAgGK1B+y5m7wjHi9yO3
	 IUNMhtC7vNyxnzLfAjJeN2ZP0upjhDA4aKcxnrp4WplC09BVyvzJCVPyyLOfQpGmorJeh
	 S7+wF6w8p6jj3IawUN3NvXcnVtdywXUG5gxLL3siAqZ0f0HBQt+CGwTykWE5J2fSOcJLM
	 vL2VxAwSGjbY7B5RfN/UTAtr5f9QIfxN19KGNsJJ/Cn/qLWjk4xTRQLmVNU1lhXLzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BDJHGAirZlaCap8N9dBecfS4tz+BKcFOonCqDPvISR4=;
	b=BwQtafOuOMKAU6nKWBV6Piyw0mZJe9b7xtayyvDiKKxVfp95UvbcxGSNVfSeDDb+y8/v
	 c3T5zD3LAJa0y4WnFOVEHWUJIO4ZZXVIXVK6Do9gz+s4AmbH1e0BDkpckx9XzBjBlqeAH
	 qnd050Zvj8BCyFB6WiFp86tcZ+kiIsRl+vCpC3Wjq7slMDS+/aroEx7BF+R+p6mVQf2GG
	 sr5sfVJG/f7+NalnJTdcUdde6SfWeGIppviw8cFr0MSFeHwneNE6URSbMHo73H7E5WQvF
	 0i2zgfRjza8AJkloFnGQow1DqzayVoB5zV9LcXTqnYWO318MN6xyfwdvFQqSBKLHldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWY4uT3w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB94606A687;
	Mon, 28 Dec 2026 22:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWY4uT3w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7A91F000DA;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496538;
	bh=BDJHGAirZlaCap8N9dBecfS4tz+BKcFOonCqDPvISR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PWY4uT3wt8hUWv7L1tigaSR3pB9s+xExKx4c/iOCnYlrBVUAjoFjTC65vzHBnfOmD
	 jBmAT0QysWXJF+DcVwZ6h0Sox4gSco01ivjvgXXPYpstZWoaHC+ebt2EFerzThO1BK
	 B/yMnrOZlAClb6IrDjn9nJDxmsvLHGm10V80IrkS75F88N3f5cAwfJRRiRfyF6sv4U
	 L1EMwef7gBV0yRR0pdnkwI9m0mS+fmXsEVtqWTlw2j7P+5fVo+mYy1B5vxNvroyBtg
	 fy/s93OYTP72SQtK9Ut2Bs2pS4WR8W8HO7SDRhDPP5mL6ScVz1k1mF/x9DIz4RkVGv
	 SQrTjaBGu0gwg==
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
Subject: [PATCH 09/40] crypto: arm64/ghash-ce - Use 32-bit register for 'int rounds'
Date: Mon, 28 Dec 2026 14:21:12 -0800
Message-ID: <20261228222145.1157409-10-ebiggers@kernel.org>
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

Per AAPCS64, the upper 32 bits of registers holding 32-bit integer
arguments are unspecified.  Zero-extend 'int rounds' in load_round_keys
rather than relying on the upper 32 bits of x7 being zero, and use w7
consistently in enc_block and pmull_gcm_enc_4x.

In practice, this bug was very unlikely to be hit with the existing
callers in ghash-ce-glue.c.  On arm64, 32-bit loads zero the upper 32
bits of the destination register.  'rounds' is always loaded directly
from the u32 field ctx->aes_key.nrounds, with no adjacent field accessed
that a compiler might coalesce into a 64-bit load.  Still, the assembly
should comply with the ABI.

'bytes' has the same bug.  A later commit will fix that separately.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/ghash-ce-core.S | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/crypto/ghash-ce-core.S b/arch/arm64/crypto/ghash-ce-core.S
index ba350d57fc766..68b2de8009e75 100644
--- a/arch/arm64/crypto/ghash-ce-core.S
+++ b/arch/arm64/crypto/ghash-ce-core.S
@@ -203,7 +203,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	add		\tmp, \rk, #64
 	ld1		{K0.4s-K3.4s}, [\rk]
 	ld1		{K4.4s-K5.4s}, [\tmp]
-	add		\tmp, \rk, \rounds, lsl #4
+	add		\tmp, \rk, \rounds, uxtw #4
 	sub		\tmp, \tmp, #32
 	ld1		{KK.4s-KM.4s}, [\tmp]
 	.endm
@@ -254,7 +254,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	.macro		pmull_gcm_do_crypt, enc
 	frame_push	1
 
-	load_round_keys	x7, x6, x8
+	load_round_keys	w7, x6, x8
 
 	ld1		{SHASH.2d}, [x3], #16
 	ld1		{HH.2d-HH4.2d}, [x3]
@@ -354,7 +354,7 @@ SYM_FUNC_END(pmull_ghash_update_p64)
 	ld1		{KS0.16b}, [x5]
 	mov		KS0.s[3], w11
 
-	enc_block	KS0, x7, x6, x12
+	enc_block	KS0, w7, x6, x12
 
 	ext		XL.16b, XL.16b, XL.16b, #8
 	rev64		XL.16b, XL.16b
@@ -538,7 +538,7 @@ SYM_FUNC_START_LOCAL(pmull_gcm_enc_4x)
 	enc_qround	KS0, KS1, KS2, KS3, \key
 	.endr
 
-	tbnz		x7, #2, .Lnot128
+	tbnz		w7, #2, .Lnot128
 	.subsection	1
 .Lnot128:
 	ld1		{K8.4s-K9.4s}, [x10], #32
@@ -549,7 +549,7 @@ SYM_FUNC_START_LOCAL(pmull_gcm_enc_4x)
 	.irp		key, K8, K9
 	enc_qround	KS0, KS1, KS2, KS3, \key
 	.endr
-	tbz		x7, #1, .Lout192
+	tbz		w7, #1, .Lout192
 	b		.Lout256
 	.previous
 
-- 
2.98.0

