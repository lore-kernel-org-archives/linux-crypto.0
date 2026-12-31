Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798739051;
	b=2BYc6NmGcEk3ED/yIohcLOV7n2IdGbkT7ZlZThjy12/UuvlKLR1glK2ZTo+DLDCOLCwb
	 cFuDqgdE0PrxE2fB0NSj43LtQ/BezrFIKcmt+hgp/fZBf2VDOC2AEkdlCepWLR94n0A0r
	 gZ/KOgo0S/JmGuNrRCXnglmymiGYwpZwMDRTgVCGiEyOsf4Q+mAr9IXyC7jJU8om/NHd/
	 UtGgXiOZV7WjmA4e9G49TW2PJaxYi1B4o8LSaTocv815VCE58VR4MBPoQthh6e5SAQD1f
	 Sk+JG1fpi7UOpnYVCqEkdu1dBf5B3NtLGrFvoScsUSM5YzkjlizeaLv/rLGs/6qRdjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UF4KhMns+Hzwb7s74sexCf7P7So4qGW4vAq9ukqjHFI=;
	b=FJz3nRqJCERdhl02hbo0b6pa/lxMFUz+3+iznZ5xZYRPE8vSR1ihUf9dQq2ZQ/EF5rLS
	 Cdxyv25Dvdq4Kh0QnJMXVJz8XnmG/UcBxi6ngOjSeXCS/C4hvgqoyEwappW3BDlkauewa
	 8ncPWvhl6F6rE9zhEyJzfuva+OO8QaDuE0nvDSt5pjhnda6NGICGL8LoYSAKxzKwLvDEd
	 FvD1bWv713wUkMUu6UTnPoElX7W+3Bc6LxefT3YxV9es7XU1kFjlTHavXc19LAlwIF8yb
	 6PUu906yXnwVxthrxUThVI61TmGCYPjbgr710PZg3eFpF+iIy76DAi28oKGmy9vvxpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/05QHIu";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02788606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 17:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02788606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/05QHIu
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso16559046c88.0
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 09:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739050; x=1799343850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UF4KhMns+Hzwb7s74sexCf7P7So4qGW4vAq9ukqjHFI=;
        b=g/05QHIuMuepiPfKqkWzPD5ipLbN1eiTqsCwXnHNAHF6Hw8LnybV7a7ub0iXUkxcJm
         iokUNU3ML92kKbMYGUbsBXHuenUo2Xdck4OSN5LNABGKuZWmTylp3FoP1jllebflR6Ie
         UZ5KctsZmTYs1Y72BfihREBp08JvBkC6AgF4cynKSGG4QyviXjrPkgqGovEE54gLqoLO
         cx7NWZJEfa6j8c1qEX83WdoS0k3iwpPlWIkhEpsJsjTFkxSpAFpTsVKX8dxqioPBd0NB
         C2CqFgB/SP44Olh7wvQcBNpbLdYyUQ0C+0dAcn+B6zkeyKRMf1Otg7Srus/Yfg+dY7kX
         nDOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739050; x=1799343850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UF4KhMns+Hzwb7s74sexCf7P7So4qGW4vAq9ukqjHFI=;
        b=0S4gvK9Sneucj+lEQ4IQY35/TmnzAXkjtG3ew+dZbkLV+rDCY7JYz+gXybC5SNzVwE
         5valEfiYxdN1Jy2j/zw6YsixV/7fxnfIfWGIW3mEjYvV+mHLxKl//k1LGZ9HBbl/s2oD
         ZLCBi2M+5Z8mJREjX7mv+pGIxIpUxUnkjAxezRySwwU0/uRmEpv+IUPKPytr3q0V+vbw
         XC9tcANWSRwznU+j/UVdw1wtfrQif74C+7zrGrDA1i0nGgTzoe7fqmEwLbUjCVrQPxbe
         8I8k5r1Do6UqFzpWRAUeR0YYm7aT3MHWJrBeP08+cIWSLyBMdY+SMPm+ezocBFocSc4a
         PNSQ==
X-Forwarded-Encrypted: i=1; AL+hErE0mhLDWzJfCnfrZcZuq2xpJ1qrDcrmEMA/hlyEmZa2F35SKAgllXsvK2zTHq1W2gdMxhmymFyGo++0OW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2M90wFSjfDC5ZGB3lcK0+nJkG4MQeReZ6U/5ijeTRwA8ZxGKO
	tyHNQUd8t/6bPbkNbXUiMWxlEBiKXElDovA9c3u+gojkBIzfCZSn7Cos
X-Gm-Gg: AZFdTZfzCq2T2tVLwZ0VO9OubPNimO3y+KLq3EMtluNQTwg5z73nTJkiJG/Av2dBuU4
	qXL4MYVf3STH8L0prKiMAP1iDjSAgKVvAFrZ161ff1RqyaOzXihaRXngp5JM96ieC3g2ovyhmWM
	WivxLKl2PwXlW5pgYy6EWp66kzRRniDQfIuyx/tZBR6k2qFG4GTRLitc2fC0nT/J+jy2GGmqms/
	deLWXMjfR2ssnM6jj9OEiIf6IvQl3ZsgpNCbpuToqdk8NufPZ4v6fsDgi61GMxpUsQmEQVJFMRs
	3CI4O3t3+xD3hDVEL4/6FRDnYVsfKEu9aP2jjJFeTbvUkOaSoSJccCQQqROE/YAhJevNAG1rSjG
	FjqCF/24o2cEJWkwTfVGVPWE+YyQ0DIcIRDf6oWe+IRH7+mDoDdtUSNxV0iHe0lWFzRmTIJ7Dbq
	BgoU/Nh9e15AdduwX0Z9aszmiB3desyrbU5BdStfSRmwzqr82h4ZwL4Ls+B1BF+sp4MS8CBpRjs
	aA0QSXokGzJGa6x+aiNaloWtXunSh7EedXKYFLtuqKn5nLaB2NTAJVXhGOgWvP5374prwqqkhDJ
	1nWoOLQNoOsL8ebHiKrZEtH7+0BnuDFmOlD8dNQWqvYPYOzGdhHRlLJwDUm//Tfmukb1/AiQ17M
	=
X-Received: by 2002:a05:701a:814d:10b0:1b6:2b65:a574 with SMTP id a92af1059eb24-1c9b7bc8367mr30311654c88.19.1798739049903;
        Thu, 31 Dec 2026 09:44:09 -0800 (PST)
Received: from gentoo ([49.204.144.207])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm114372040c88.0.2026.12.31.09.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 09:44:09 -0800 (PST)
From: Shreesh Adiga <16567adigashreesh@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: [PATCH v2] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
Date: Thu, 31 Dec 2026 23:14:04 +0530
Message-ID: <20261231174404.1332456-1-16567adigashreesh@gmail.com>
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
Changes in v2:
 Use dedicated storage for bswap_mask instead of deriving it from
 byteshift_table and place it infront of byteshift_table.

 lib/crc/arm64/crc-t10dif-core.S | 61 ++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 31 deletions(-)

diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
index 878c1c50d0c6..b5a477d58f59 100644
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
@@ -207,6 +207,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	.macro		crc_t10dif_pmull, p
 
+	adr_l		byteshift_ptr, .Lbyteshift_table
+	// Load bswap_mask reg with .Lbswap_mask contents, which immediately
+	// precedes .Lbyteshift_table.
+	ldr		q28, [byteshift_ptr, #-16]
+
 	// For sizes less than 256 bytes, we can't fold 128 bytes at a time.
 	cmp		len, #256
 	b.lt		.Lless_than_256_bytes_\@
@@ -220,22 +225,14 @@ SYM_FUNC_END(__pmull_p8_16x64)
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
@@ -288,8 +285,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 	pmull16x64_\p	fold_consts, v7, v8
 	eor		v7.16b, v7.16b, v8.16b
 	ldr		q0, [buf], #16
-	rev64		v0.16b, v0.16b
-	ext		v0.16b, v0.16b, v0.16b, #8
+	tbl		v0.16b, {v0.16b}, bswap_mask.16b
 	eor		v7.16b, v7.16b, v0.16b
 	subs		len, len, #16
 	b.ge		.Lfold_16_bytes_loop_\@
@@ -310,13 +306,11 @@ SYM_FUNC_END(__pmull_p8_16x64)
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
@@ -343,8 +337,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
 
 	// Load the first 16 data bytes.
 	ldr		q7, [buf], #0x10
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 
 	// XOR the first 16 data *bits* with the initial CRC value.
 	movi		v0.16b, #0
@@ -381,8 +374,7 @@ SYM_FUNC_START(crc_t10dif_pmull_p8)
 
 	crc_t10dif_pmull p8
 
-	rev64		v7.16b, v7.16b
-	ext		v7.16b, v7.16b, v7.16b, #8
+	tbl		v7.16b, {v7.16b}, bswap_mask.16b
 	str		q7, [x3]
 
 	frame_pop
@@ -449,6 +441,13 @@ SYM_FUNC_END(crc_t10dif_pmull_p64)
 	.quad		0xf65a57f81d33a48a	// floor(x^80 / G(x)) - x^64
 	.quad		0x8bb7000000000000	// (G(x) - x^16) * x^48
 
+// bswap_mask = {0xf, 0xe, ... 0x1, 0x0}, the tbl indices for reversing
+// the bytes within a vector. It is loaded relative to .Lbyteshift_table,
+// so it must immediately precede .Lbyteshift_table.
+.Lbswap_mask:
+	.byte		 0xf,  0xe,  0xd,  0xc,  0xb,  0xa,  0x9,  0x8
+	.byte		 0x7,  0x6,  0x5,  0x4,  0x3,  0x2,  0x1,  0x0
+
 // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
 // len] is the index vector to shift left by 'len' bytes, and its bitwise
 // NOT is the index vector to shift right by '16 - len' bytes.
-- 
2.56.1

