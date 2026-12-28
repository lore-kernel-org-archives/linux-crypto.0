Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496534;
	b=uaiRKTaLDwK+5zL+dMSeBmrIx45zr6dNSD7EPKz8qStunlj+2KX5l88D6gc5srFBuqhD
	 38zOCCMHzM7GQ2KI2ncH14IaqyFOmpne2se4ms1CzocIV9GaObc4vNrS3rtM+ki/DB+E+
	 3JdsJpQgIoWeVXh2M7N/mnG5o2WWuKapODlEq88SmtqxPgWiN/jTPSDF0MFhnpxxq9HHJ
	 ogKCJTCUI0gtI9Ma1vaBp327SGUUPpSp/3MTKeZVO77Xohi4khNCL/Sv3a7RwLSNKZ7bC
	 +FEyZ3W/JtwrCEi+84hQRW9dQ10o03dQFBWMAZowqohv0ARG8hL2X/3T2qIK/ttHpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0yeuT+2/OecwWkrd/ku+HsvdYCuEV/PkaiNt78Ll/UU=;
	b=sNmp3ifgWLMvPtKuSUxesYhYgKIugbQqLx3loka6UX9JjjjugNJkS6xv6XvEZrO1IfSt
	 UrtQyurnn5AsipycGfaLp6rC2ttLiGZhDUjaTorH2Uve0Fz7ywjuoo+nbZCF0hmZAJFnk
	 sItI0rrstQtZaKdasNymn2tlPP+V2sB8mnZC/SBHZPgdZSba75XvbAavfn8GckC8HQxkb
	 hrlHdZ/VOP/9NX4p4DjkJQnq9XouQrm8Y4Sp6bGax/paEyhag+H7cQ+2/1l808gCcJ//b
	 Izo9b9Q9nAuauYtCilGk+i+3zYIrrdBBCQuBRqVAFrVpn6b5BIqA7vPbtUTXHoZYt5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Bs2W3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1DA606A68E;
	Mon, 28 Dec 2026 22:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6Bs2W3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82F51F000D9;
	Mon, 28 Dec 2026 22:22:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798496534;
	bh=0yeuT+2/OecwWkrd/ku+HsvdYCuEV/PkaiNt78Ll/UU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6Bs2W3GscXM1kpX0rO8PSGoJAG1IoAH8FXTMjICMENHkAUAdW6rKoW9bTDGIHCl2
	 TMhAhHORtYuxMtzJoC+lnIPc/+WTh0DGhc285hR1AcGsAmuYuUxDyJxrsGd+Zs3BmH
	 GKEFE5H155zEsKizkoC6GVo4ateJxm97/2eNSIkLmOnvOYNjTLNQbNIjdj1GTSo9Xc
	 xk5dakob2yaKRcf8/vMq2sBkvJ3C48Ks15QikO02OwAYnq4I283G9vM1zcF2BP/9wz
	 EWls0sHckQ/2cblbnWrN1aIAw3mPujR3qioxe/OS0ro+qMlCBlsEQ6TRf3csGczHx/
	 TrS6fa32ENbIA==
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
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 02/40] crypto: arm/ghash-ce - Disable on big-endian kernels
Date: Mon, 28 Dec 2026 14:21:05 -0800
Message-ID: <20261228222145.1157409-3-ebiggers@kernel.org>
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

arch/arm/crypto/ghash-ce-core.S has two big-endian bugs:

- gcm_aes_setkey() expands the AES round keys as CPU-endian u32 words,
  whereas aes_encrypt loads them using vld1.8 rather than vld1.32.  On
  big-endian kernels this loads each round key word with its bytes
  reversed and produces wrong AES-GCM output.

- ghash_update loads the optional head block using vld1.64 rather than
  vld1.8 before unconditionally running vrev64.8 on it.  On big-endian
  kernels, the two byte-swaps cancel out and produce wrong GHASH output
  whenever a head block is passed.  This affects split AAD in AES-GCM,
  and in older kernels it also affects standalone GHASH.

For stable backports, just disable CRYPTO_GHASH_ARM_CE on big-endian
kernels so that a working implementation is used instead.  A later
commit migrating this code into lib/crypto/ will fix this to be
endian-independent.

Fixes: b575b5a1e625 ("ARM: 9286/1: crypto: Implement fused AES-CTR/GHASH version of GCM")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 arch/arm/crypto/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/crypto/Kconfig b/arch/arm/crypto/Kconfig
index f884b8b2fd933..b3819016b8b45 100644
--- a/arch/arm/crypto/Kconfig
+++ b/arch/arm/crypto/Kconfig
@@ -4,7 +4,7 @@ menu "Accelerated Cryptographic Algorithms for CPU (arm)"
 
 config CRYPTO_GHASH_ARM_CE
 	tristate "AEAD cipher: AES in GCM mode (ARMv8 Crypto Extensions)"
-	depends on KERNEL_MODE_NEON
+	depends on KERNEL_MODE_NEON && !CPU_BIG_ENDIAN
 	select CRYPTO_AEAD
 	select CRYPTO_LIB_AES
 	select CRYPTO_LIB_GF128MUL
-- 
2.98.0

