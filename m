Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447854;
	b=NUABbaHQ0xBeTMMz3KCGR2OuDumytP5eSoOMnk0X44twdkCk+YZHXIgVpRVBFLRV+RO1
	 XiwgtL+T+r2K82NV0mwv2aygfj7RWapwq6yaGpo8wbhfS/DcbtuB/6uWqfMDKn/HjmGnm
	 qNnaOss0HaZsTI8EpYzTUZfeBkZ33xb/774NgbnKJDtCNUo2tLvlSLmiKu2YdaQtEllL/
	 0iuDSL0nohZB69X4IjA3Mz9VdBXDR4nmplCKK/uvCHJnRylM+wE+gAHCTcjduE7I6Lf66
	 2Zi2LRyshb/y3hA1oHLad1jAhiSdkwcwmtiMNOuMqjL21E/Eb/8wrhds7+mmP5jFjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fBfLEKm7LMCq/P/WNKP8eHJWefoVXOfQupCiMb1SbYI=;
	b=QFmZWc0juFflgSg1wd+W0R+lzhKv4UwDIM/63Jwd9kHqzhkMcJwJLewrM+64PYckyZ5O
	 n1efZFZre/f6uOW3ZFVwvi/eH+KHj8u23ovh+MM1x+vvQfOokgWDNO7BlVlfRmAX8gfEF
	 3AyckLW3vX3j3+Prd5f068OHRb3/PVOUZZ7zZV8gfMbEI1PfdXk1duO7cSXhDfBsqmp9e
	 zLyUSBI8kfgguEfE0WyjCbmeKJVpkrrp8K3pfIIZrWKCdgU274MxCBEap/TWjmgVjpq0H
	 MCNwV6k4uvtlPcpmdI6hoxclkKyxXN9Z6a+F+UmdK1onhUDiV8v5Oy8sme5oDSRg6rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RG23rYBU;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51139606A683
	for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 08:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51139606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=RG23rYBU
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2777096a12.2
        for <linux-crypto@vger.kernel.org>; Mon, 28 Dec 2026 00:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798447854; x=1799052654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fBfLEKm7LMCq/P/WNKP8eHJWefoVXOfQupCiMb1SbYI=;
        b=RG23rYBU0cgU+vE/Z498Dp99nqy0V2w3hXPGw8qQFnIEOrT6XVUWMeRSnZYrS+XzDv
         4slL1kl9ma4m2TqmG4HsLsFlkSEj0PfgTuGSx4sR+p/hdIHRUtcotQgr+SXLFUAjOSuX
         Vxlg9rgFk5l13haP/OddxivSo6XCRpi6F2bL8cCE1RHn3pQCcun8jNbWxG/Tki//BRzs
         MUqpxTAYI7FJO+/bpUYfwbOxwqnf99jV1YazS84Qr7/KsuqBWWEV0JmdzOVcyaxKt5vn
         oZTe9fldqJoLaQd+LvZxJqRZ0tzLp7t13vJXGmDd2CT4Kfqtu9hjmiqTkLltQlrHi3hB
         2Cfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447854; x=1799052654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fBfLEKm7LMCq/P/WNKP8eHJWefoVXOfQupCiMb1SbYI=;
        b=SMHvdI6kItpEtx8iouVv3DY1GAZIPJra7fc/gQUbAHTv7/ZF77YzjcNbu0s97K66UV
         yCt3HTdpgSeaIjQB2F/xzC95J+r2u1afn2LcblaDAZqvbcyiGYHhhwE7L6oQ1FmsvbBK
         NvyqR2NZla90NmBAPAAgI2Gqyuk9Zjp+N/npe9LlIkI5YblaLGwh3tz3YyKdVrtd4r6I
         gOxdzZPj53TsZkVBA7mCLidLI5vv+BTpXgNLvnS2fyLzilAzvRZqOjeGKWg1Nssmlv8O
         8i4aW3ppQWzlu9ttBYPE5gI6y2GE6FL3wboC79ZXqpxB41Rym8hp/Na98TG7djr+jHpb
         a/IQ==
X-Gm-Message-State: AB4q+uFw7qS5yD5TtU9E+SVb1l9ejq8keDYoLzcLexYp6JP4PequX30t
	W0EQYKdVXXh/deRZD9pdqJ2ypbBy59BbMJq1tfb8JJV6d0xYvk1hwhMpuCanc6amncZiQKG5ruh
	+0ePf
X-Gm-Gg: AZFdTZcbj0fAhUrYHchVaM/Ot8cDBCKMks8QrrLvFRI6meeW8Wpb7jV98IMyrQ9IuvU
	bKOe38spZggPX/k135eOdyzZ9GHVtCpxmrdwb93zk0tay68E+E2bdlkOq14+YXaK+4rgbuOoa0I
	r8CjMxxfM7KHdGSaCwZ6wvJ1iRXjp+NjoPnqoqrIHG6mxNAgCSQQpb934DelXkvorDfN/pf88d1
	rLn5J8J6SqGZdVoMgWIhIBLC7v9mEJE3BLqMIkfOQVwslxDlD4I5QBy3mbaFowTXmDyKBRnP0a5
	yjbUCWPnJmTbA2D7agcyXOrjZ3B8nSdcEkR8Xi+Fy6BByXSDe4nm2cId13Y4Q1voGpmgeAvMCvM
	kKcmu/Odj+kVLGN72PUNSM47SMX5aRa3oIHhj410lzghHWSto5V+0RmwWHd7ZmGvbRSilCnjZ97
	c9ScA/XHZRqpqgaKVE810BM1K+lixarQIFz0RKKpCrl2cLDm02BEgqS8IPOjof6Ff9EH0Hw4hJE
	ygu0Bclg+sovDcalOLHaW669bpMEIbJC/DMRrmYKTL/ZyrPAbLLMBkF/6qqPBa2p148ah/esohb
	+1NbJfZqQ/6tnjK81Jqelb+Jc7bOEB1AeuPRAN8MO/qhBfJhozXOKH3sJxkoKprHMWTk3Th6RG/
	sPY8daiUY+CDJxBi+PFwZ9FIm
X-Received: by 2002:a05:6372:45a4:b0:42e:331a:b9ed with SMTP id adf61e73a8af0-430ddb12d60mr19586874637.41.1798447853534;
        Mon, 28 Dec 2026 00:50:53 -0800 (PST)
Received: from FJ7FR2JRQ3.ramaxel.com ([63.216.146.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4533f8d57sm10190731a12.25.2026.12.28.00.50.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 00:50:53 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: linux-crypto@vger.kernel.org,
	ebiggers@kernel.org,
	Jason@zx2c4.com,
	ardb@kernel.org
Cc: linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	tytso@mit.edu,
	herbert@gondor.apana.org.au,
	yuanzhu@bytedance.com,
	cuiyunhui@bytedance.com,
	davem@davemloft.net
Subject: [RFC PATCH 4/5] lib/crypto: riscv/sha3: Use Zbb for the Keccak-f permutation
Date: Mon, 28 Dec 2026 16:50:21 +0800
Message-ID: <20261228085016.2822-11-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
References: <20261228085016.2822-7-zhangzhanpeng.jasper@bytedance.com>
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

Keccak-f uses fixed rotations in the rho step and bitwise AND with
an inverted operand in the chi step.  Zbb provides rori and andn
for these operations.

Use CRYPTO_LIB_RISCV_ZBB to enable CRYPTO_LIB_SHA3_ARCH on RV64
when the SHA-3 library is built.  Compile just the permutation a
second time and inline the round in the Zbb variant.  Pass in the
existing round constants so both implementations share one table.

Use the new permutation for standalone calls and full-block
absorption when both Zbb and Zkt are present.  For full blocks,
select the implementation once before the loop and absorb each
block with crypto_xor().

Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 lib/crypto/Kconfig      |  1 +
 lib/crypto/Makefile     |  5 +++++
 lib/crypto/riscv/sha3.h | 25 +++++++++++++++++++++++++
 lib/crypto/riscv/zbb.h  |  4 ++++
 lib/crypto/sha3.c       | 29 +++++++++++++++++++++++------
 5 files changed, 58 insertions(+), 6 deletions(-)
 create mode 100644 lib/crypto/riscv/sha3.h

diff --git a/lib/crypto/Kconfig b/lib/crypto/Kconfig
index 7822eab3d38c..3321e5ac6c49 100644
--- a/lib/crypto/Kconfig
+++ b/lib/crypto/Kconfig
@@ -293,6 +293,7 @@ config CRYPTO_LIB_SHA3_ARCH
 	bool
 	depends on CRYPTO_LIB_SHA3 && !UML
 	default y if ARM64
+	default y if CRYPTO_LIB_RISCV_ZBB
 	default y if S390
 
 config CRYPTO_LIB_SM3
diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index bd6cb3da7240..47fd17c441c6 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -377,6 +377,11 @@ endif # CONFIG_CRYPTO_LIB_SHA512_ARCH
 
 obj-$(CONFIG_CRYPTO_LIB_SHA3) += libsha3.o
 libsha3-y := sha3.o
+libsha3-$(CONFIG_CRYPTO_LIB_RISCV_ZBB) += riscv/sha3-zbb.o
+CFLAGS_riscv/sha3-zbb.o += $(KBUILD_BASE_ISA)_zbb -DRISCV_ZBB_VARIANT
+CFLAGS_REMOVE_riscv/sha3-zbb.o += $(CC_FLAGS_LTO)
+$(obj)/riscv/sha3-zbb.o: $(src)/sha3.c FORCE
+	$(call if_changed_rule,cc_o_c)
 
 ifeq ($(CONFIG_CRYPTO_LIB_SHA3_ARCH),y)
 CFLAGS_sha3.o += -I$(src)/$(SRCARCH)
diff --git a/lib/crypto/riscv/sha3.h b/lib/crypto/riscv/sha3.h
new file mode 100644
index 000000000000..47c3c7ab8fae
--- /dev/null
+++ b/lib/crypto/riscv/sha3.h
@@ -0,0 +1,25 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+#include "zbb.h"
+
+static void sha3_keccakf(struct sha3_state *state)
+{
+	if (riscv_use_zbb())
+		sha3_keccakf_zbb(state, sha3_keccakf_rndc);
+	else
+		sha3_keccakf_generic(state);
+}
+
+static void sha3_absorb_blocks(struct sha3_state *state, const u8 *data,
+			       size_t nblocks, size_t block_size)
+{
+	if (!riscv_use_zbb()) {
+		sha3_absorb_blocks_generic(state, data, nblocks, block_size);
+		return;
+	}
+
+	do {
+		crypto_xor(state->bytes, data, block_size);
+		sha3_keccakf_zbb(state, sha3_keccakf_rndc);
+		data += block_size;
+	} while (--nblocks);
+}
diff --git a/lib/crypto/riscv/zbb.h b/lib/crypto/riscv/zbb.h
index aa4b56afcbad..143a72f9787d 100644
--- a/lib/crypto/riscv/zbb.h
+++ b/lib/crypto/riscv/zbb.h
@@ -11,3 +11,7 @@ static __always_inline bool riscv_use_zbb(void)
 struct chacha_state;
 
 void chacha20_block_zbb(struct chacha_state *state, u8 *out);
+
+struct sha3_state;
+
+void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc);
diff --git a/lib/crypto/sha3.c b/lib/crypto/sha3.c
index 286a2373c156..c9b74622d3f1 100644
--- a/lib/crypto/sha3.c
+++ b/lib/crypto/sha3.c
@@ -22,12 +22,15 @@
 /*
  * On some 32-bit architectures, such as h8300, GCC ends up using over 1 KB of
  * stack if the round calculation gets inlined into the loop in
- * sha3_keccakf_generic().  On the other hand, on 64-bit architectures with
+ * sha3_permute().  On the other hand, on 64-bit architectures with
  * plenty of [64-bit wide] general purpose registers, not inlining it severely
  * hurts performance.  So let's use 64-bitness as a heuristic to decide whether
  * to inline or not.
  */
-#ifdef CONFIG_64BIT
+#ifdef RISCV_ZBB_VARIANT
+#include "riscv/zbb.h"
+#define SHA3_INLINE __always_inline
+#elif defined(CONFIG_64BIT)
 #define SHA3_INLINE inline
 #else
 #define SHA3_INLINE noinline
@@ -35,6 +38,7 @@
 
 #define SHA3_KECCAK_ROUNDS 24
 
+#ifndef RISCV_ZBB_VARIANT
 static const u64 sha3_keccakf_rndc[SHA3_KECCAK_ROUNDS] = {
 	0x0000000000000001ULL, 0x0000000000008082ULL, 0x800000000000808aULL,
 	0x8000000080008000ULL, 0x000000000000808bULL, 0x0000000080000001ULL,
@@ -45,11 +49,12 @@ static const u64 sha3_keccakf_rndc[SHA3_KECCAK_ROUNDS] = {
 	0x000000000000800aULL, 0x800000008000000aULL, 0x8000000080008081ULL,
 	0x8000000000008080ULL, 0x0000000080000001ULL, 0x8000000080008008ULL
 };
+#endif
 
 /*
  * Perform a single round of Keccak mixing.
  */
-static SHA3_INLINE void sha3_keccakf_one_round_generic(u64 st[25], int round)
+static SHA3_INLINE void sha3_keccakf_one_round_generic(u64 st[25], u64 rc)
 {
 	u64 t[5], tt, bc[5];
 
@@ -152,11 +157,11 @@ static SHA3_INLINE void sha3_keccakf_one_round_generic(u64 st[25], int round)
 	st[24] ^= bc[ 4];
 
 	/* Iota */
-	st[0] ^= sha3_keccakf_rndc[round];
+	st[0] ^= rc;
 }
 
 /* Generic implementation of the Keccak-f[1600] permutation */
-static void sha3_keccakf_generic(struct sha3_state *state)
+static void sha3_permute(struct sha3_state *state, const u64 *rc)
 {
 	/*
 	 * Temporarily convert the state words from little-endian to native-
@@ -168,12 +173,23 @@ static void sha3_keccakf_generic(struct sha3_state *state)
 		state->native_words[i] = le64_to_cpu(state->words[i]);
 
 	for (int round = 0; round < SHA3_KECCAK_ROUNDS; round++)
-		sha3_keccakf_one_round_generic(state->native_words, round);
+		sha3_keccakf_one_round_generic(state->native_words, rc[round]);
 
 	for (int i = 0; i < ARRAY_SIZE(state->words); i++)
 		state->words[i] = cpu_to_le64(state->native_words[i]);
 }
 
+#ifdef RISCV_ZBB_VARIANT
+void sha3_keccakf_zbb(struct sha3_state *state, const u64 *rc)
+{
+	sha3_permute(state, rc);
+}
+#else
+static void sha3_keccakf_generic(struct sha3_state *state)
+{
+	sha3_permute(state, sha3_keccakf_rndc);
+}
+
 /*
  * Generic implementation of absorbing the given nonzero number of full blocks
  * into the sponge function Keccak[r=8*block_size, c=1600-8*block_size].
@@ -409,3 +425,4 @@ module_exit(sha3_mod_exit);
 
 MODULE_DESCRIPTION("SHA-3 library functions");
 MODULE_LICENSE("GPL");
+#endif /* !RISCV_ZBB_VARIANT */
