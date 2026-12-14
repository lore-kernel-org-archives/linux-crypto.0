Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254999;
	b=StmlfEOogB19W5eYaw6ud+CGmbB7EWqDMzt6lhTzaon97sz02FXLlSTn8odYGff5uVhY
	 CiHhSbw3LHTM5F3QeQTeDXoVih+gU14+5NdWbs3eie5/oh70uMfsE9/sHlDUv1fUYWj5X
	 uQw37Q72HC2tQlVv5Uise39vqN2zPfTvBpx2sx0vogBNjgoZF6lwGS/uQWs+J49oYWRzL
	 pM9utg0BR0gbVtUCoW+W6wKL7nCmto7hunEwpUs4TcnueHLfC6UvtRsNIKvltWQPl21gM
	 Ezkohjg9uAB7RJ9gRyxCx1/XkCep43L5YGgDRWfYPSM4fboLjmrk/kaK21sMecu2O0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7hkz9rbJdTFXshPIwIF7TXP52fiulo9zBhnfEhaLSGA=;
	b=rh6TCYfkgaOMvirPREACNy6V8r7uFbgV+89mIVSSsozkqYEmjNlhZXsnG3twRrS/oHy1
	 VPy+urwMr64zGX0Bq1K+BY5FD4tlFBUIHXxd7bYJbU3WptAEZwhwH8t6gQd3+f8OspjZ9
	 nXGtEUT18auVO4fv5mcwVfHZGLdGHNPEtycq7NZOxaaslFfK3h5WW54MNG7yZ/dRX7CCh
	 +MIdM/UrUx5JLhcVK3BNn1rv+PoIsHLDVrulbZv/XiREXhxjZiZ5VUND40IyBvkLsD2xT
	 bs05FO80stNY9Ka2r8YtFBGbDT1Tebr5oA4Vh1Z6CHgpFzQm2tve8L8CxsEubm5kZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYUWrqkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58949606A31D;
	Mon, 14 Dec 2026 13:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYUWrqkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABE191F01565;
	Mon, 14 Dec 2026 13:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797254999;
	bh=7hkz9rbJdTFXshPIwIF7TXP52fiulo9zBhnfEhaLSGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PYUWrqkt6qDFu/ZCeOPqaW+QyAmIShOTGWLIr2mddlpnL7YXIPOPy0XeV8alknzP1
	 M3LjpaA0UQLxDGUgRUa1fLheOKL6f2qKFMkGqfAb6dMuSnp/dgjVg7HWT/Yl4IWBA4
	 J4UUC+jRAEjfQivYqBX0Cg0WcQmOpS33U87mlvMYp68rX/F6BueingM/45S8lgtPqJ
	 hKc0ydEE+7Lp4lza2nSEKp749+soO50IBLSs/Oj5yfO5UVPgnAsTzr42HBDKbHeu27
	 W2uTHV+S15ZWFnCTx/28M0QYl0lRuwSQt286cmUivHhH/a1U0rDlw2tkyCuIYxILj3
	 zolxkWjXqH92w==
From: Imre Kaloz <kaloz@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>
Cc: "Jason A. Donenfeld" <Jason@zx2c4.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-crypto@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: [PATCH 1/4] lib/crypto: mips: Remove duplicate Octeon SHA macro definitions
Date: Mon, 14 Dec 2026 14:29:49 +0100
Message-ID: <20261214132952.11288-2-kaloz@kernel.org>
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

The SHA-1, SHA-256 and SHA-512 instruction macros in
<asm/octeon/crypto.h> are defined twice, identically, since the patch
adding them was merged through both the crypto and the MIPS trees.
Remove the second copy.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 arch/mips/include/asm/octeon/crypto.h | 74 ---------------------------
 1 file changed, 74 deletions(-)

diff --git a/arch/mips/include/asm/octeon/crypto.h b/arch/mips/include/asm/octeon/crypto.h
index cb68f9e284bb..a0d090309393 100644
--- a/arch/mips/include/asm/octeon/crypto.h
+++ b/arch/mips/include/asm/octeon/crypto.h
@@ -147,78 +147,4 @@ do {							\
 	: [rt] "d" (value));				\
 } while (0)
 
-/*
- * The value is the final block dword (64-bit).
- */
-#define octeon_sha1_start(value)			\
-do {							\
-	__asm__ __volatile__ (				\
-	"dmtc2 %[rt],0x4057"				\
-	:						\
-	: [rt] "d" (value));				\
-} while (0)
-
-/*
- * The value is the final block dword (64-bit).
- */
-#define octeon_sha256_start(value)			\
-do {							\
-	__asm__ __volatile__ (				\
-	"dmtc2 %[rt],0x404f"				\
-	:						\
-	: [rt] "d" (value));				\
-} while (0)
-
-/*
- * Macros needed to implement SHA512:
- */
-
-/*
- * The index can be 0-7.
- */
-#define write_octeon_64bit_hash_sha512(value, index)	\
-do {							\
-	__asm__ __volatile__ (				\
-	"dmtc2 %[rt],0x0250+" STR(index)		\
-	:						\
-	: [rt] "d" (value));				\
-} while (0)
-
-/*
- * The index can be 0-7.
- */
-#define read_octeon_64bit_hash_sha512(index)		\
-({							\
-	u64 __value;					\
-							\
-	__asm__ __volatile__ (				\
-	"dmfc2 %[rt],0x0250+" STR(index)		\
-	: [rt] "=d" (__value)				\
-	: );						\
-							\
-	__value;					\
-})
-
-/*
- * The index can be 0-14.
- */
-#define write_octeon_64bit_block_sha512(value, index)	\
-do {							\
-	__asm__ __volatile__ (				\
-	"dmtc2 %[rt],0x0240+" STR(index)		\
-	:						\
-	: [rt] "d" (value));				\
-} while (0)
-
-/*
- * The value is the final block word (64-bit).
- */
-#define octeon_sha512_start(value)			\
-do {							\
-	__asm__ __volatile__ (				\
-	"dmtc2 %[rt],0x424f"				\
-	:						\
-	: [rt] "d" (value));				\
-} while (0)
-
 #endif /* __LINUX_OCTEON_CRYPTO_H */
-- 
2.47.3

