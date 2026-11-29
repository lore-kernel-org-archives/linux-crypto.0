Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982662;
	b=RjceVlSw+M/4ayv0TsYKMevQkpDNi86MDADBqR6VpRR8rxSG+kCG2ivLDkX2NMTLaQuy
	 qWuUJ3cfmnnjoVzzSWpScvnuiunH9H9qKhs5g3lIS3lT0u4KwHFIGUsSr9BuvIJ5Ocxd0
	 eHeQE1aJrjQXcWb4yuThaY4lMeVX4frVBTTDjs5EteZ9amuLUVZrLDTo6c0AKJ2R8Mg5a
	 JywAU8YnJblZZ3JTXAPnq/pNZH7fHJhiVmB/xz1ecpz1WZvYXPKdVi4WuquIHNVdPUA6P
	 P1eyZtEmfoCuF8EBP0/KZ3VnY7oKrvG2t+VtEqzJ8agb7LXWxMVjWUmYC0S76xLa9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7nhScrKpWw9rTmuO792Tj6HW6SH0+3Y0bLVrFfalb44=;
	b=fE4OHXDErXs0aay0IMC6ujdoH8N6WPsuop88DSHq5oPWCnzWZWx96+7yfqrCKwcY+Rsi
	 0AAhTtf/tzBCpuhBlMV3kGupSzi6YwnexhMlNC3TIY4JIrYwYn8qVN1bc1JApT7jrO5Tq
	 drFlMyLIMUEVTOavcK3M1wdscNbIZCbWB0ruSI14ow6s7CagDwikAf1+/+jejxhRhS+Vb
	 JQxC30BCy2vutMUwunMCY5MYiUtNZvqg441/5Mk7Gx/0XDOl7tSZ3kUOFWShT1nS/8I8n
	 PKCgLEB+oc3By6IiGSBliw1zr+FwqC+mSlqeTu3Rx9BC4m2HkEl70IfkvH7zxW3MCng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTpS18sQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA52606A31C;
	Sun, 29 Nov 2026 20:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTpS18sQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74351F00899;
	Sun, 29 Nov 2026 20:04:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795982662;
	bh=7nhScrKpWw9rTmuO792Tj6HW6SH0+3Y0bLVrFfalb44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LTpS18sQsGvhdyjTTFgOZKshZDvbot/IbmoRhbg3dWd2GYg37F/HHYCBZ7yunPmpM
	 vcRK57NKhDf0WZ44chmBWQTPfZVYxh0tKXDlDAy/5D0R1uba7dP8ad//CdMY5DdsyG
	 N53fHis6oIh7QM1wFNgA3/x7TI57l6GhDlBgFqLN2ZuuWaBpzxyqzAeFCHvLt1baCt
	 EScpu6xpqnRcRdTZ78EG97grtKd79oyniaQSNj5sddnGN60fqUaNmZxS9LTFuJGw5m
	 B8c9VTCMN9RvTZ2h/Qp9O6RBkFKpW6m+s7n1N30T7MuVPFsqeYJkVo5ehvEwp9n3hW
	 hCiEMJjDvD6UQ==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-crypto@vger.kernel.org
Cc: Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	x86@kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 02/11] lib/crypto: gf128hash: Link libgf128hash before libaes
Date: Sun, 29 Nov 2026 12:02:36 -0800
Message-ID: <20261129200245.146503-3-ebiggers@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129200245.146503-1-ebiggers@kernel.org>
References: <20261129200245.146503-1-ebiggers@kernel.org>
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

Move libgf128hash above libaes in lib/crypto/Makefile so that
gf128hash_mod_init() runs first when both libgf128hash and libaes are
built-in.

This is relevant to the AES-GCM FIPS self-test, which previously didn't
use the architecture-optimized GHASH code in this case.

Fixes: fbdb43c0007b ("lib/crypto: aes: Add FIPS self-tests for GCM and CCM")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 lib/crypto/Makefile | 58 +++++++++++++++++++++++----------------------
 1 file changed, 30 insertions(+), 28 deletions(-)

diff --git a/lib/crypto/Makefile b/lib/crypto/Makefile
index cefec4304d808..5ddf64ce1d453 100644
--- a/lib/crypto/Makefile
+++ b/lib/crypto/Makefile
@@ -21,6 +21,36 @@ libcryptoutils-y				:= memneq.o utils.o
 
 ################################################################################
 
+# The AES-GCM support in libaes uses libgf128hash.  Link libgf128hash before
+# libaes so that the libgf128hash initcall runs first when both are built-in.
+obj-$(CONFIG_CRYPTO_LIB_GF128HASH) += libgf128hash.o
+libgf128hash-y := gf128hash.o
+ifeq ($(CONFIG_CRYPTO_LIB_GF128HASH_ARCH),y)
+CFLAGS_gf128hash.o += -I$(src)/$(SRCARCH)
+libgf128hash-$(CONFIG_ARM) += arm/ghash-neon-core.o
+libgf128hash-$(CONFIG_ARM64) += arm64/ghash-neon-core.o \
+				arm64/polyval-ce-core.o
+
+ifeq ($(CONFIG_PPC),y)
+libgf128hash-y += powerpc/ghashp8-ppc.o
+quiet_cmd_perlasm_ghash = PERLASM $@
+      cmd_perlasm_ghash = $(PERL) $< $(ppc64-perlasm-flavour-y) $@
+$(obj)/powerpc/ghashp8-ppc.S: $(src)/powerpc/ghashp8-ppc.pl FORCE
+	$(call if_changed,perlasm_ghash)
+targets += powerpc/ghashp8-ppc.S
+OBJECT_FILES_NON_STANDARD_powerpc/ghashp8-ppc.o := y
+endif
+
+libgf128hash-$(CONFIG_RISCV) += riscv/ghash-riscv64-zvkg.o
+libgf128hash-$(CONFIG_X86) += x86/ghash-pclmul.o \
+			      x86/polyval-pclmul-avx.o
+endif # CONFIG_CRYPTO_LIB_GF128HASH_ARCH
+
+# clean-files must be defined unconditionally
+clean-files += powerpc/ghashp8-ppc.S
+
+################################################################################
+
 obj-$(CONFIG_CRYPTO_LIB_AES) += libaes.o
 libaes-y := aes.o
 ifeq ($(CONFIG_CRYPTO_LIB_AES_ARCH),y)
@@ -168,34 +198,6 @@ libdes-y					:= des.o
 
 ################################################################################
 
-obj-$(CONFIG_CRYPTO_LIB_GF128HASH) += libgf128hash.o
-libgf128hash-y := gf128hash.o
-ifeq ($(CONFIG_CRYPTO_LIB_GF128HASH_ARCH),y)
-CFLAGS_gf128hash.o += -I$(src)/$(SRCARCH)
-libgf128hash-$(CONFIG_ARM) += arm/ghash-neon-core.o
-libgf128hash-$(CONFIG_ARM64) += arm64/ghash-neon-core.o \
-				arm64/polyval-ce-core.o
-
-ifeq ($(CONFIG_PPC),y)
-libgf128hash-y += powerpc/ghashp8-ppc.o
-quiet_cmd_perlasm_ghash = PERLASM $@
-      cmd_perlasm_ghash = $(PERL) $< $(ppc64-perlasm-flavour-y) $@
-$(obj)/powerpc/ghashp8-ppc.S: $(src)/powerpc/ghashp8-ppc.pl FORCE
-	$(call if_changed,perlasm_ghash)
-targets += powerpc/ghashp8-ppc.S
-OBJECT_FILES_NON_STANDARD_powerpc/ghashp8-ppc.o := y
-endif
-
-libgf128hash-$(CONFIG_RISCV) += riscv/ghash-riscv64-zvkg.o
-libgf128hash-$(CONFIG_X86) += x86/ghash-pclmul.o \
-			      x86/polyval-pclmul-avx.o
-endif # CONFIG_CRYPTO_LIB_GF128HASH_ARCH
-
-# clean-files must be defined unconditionally
-clean-files += powerpc/ghashp8-ppc.S
-
-################################################################################
-
 obj-$(CONFIG_CRYPTO_LIB_MD5) += libmd5.o
 libmd5-y := md5.o
 
-- 
2.56.1

