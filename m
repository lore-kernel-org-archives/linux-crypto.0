Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703943;
	b=d2XwJ4NKUSXlui2dAPeZtbvjJP8UwKScIRlxU+gxa+TSu2l0SXkswI5az360m7cGLVUu
	 Xu9YdplWLpJgqG67JdhvKRy/I/qpRk3SIw9TvDlRfRbPfcvdWdE+IuOKM4PKvBfD5QkPB
	 UgSyazZbbIQ4f8ObDLraeqe9aGTKV3du2L2uoxqvRBd59GR8Twxj5WUvw3NhQRnhTlWjS
	 u02Z5K9P2MIiPc1j5diHezam2YfNbC2jD6mUBZYTs/7Ty2FrBTIh2kykW464NHC3WHClQ
	 283ryrGD5sSlaOJYQGft2unsOTCkR4QdzXIQbfztJaL7xxVlzBBFhe4MXK+acoR0lNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703943;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-MBO-RS-META:X-MBO-RS-ID;
	bh=v6Br4r23ml0IZh2tlrDJ6QZGcaYtyGhHAZT6CeS2Ihs=;
	b=bUpGU2fQv4ArU2lbLXN/ESJA1R1xEZLx4C/UP/D+z6IByQiMY2kXDQpjlJVP0So4VlxD
	 anTb9kC/eP/oiRedj8cslfk/CinHJW71VO8P7408By3ci43P6Q6aSstla8EVmQeLX32WV
	 BU4ahlD5cQCCYBZRJKuwr6CRc8LB5zZJhXhxGwuepehvkAVWbW3vy0cKy4olijRzJxY/Q
	 2H+GV9pSx5EUGpQ5MPxvHa36mP2YODCO6WthF+MdB1gPQu/yywD02UTnUQkjKuUaotw1e
	 t+CGxlj4mUz035G8sEetDQQcNXEj5ABznlL2mm20HrW2uNOPfWzilEGjwLS5K9sbckw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OKr4rr8p;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CACC606A332
	for <linux-crypto@vger.kernel.org>; Sat, 19 Dec 2026 18:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CACC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=OKr4rr8p
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jsCKY74CYzKqRs;
	Sat, 19 Dec 2026 19:12:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797703938;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=v6Br4r23ml0IZh2tlrDJ6QZGcaYtyGhHAZT6CeS2Ihs=;
	b=OKr4rr8p7yT2MGBwz3rhdzRX9AWZ7V4+ntZMgomMxdnzZwk68o9ytcrQg/KhcHUsj88PSB
	W+A6lLxjfDLKm0QBUI2COo7+JKYSqupRTntMh5gsad2F4jpJS8UnamGVwJv1AA72izllVS
	hTjB9BDCb3+a8bpI8Rll7odGUQZ/RREf4CwLaMW5f8a+RmSj3m8V6O4WaX/S/2mgwZSjzc
	DYbuMdgGsQXvKmDxIgpJIl7itre6WHNY4wwKH5gs9Q1PyFCzH0jisumvNSLQYwfZCoZA/P
	ruWYsYL2AGh3hcpq/kf2XYEwSmU67TVovDNwBMOh3LqYEYY60reHwew5u4JeyQ==
From: Lukas Beckmann <lbckmnn@mailbox.org>
Date: Sat, 19 Dec 2026 19:11:57 +0100
Subject: [PATCH] lib/crypto: x86/sm3: Limit FPU sections to 4 KiB
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-x86-sm3-fpu-chunking-v1-1-7d2a453da4d0@mailbox.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTMJrYjEqxAW7TDAaKykQw0J4
 e5UXb7F/zsoR2GFe7FD5I+ovEOGKQug2YWJUYZssJVtjDUtbm2D+rrguCSkOYWnhAmvjv2NyNW
 +GiCnS+RRtt+26//W5B9M6/cFx3ECnyc1QHgAAAA=
X-Change-ID: 20261218-x86-sm3-fpu-chunking-5aeb7cca4b0d
To: Eric Biggers <ebiggers@kernel.org>, 
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 linux-rt-devel@lists.linux.dev, x86@kernel.org, 
 Lukas Beckmann <lbckmnn@mailbox.org>
X-Mailer: b4 0.15.2
X-MBO-RS-META: o3tuzzhwe9nfae3qab59uz1eoaw9owhq
X-MBO-RS-ID: 60ef63f99148801b303

On x86 the SM3 functions run in a single FPU critical section
regardless of the input size. Since FPU critical sections disable
preemption, large inputs can lead to high scheduling latency.

Process the data in chunks of at most 4KiB and allow preemption in
between chunks as it is already done for other x86 functions using FPU.

A single non-preemptible section stays under 20 us (the target suggested
in [1]) as long as throughput is at least ~205 MB/s.

[1] https://lore.kernel.org/all/CAMj1kXGRNCEkTFPGM03h1N+HtOiLVMcm89UJYMZcuWjyFAp5Ag@mail.gmail.com/

Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
---
This is a follow up to
https://lore.kernel.org/all/20261216202933.GH2008@quark/

KUnit tests pass. The benchmark was extended by a 1M length locally.
Throughput on an Intel Atom x7425E at 2 GHz (median of 9 runs) in MB/s:

            SM3 (AVX)
    len before  after
     64     88     87
    128    124    124
    256    156    156
     4K    207    207
     1M    212    212

The throughput of 212 MB/s results in ~19.3 µs FPU section length which
is close to the 20 µs target. However, I don't think it is necessary to
go down to 2 KiB.
---
 lib/crypto/x86/sm3.h | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/lib/crypto/x86/sm3.h b/lib/crypto/x86/sm3.h
index 493887838888..d004a6db77a9 100644
--- a/lib/crypto/x86/sm3.h
+++ b/lib/crypto/x86/sm3.h
@@ -13,13 +13,20 @@ asmlinkage void sm3_transform_avx(struct sm3_block_state *state,
 static void sm3_blocks_avx(struct sm3_block_state *state,
 			   const u8 *data, size_t nblocks)
 {
-	if (likely(irq_fpu_usable())) {
-		kernel_fpu_begin_mask(0);
-		sm3_transform_avx(state, data, nblocks);
-		kernel_fpu_end();
-	} else {
+	if (unlikely(!irq_fpu_usable())) {
 		sm3_blocks_generic(state, data, nblocks);
+		return;
 	}
+	do {
+		/* Allow rescheduling every 4 KiB. */
+		size_t n = min_t(size_t, nblocks, 4096 / SM3_BLOCK_SIZE);
+
+		kernel_fpu_begin_mask(0);
+		sm3_transform_avx(state, data, n);
+		kernel_fpu_end();
+		data += n * SM3_BLOCK_SIZE;
+		nblocks -= n;
+	} while (nblocks);
 }
 
 DEFINE_STATIC_CALL(sm3_blocks_x86, sm3_blocks_generic);

---
base-commit: 994605127bfdccd0a0616e44b89289b35a4302f8
change-id: 20261218-x86-sm3-fpu-chunking-5aeb7cca4b0d

Best regards,
--  
Lukas Beckmann <lbckmnn@mailbox.org>

