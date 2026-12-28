Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496537;
	b=w0bj79WuZk2h9o0RS6JtKStfJ08H5ooVie5h8aUIVgxEY8X+CkuuZ/wkN6sDmaH88pxj
	 YJtUlHkqj8/fmfW2ucL0jXCEHQ+QI4k8P9J2eTWxm8fxK+3ykbEVoz0Fvx7ZjudEn1YN6
	 pssD44eZDGIXAg0T7ANZMBmazH/F9L/e3aq4SroRmidX5WhrvTGDk5X9G9pEWtuIld56u
	 JWRLNcB+uHZ0RV0qt8UkWzpsSl2LPhSkF9w+g1/9e4KoBjG8XtLptTGsfr2EHXKgHgPes
	 L8WSCXKh8ECKyk+TPFRGRu+jHKp2Y6uPGMfdlFxXH3EkfRK0wIx8iCDk3qNgWDp+CsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EI8xtO76HzES0iidHBaOd/ahXGUkvigUJP0XP7YNnpw=;
	b=Jt8v9RmunD/6RKlvDhX35Q4C7UXqH/2U6oD6q+tj29XGEPZF15LcL/GqO6xksXy2ZaBf
	 c1N0OCkKzzjr+C/sZraN7fzA9soF2aiLY2T4Vj19vNdwavaUN5NnkUXoDpzxwPPrwY+mD
	 s/29AAP+TTMEKaXig+0Th5lyRsvd197tm9xF0sAd6pBuW9R6wKn4XWcDUDEA1xu5q/JuE
	 dVEgDcsXq3Wrt50ypQmjIPokXuUbd80xzfDwV8BMcU3jAYlUm1iwh015Kc3TdkT8Ak5QR
	 RrV6CCD8Xf8nsOnHXXzjxeI4i9Uvv5cv19kq7iadnmD/fZrJvWRhq2riXCDKeLEQj/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRODPLqf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4900606A692;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRODPLqf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21EEE1F000D9;
	Mon, 28 Dec 2026 22:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496537;
	bh=EI8xtO76HzES0iidHBaOd/ahXGUkvigUJP0XP7YNnpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hRODPLqfuJLf99c3B4Jh8/WTSFz5LBotaiLq69M1hKEmMZssbfo0+iYI74zEZ2V+g
	 EtHL4RwkbK1wILWzxYF7ymKQrFx5dkFyxhf6yP+/i2TxgoejetiToJ0vQYq6cG/iht
	 CBgLLeGLzXbvzInmPU6IAEcGpqD/PWWOGfAQUu7BLuyIJLcdAgpJKSEafp/acpKl09
	 XsmP2qpdHhXTv8r8xPYzh9tDh9YA2urIT7gNcaK5TvdTI/Lx62tkXRVsE2X6SR4Py6
	 bc65P5sKNGyUiDqJ8X0wHDO964DniU7DZ050Vh7ivDKPGDvCWxLroT3AjoMR7u8LPj
	 7S0b7xO5VrubA==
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
Subject: [PATCH 08/40] crypto: arm64/aes-neonbs - Use 32-bit registers for 'int rounds'
Date: Mon, 28 Dec 2026 14:21:11 -0800
Message-ID: <20261228222145.1157409-9-ebiggers@kernel.org>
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
arguments are unspecified.  Use 32-bit registers when operating on
'int rounds' in aes-neonbs-core.S.

In practice, this bug was very unlikely to be hit with the existing
callers in aes-neonbs-glue.c.  On arm64, 32-bit loads and arithmetic
instructions zero the upper 32 bits of the destination register.
'rounds' is always a small positive 32-bit integer, never narrowed from
a 64-bit value, and has no adjacent struct field to coalesce into a
64-bit load.  Still, the assembly should comply with the ABI.

'blocks' has the same bug.  Later commits will fix that separately.

Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm64/crypto/aes-neonbs-core.S | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/crypto/aes-neonbs-core.S b/arch/arm64/crypto/aes-neonbs-core.S
index ba1f981a5464d..74c7db2d76101 100644
--- a/arch/arm64/crypto/aes-neonbs-core.S
+++ b/arch/arm64/crypto/aes-neonbs-core.S
@@ -20,7 +20,7 @@
 
 	.text
 
-	rounds		.req	x11
+	rounds		.req	w11
 	bskey		.req	x12
 
 	.macro		in_bs_ch, b0, b1, b2, b3, b4, b5, b6, b7
@@ -395,7 +395,7 @@ SYM_FUNC_START(aesbs_convert_key)
 	movi		v15.16b, #0x80
 	ldr		q16, M0
 
-	sub		x2, x2, #1
+	sub		w2, w2, #1
 	str		q7, [x0], #16		// save round 0 key
 
 .Lkey_loop:
@@ -415,7 +415,7 @@ SYM_FUNC_START(aesbs_convert_key)
 	not		v5.16b, v5.16b
 	not		v6.16b, v6.16b
 
-	subs		x2, x2, #1
+	subs		w2, w2, #1
 	stp		q0, q1, [x0], #128
 	stp		q2, q3, [x0, #-96]
 	stp		q4, q5, [x0, #-64]
@@ -493,7 +493,7 @@ SYM_FUNC_END(aesbs_encrypt8)
 
 	.align		4
 SYM_FUNC_START_LOCAL(aesbs_decrypt8)
-	lsl		x9, rounds, #7
+	lsl		w9, rounds, #7
 	add		bskey, bskey, x9
 
 	ldr		q9, [bskey, #-112]!		// round 0 key
@@ -568,7 +568,7 @@ SYM_FUNC_END(aesbs_decrypt8)
 	mov		x19, x0
 	mov		x20, x1
 	mov		x21, x2
-	mov		x22, x3
+	mov		w22, w3
 	mov		x23, x4
 
 99:	mov		x5, #1
@@ -594,7 +594,7 @@ SYM_FUNC_END(aesbs_decrypt8)
 	ld1		{v7.16b}, [x20], #16
 
 0:	mov		bskey, x21
-	mov		rounds, x22
+	mov		rounds, w22
 	bl		\do8
 
 	st1		{\o0\().16b}, [x19], #16
@@ -641,7 +641,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 	mov		x19, x0
 	mov		x20, x1
 	mov		x21, x2
-	mov		x22, x3
+	mov		w22, w3
 	mov		x23, x4
 	mov		x24, x5
 
@@ -675,7 +675,7 @@ SYM_FUNC_START(aesbs_cbc_decrypt)
 	ld1		{v7.16b}, [x20]
 
 0:	mov		bskey, x21
-	mov		rounds, x22
+	mov		rounds, w22
 	bl		aesbs_decrypt8
 
 	ld1		{v24.16b}, [x24]		// load IV
@@ -764,7 +764,7 @@ SYM_FUNC_START_LOCAL(__xts_crypt8)
 	stp		q16, q17, [x6]
 
 	mov		bskey, x2
-	mov		rounds, x3
+	mov		rounds, w3
 	br		x16
 SYM_FUNC_END(__xts_crypt8)
 
@@ -838,7 +838,7 @@ SYM_FUNC_START(aesbs_ctr_encrypt)
 	next_ctr	v7
 
 	mov		bskey, x2
-	mov		rounds, x3
+	mov		rounds, w3
 	bl		aesbs_encrypt8
 
 	ld1		{ v8.16b-v11.16b}, [x1], #64
-- 
2.98.0

