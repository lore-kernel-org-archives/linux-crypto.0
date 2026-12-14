Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255001;
	b=AFJl2D0uvCZVL2gY+5WLhDlLTXcLv6fPB0K/wHBmS7hStNAOu7N1h1aR8IVFA2sz8opk
	 VnBkuz/1ojGG+PD+OmB2TtMNpS98jFsBuxkCzKCxpk+Xus4yWlxvd86hEdHgG8CFyGmlm
	 rTKGFoDgK9c6BJTr07OFb7vpu1tj1DKGpmmoKU2YLkwUtDxHM8jxUzfDhTEHoMQMRd/r0
	 qc5L3WLVBblh+oNJHSy5skCr3Q1/23SWQGCGXDNbwtgXOZFoiD3H50lRPttqci7PaRs+4
	 jAsC0DkOeM/dbdQ6C98kq4YWBN5uQwfxj5XxuFOTKhTnSW+mTyUS+x/m8N96VR7hBDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SUiZQ/Ulej14rlQV/q8Ffd6MS59Zzm0LbTYhD75qd0E=;
	b=mvOPvjCWV3D8usr8Iru7Sqs26b8S7z4466YOx6++6gCPCenZH7mRgDXqFJunExMTvLmV
	 U2G1VDw37+xm5OAvmP822hT3JIyLG8qSOGxLYwkWtZM0iC6WK8tcst+Jmxe2o0l9yHfa1
	 WAkrKHNaJJ0jSkMF+91EtIHDxPVElbbbkm6N7fL4ltgt8lCTYMyhj7aoh6/Gjl+k+Bjee
	 qWuBTD727UkZvEpm5HLjBjY6COn9j80Sbk2RjGeJXeCwN7Mno5zcLbJx5QN+/oQxzNuG3
	 QikEaqYvHL0KIDyOgvCKY6FzywAd1Ny7LDwNa8wLLomVw3IeW99X5I9UvPafWUtf9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPjtzHrs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C376C606A32C;
	Mon, 14 Dec 2026 13:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPjtzHrs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB5B11F01563;
	Mon, 14 Dec 2026 13:29:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797255001;
	bh=SUiZQ/Ulej14rlQV/q8Ffd6MS59Zzm0LbTYhD75qd0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPjtzHrsrPAW0fzNNhnAV0hwu+rmD75Lu5j4NKZ6GneiDtKraX9wpUhMbzvQwCO1A
	 T95GpZ8Ud5Nu8zXvncwGEUeskNYMYRjq5HAMZWrU+ZSSAMqU1E8NBpxGlTMXTkFHDi
	 QrPBZU4PluGqTjTfu4MQak/vFoOMJ2B6EWqDZkeetjfXiHBl/3DOX8OPTfCxg+ecPG
	 3IqggB10HCbr7Of6HvH2PyCCjLNRAQCq58dv5oHznQjFFRC7Awdc6x9clI3tsglNeG
	 xCLor8LVQysVYHlYPG0lu82+BGg5/USRossV3t5UD2UM8Xk8SzLbGXogckjQkMrqDB
	 byUrueEhIUsVQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH 2/4] lib/crypto: mips: Fix Octeon SHA-1 and SHA-256 on little-endian kernels
Date: Mon, 14 Dec 2026 14:29:50 +0100
Message-ID: <20261214132952.11288-3-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214132952.11288-1-kaloz@kernel.org>
References: <20261214132952.11288-1-kaloz@kernel.org>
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

COP2 takes message dwords big-endian, and each pair of 32-bit state
words with the first in the upper half. On little-endian kernels, also
convert the last message dword of each block, and swap each state word
pair instead of byte-reversing it.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/octeon/crypto.h | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/arch/mips/include/asm/octeon/crypto.h b/arch/mips/include/asm/octeon/crypto.h
index a0d090309393..8015a79dbccf 100644
--- a/arch/mips/include/asm/octeon/crypto.h
+++ b/arch/mips/include/asm/octeon/crypto.h
@@ -12,6 +12,7 @@
 #ifndef __LINUX_OCTEON_CRYPTO_H
 #define __LINUX_OCTEON_CRYPTO_H
 
+#include <linux/bitops.h>
 #include <linux/sched.h>
 #include <asm/mipsregs.h>
 
@@ -26,29 +27,39 @@ extern void octeon_crypto_disable(struct octeon_cop2_state *state,
  */
 
 /*
- * The index can be 0-1 (MD5) or 0-2 (SHA1), 0-3 (SHA256).
+ * The SHA-1 and SHA-256 state is an array of native-endian 32-bit words,
+ * moved to and from COP2 64 bits at a time.  COP2 holds the first word of
+ * each pair in the upper half of the register.
+ */
+static inline u64 octeon_sha_state_dword(u64 dword)
+{
+	return IS_ENABLED(CONFIG_CPU_BIG_ENDIAN) ? dword : ror64(dword, 32);
+}
+
+/*
+ * The index can be 0-2 (SHA1), 0-3 (SHA256).
  */
 #define write_octeon_64bit_hash_dword(value, index)	\
 do {							\
 	__asm__ __volatile__ (				\
 	"dmtc2 %[rt],0x0048+" STR(index)		\
 	:						\
-	: [rt] "d" (cpu_to_be64(value)));		\
+	: [rt] "d" (octeon_sha_state_dword(value)));	\
 } while (0)
 
 /*
- * The index can be 0-1 (MD5) or 0-2 (SHA1), 0-3 (SHA256).
+ * The index can be 0-2 (SHA1), 0-3 (SHA256).
  */
 #define read_octeon_64bit_hash_dword(index)		\
 ({							\
-	__be64 __value;					\
+	u64 __value;					\
 							\
 	__asm__ __volatile__ (				\
 	"dmfc2 %[rt],0x0048+" STR(index)		\
 	: [rt] "=d" (__value)				\
 	: );						\
 							\
-	be64_to_cpu(__value);				\
+	octeon_sha_state_dword(__value);		\
 })
 
 /*
@@ -81,7 +92,7 @@ do {							\
 	__asm__ __volatile__ (				\
 	"dmtc2 %[rt],0x4057"				\
 	:						\
-	: [rt] "d" (value));				\
+	: [rt] "d" (cpu_to_be64(value)));		\
 } while (0)
 
 /*
@@ -92,7 +103,7 @@ do {							\
 	__asm__ __volatile__ (				\
 	"dmtc2 %[rt],0x404f"				\
 	:						\
-	: [rt] "d" (value));				\
+	: [rt] "d" (cpu_to_be64(value)));		\
 } while (0)
 
 /*
-- 
2.47.3

