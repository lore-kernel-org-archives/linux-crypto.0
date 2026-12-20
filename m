Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773993;
	b=Hwe/pY6LW8tFfabISxwvX19LCUQ9J4CXI9PBovI4uBNE0CckSVP4qLrPDNRJOWNcvAte
	 pdvhytJBHBXCdEHNn2s/U/dwihOJ3xNJcK0dp6cr2SpFN+TJO399wmEEo9pv9BPIW9csK
	 SEccQnJmQA18zlPZPBNbldlIc/i7u+VeKtTppPFdclGUxkhpuLDUbCbKStOQTLmg2GnXA
	 8+d7HgIJYPPUKk9nFs9+jc9FTBBGBvY1vc+tCRtVIVn49nWuU2KtwokXhmt8NVczi7egG
	 LP8LZMMWhn4qbGT+0KxTpaF25L++tksP+ad03klY6AYm4oyLBEBPDo5fWpNsG/PaDCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UxUNtkjDv6GR2tyroP8eVUy7271eUTzV3SsMha9E2Ok=;
	b=nCb+XneEcOZMch4O8/z4unZB26ptbK8WlVy29lrmCKfVDeHxb1i5rxgNOfnaGHA8LssT
	 Zwyoe05CYuiK5Vd3CtLWt7Ii0RjR1Tawvi29LZQ29F1eAso1i94jWpzMTQ2tEpzcr1518
	 SIZYmqsyQzoKoPjDrqOlKGNiu2FPvMwzL/RS5E8iN382ypm4YbjdTfp63K8LXAFZ4ZtDQ
	 YC/O0rDNSKv2+iP2pFG4n8Zu0K9fp7yyoshXS9p+e1voEu2yB43OGu7bRSCgxQss2EgpX
	 1PRA4E5CYH7Dph1rXZrYth3S4vf2Cbprf1SfVBHKvL5euZEVf4eLZ4VJnEniar5PCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VhFF7P/i";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FBD606A325
	for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 13:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FBD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhFF7P/i
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so699721eec.0
        for <linux-crypto@vger.kernel.org>; Sun, 20 Dec 2026 05:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773989; x=1798378789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UxUNtkjDv6GR2tyroP8eVUy7271eUTzV3SsMha9E2Ok=;
        b=VhFF7P/iX+ckgL8HagzI41I2BRJeot3/R0E+U/GJS2MKAXqKuOHrHvsiHiBfIqcbS6
         g56KECKnAoX5glEO1aMGX7rSEOrVvfbEe3kw2GIvTQRzIEQ1qQ7YpBRcJhCl4IMICnhP
         PQrQ5+gSCGc+7tnmoZ6bWIw/yibVmZl9YePXKc2QZEazmneHHlTjH81oF8lVFJpCPrtq
         RAanwKDuzUkWt0odJJFkhkAuuUffQDmnuDbgag0TrV8t9pjSF722D73l1KHtytbDCLwj
         DVcLET8/Zkh8O6NZSWtQW2SpR+5FiUqgEwjvrOq8WYje1Bp2Hn6iaV++QivKtz74qX/q
         e6HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773989; x=1798378789;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxUNtkjDv6GR2tyroP8eVUy7271eUTzV3SsMha9E2Ok=;
        b=O+zM+lxY63+E/eTEnoThwCA7cXwiOo4sGyWKAvFJJnbITi8GAoLnIfVHkJC/VlKd3b
         w0fSKErZu9krmbjxzF6t+buknR/zspXQqQy2rRH20E29RISA13EMV58UesU7yti/TLWE
         3QAYkIkUW2StQH9kJxagtSfrVBJJh9QjK/iTdUcsQ+zZDYErazFIO2LE/PsFL4HcA8c+
         vcd5KYPs/41srhls2Nb4IEV67XTIhvG71y95wpXrb0JdMH5lzAU2S9ijDo0JZ8JLExMJ
         2uQo37QYAAAvGclEVpUO4htdi7Bvtt8w683HLzDTdaGRn+q5pA3yu+qFLvZ+vTPJa0a6
         nKbg==
X-Forwarded-Encrypted: i=1; AL+hErE4Bgx9nT7R+VmT8gQrxK5TmRmkZFNs1sG1jQBhXEtoQ8ojUn4223E5FTqpK9TJQAWOcw0dmokvgS71C0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG45h1nIGoGDvjmG6KRi4vckILaxCAPYxpzeN7BruA4PEWEKkal
	MDLDbirY/CddAFk88InUr2tb5KTPFBLlk3GubtLZibQS3Z8+QpW+4SNU
X-Gm-Gg: AZFdTZe4CMZ9YG0QlwqvkoyUlMxCJsO/9xkw9NUJcM4kjxnIYLJjwADYiMSCp5/rRTH
	dPqTYrJWZvDIlkgI0EWS4MwqndzhwxdMCZX/R+c6COPIM31RKT8xk0AHojgNKAHtYbX3Jjz5RgR
	ozRub0psiGTz1Gsz7yA2+zJTvBA4CCh4vZXbQ5SB+wU17dwm3e2glRuv5JSKaRDQSQyIZf6rRks
	yzlvqqPeCzrMROzhVSgPoYWAxXldktfUYO55GJR7rGL+TQIzDXo3nj+FvebjA2mqKLdXCvDMiPC
	38gMxKnlIej8am1HE/nxrSX4qO8IIcmr2fkYWCs7Oelk9bYoOUfChIb7cSDiqCBmOcf1hqQraoI
	nL6VVYObguindztVmT45WxZ2pj7EHFUtP6x+ePnZE0RbGlk9rlgKyeAxXGIEFIb2mtH5aVk8A/2
	dClz8ah0pGZpQowYZ8Kj1N5tb1GXmCwWNe+rIGFjt7LtReHwEbj8BeUDwI0B18/GiZiq/8J1zCr
	YYh9h8vrNuGPqn/fRYIzo/MO/QPiNxbglUWyfoQPI2//PzY2Sb80FSkzaYOT+ny1wS763MfHoje
	F81q+Wwlc9YHYwkzcP8nlQXf7n0ljC9VEAvQ7an9eN2haGMVdRP4AA==
X-Received: by 2002:a05:693c:2d89:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38a99ff0246mr5983416eec.4.1797773988787;
        Sun, 20 Dec 2026 05:39:48 -0800 (PST)
Received: from gentoo ([49.204.144.242])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm15021048eec.16.2026.12.20.05.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:48 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
Date: Sun, 20 Dec 2026 19:09:42 +0530
Message-ID: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
tbl with bswap_mask like x86 does with pshufb for reversing the bytes
of a vector to perform equivalent of rev64+ext.

This improves performance for 4kB input size and observed around 15-20%
speedup on Cortex-X925, X4, A720 cores using userspace benchmark
for the same logic.

Tested for correctness using KUnit for AArch64 using QEMU for both p64
and p8 code paths.

Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>
---
 lib/crc/arm64/crc-t10dif-core.S | 57 +++++++++++++++------------------
 1 file changed, 26 insertions(+), 31 deletions(-)

diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 878c1c50d0c6..df9466dee061 100644
--- a/lib/crc/arm64/crc-t10dif-core.S
+++ b/lib/crc/arm64/crc-t10dif-core.S
@@ -74,6 +74,7 @@
 	init_crc	.req	w0
 	buf		.req	x1
 	len		.req	x2
+	byteshift_ptr	.req	x4
 	fold_consts_ptr	.req	x5
 
 	fold_consts	.req	v10
@@ -86,6 +87,7 @@
 	t8		.req	v22
 
 	perm		.req	v27
+	bswap_mask	.req	v28
 
 	.macro		pmull16x64_p64, a16, b64, c64
 	pmull2		\c64\().1q, \a16\().2d, \b64\().2d
@@ -181,13 +183,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	pmull16x64_\p	fold_consts, \reg1, v8
 
-	rev64		v11.16b, v11.16b
-	rev64		v12.16b, v12.16b
+	tbl		v11.16b, {v11.16b}, bswap_mask.16b
 
 	pmull16x64_\p	fold_consts, \reg2, v9
 
-	ext		v11.16b, v11.16b, v11.16b, #8
-	ext		v12.16b, v12.16b, v12.16b, #8
+	tbl		v12.16b, {v12.16b}, bswap_mask.16b
 
 	eor		\reg1\().16b, \reg1\().16b, v8.16b
 	eor		\reg2\().16b, \reg2\().16b, v9.16b
@@ -207,6 +207,14 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	.macro		crc_t10dif_pmull, p
 
+	// bswap_mask = {0xf, 0xe, ..., 0x0}, the tbl indices for reversing
+	// the bytes of a vector. The first 16 bytes of .Lbyteshift_table are
+	// {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibble.
+	adr_l		byteshift_ptr, .Lbyteshift_table
+	movi		v8.16b, #0xf
+	ld1		{bswap_mask.16b}, [byteshift_ptr]
+	and		bswap_mask.16b, bswap_mask.16b, v8.16b
+
 	// For sizes less than 256 bytes, we can't fold 128 bytes at a time.
 	cmp		len, #256
 	b.lt		.Lless_than_256_bytes_\@
@@ -220,22 +228,14 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	ldp		q4, q5, [buf, #0x40]
 	ldp		q6, q7, [buf, #0x60]
 	add		buf, buf, #0x80
-	rev64		v0.16b, v0.16b
-	rev64		v1.16b, v1.16b
-	rev64		v2.16b, v2.16b
-	rev64		v3.16b, v3.16b
-	rev64		v4.16b, v4.16b
-	rev64		v5.16b, v5.16b
-	rev64		v6.16b, v6.16b
-	rev64		v7.16b, v7.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
-	ext		v1.16b, v1.16b, v1.16b, #8
-	ext		v2.16b, v2.16b, v2.16b, #8
-	ext		v3.16b, v3.16b, v3.16b, #8
-	ext		v4.16b, v4.16b, v4.16b, #8
-	ext		v5.16b, v5.16b, v5.16b, #8
-	ext		v6.16b, v6.16b, v6.16b, #8
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
+	tbl		v1.16b, {v1.16b}, bswap_mask.16b
+	tbl		v2.16b, {v2.16b}, bswap_mask.16b
+	tbl		v3.16b, {v3.16b}, bswap_mask.16b
+	tbl		v4.16b, {v4.16b}, bswap_mask.16b
+	tbl		v5.16b, {v5.16b}, bswap_mask.16b
+	tbl		v6.16b, {v6.16b}, bswap_mask.16b
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 
 	// XOR the first 16 data *bits* with the initial CRC value.
 	movi		v8.16b, #0
@@ -288,8 +288,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	pmull16x64_\p	fold_consts, v7, v8
 	eor		v7.16b, v7.16b, v8.16b
 	ldr		q0, [buf], #16
-	rev64		v0.16b, v0.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
 	eor		v7.16b, v7.16b, v0.16b
 	subs		len, len, #16
 	b.ge		.Lfold_16_bytes_loop_\@
@@ -310,13 +309,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	// v0 = last 16 original data bytes
 	add		buf, buf, len
 	ldr		q0, [buf, #-16]
-	rev64		v0.16b, v0.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
 
 	// v1 = high order part of second chunk: v7 left-shifted by 'len' bytes.
-	adr_l		x4, .Lbyteshift_table + 16
-	sub		x4, x4, len
-	ld1		{v2.16b}, [x4]
+	sub		byteshift_ptr, byteshift_ptr, len
+	ldr		q2, [byteshift_ptr, #16]
 	tbl		v1.16b, {v7.16b}, v2.16b
 
 	// v3 = first chunk: v7 right-shifted by '16-len' bytes.
@@ -343,8 +340,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	// Load the first 16 data bytes.
 	ldr		q7, [buf], #0x10
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 
 	// XOR the first 16 data *bits* with the initial CRC value.
 	movi		v0.16b, #0
@@ -381,8 +377,7 @@ SYM_FUNC_START(crc_t10dif_pmull_p8)
 
 	crc_t10dif_pmull p8
 
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 	str		q7, [x3]
 
 	frame_pop
-- 
2.56.1

